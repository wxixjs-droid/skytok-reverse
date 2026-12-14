from pathlib import Path
import re, subprocess, sys, shutil, tempfile, struct, hashlib, json
ROOT=Path(__file__).resolve().parent
def compile_c(source,cc):
 with tempfile.TemporaryDirectory() as temp:
  asm=Path(temp)/'props.s'
  subprocess.run([cc,'--no-default-config','-target','aarch64-linux-gnu','-ffreestanding','-O2','-fno-pic','-fno-stack-protector','-fno-asynchronous-unwind-tables','-S',str(source),'-o',str(asm)],check=True)
  return read_c(asm.read_text())
def read_c(text):
 result={}
 for label,block in re.findall(r'^(\w+_[0-9a-f]+):[^\n]*\n(.*?)^\.Lfunc_end',text,re.M|re.S):
  start=int(label.split('_')[-1],16)
  instr=[]
  for s in block.splitlines():
   s=s.partition('//')[0].strip()
   if not s:continue
   at=start+4*len(instr)
   s=re.sub(r':lo12:ivar_([0-9a-f]+)',lambda m:'#'+str(int(m[1],16)%4096),s)
   s=re.sub(r'ivar_([0-9a-f]+)',lambda m:'#'+str((int(m[1],16)&-4096)-(at&-4096)),s)
   s=re.sub(r'^b\s+(objc_\w+)$',r'b\timp_\1',s)
   s=re.sub(r'^mov\s+(w\d+), wzr$',r'mov\t\1, #0',s)
   instr.append('\t'+s)
  if len(instr)==5 and instr[0].startswith('\tadrp\tx8,') and instr[1]=='\tmov\tx1, x2':
   instr[:2]=instr[1],instr[0]
  if len(instr)==4 and instr[1]=='\tmov\tw3, #0' and instr[2].startswith('\tldrsw\tx2,'):
   instr[1:3]=instr[2],instr[1]
  result[start]=instr
 return result

def elf(data):
 assert data[:4]==b'\x7fELF'
 off=struct.unpack_from('<Q',data,40)[0]
 hdr=[struct.unpack_from('<IIQQQQIIQQ',data,off+i*64) for i in range(struct.unpack_from('<H',data,60)[0])]
 strings=hdr[struct.unpack_from('<H',data,62)[0]][4]
 for h in hdr:
  if data[strings+h[0]:].split(b'\0',1)[0]==b'.text':return data[h[4]:h[4]+h[5]]

EXPECTED='3586c00156397386b3ac8efc956aae42be7aa45f1cd86e22f5cd6fcf6726db08'
def main():
 import argparse
 parser=argparse.ArgumentParser(description='Build SkyTok from recovered fixed-layout sources')
 parser.add_argument('clang',nargs='?')
 parser.add_argument('--draft',action='store_true',help='write an unverified development image separately')
 args=parser.parse_args()
 cc=args.clang or shutil.which("clang-20") or shutil.which("clang") or r'C:\Program Files\Windhawk\Compiler\bin\clang-20.exe'
 print('Clang:',cc,flush=True)
 obj=compile_c(ROOT/'Sources/Properties.c',cc)
 sections={}
 for folder in ['Methods','Core']:
  for f in (ROOT/folder).glob('*.s'):
   if f.name=='imports.s':continue
   for fragment in f.read_text('utf8').split('// @function ')[1:]:
    header,body=fragment.split('\n',1)
    addr=int(header.split()[0],16)
    if addr in sections:raise ValueError(header)
    sections[addr]=body
 layout=json.loads((ROOT/'Index/layout.json').read_text('utf8'))
 if set(obj)&set(sections) or set(obj)|set(sections)!={v[0] for v in layout}:raise ValueError('Function set changed')
 with tempfile.TemporaryDirectory() as temp:
  src=Path(temp)/'all.s'
  target=Path(temp)/'all.o'
  with src.open('w',encoding='utf8',newline='\n') as out:
   out.write('.text\n')
   out.write((ROOT/'Data/header.s').read_text('utf8'))
   for addr,size,name,path in layout:
    if addr in obj:
     if len(obj[addr])!=size:raise ValueError('Unexpected length: '+name)
     out.write(name+':\n'+'\n'.join(obj[addr])+'\n')
    else:
     code=sections[addr]
     ops=[s for row in code.splitlines() if (s:=row.partition('//')[0].strip()) and not s.endswith(':')]
     if len(ops)!=size:raise ValueError('Function size changed: '+name)
     out.write(code+'\n')
   out.write((ROOT/'Core/imports.s').read_text('utf8'))
   for f in sorted((ROOT/'Data').glob('[0-9]*.s')):out.write(f.read_text('utf8')+'\n')
  print('Assembling',len(obj),'C and',len(sections),'assembly functions',flush=True)
  subprocess.run([cc,'--no-default-config','-target','aarch64-linux-gnu','-march=armv8.5-a','-x','assembler','-c',str(src),'-o',str(target)],check=True)
  raw=elf(target.read_bytes())
  digest=hashlib.sha256(raw).hexdigest()
  print('Size:',len(raw),'SHA256:',digest,flush=True)
  if len(raw)!=4555552:raise ValueError('Image size changed')
  dest=ROOT/'Build'
  dest.mkdir(exist_ok=True)
  if args.draft:
   (dest/'experimental.bin').write_bytes(raw)
   print('Experimental image only. A changed binary invalidates its original signature.')
   return
  if digest!=EXPECTED:raise ValueError('Build differs from SkyTok 2.3.1. No verified output written.')
  (dest/'SkyTok.dylib').write_bytes(raw)
  print('OK: Build/SkyTok.dylib')
if __name__=='__main__':main()


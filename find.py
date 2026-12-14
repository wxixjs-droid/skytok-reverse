"""Search by class, method, address, referenced selector, imported symbol or string."""
import json,sys,argparse
from pathlib import Path
root=Path(__file__).resolve().parent
parser=argparse.ArgumentParser(description=__doc__)
parser.add_argument('terms',nargs='+')
parser.add_argument('--body',action='store_true',help='show original source blocks')
parser.add_argument('--limit',type=int,default=20)
args=parser.parse_args()
index=json.loads((root/'Index/functions.json').read_text('utf8'))
found=0
for r in index:
 refs=[json.loads(s[4:]) if s.startswith('str ') else s[4:] for s in r['refs'].values()]
 text=' '.join([r['symbol'],r['address'],r['method'],*refs,*r['calls']]).casefold()
 if not all(q.casefold() in text for q in args.terms):continue
 found+=1
 if found>args.limit:continue
 source=(root/r['file']).read_text('utf8')
 marker=r['symbol']+('(' if r['file'].endswith('.c') else ':')
 pos=source.index(marker)
 print(r['address'],r['file']+':'+str(1+source.count('\n',0,pos)),r['cls'],r['method'] or r['symbol'])
 if args.body:
  if marker.endswith('('):print(source[:pos].split('\n')[-1]+source[pos:].splitlines()[0])
  else:print(source[pos:].split('// @function ',1)[0].rstrip())
print('Matches:',found)


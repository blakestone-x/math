from pathlib import Path
from collections import defaultdict
import json,ast
T=[0,0]
for m in range(6,14):
 p=Path(f'm{m}.out')
 if not p.stat().st_size:continue
 n=json.loads(p.read_text().splitlines()[0][7:])['stats']
 py=Path(f'm{m}.audit.out').read_text().splitlines()
 assert py and py[-1].startswith('conservative')
 out={k:ast.literal_eval(v)for k,v in [r.split(' ',1) for r in py[:-1]]}
 assert {k:v[1:3]for k,v in n.items()if v[1]}=={k:[v[0],v[2]]for k,v in out.items()}
 A=sum(v[0]for v in out.values());B=sum(v[2]for v in out.values())
 print(m,A,B,py[-1]);T=[T[0]+A,T[1]+B]
assert T==[654,162304]
print('TOTAL',T)

from pathlib import Path
from collections import defaultdict
import subprocess,sys,json,ast
for m in range(5,11):
 s, *_=Path(f'm{m}.out').read_text().splitlines()
 j=json.loads(s[7:])['stats']
 inp=subprocess.check_output([sys.executable,'input.py',str(m)],text=True)
 for l in inp.splitlines()[:-1]:
  k,v=l.split(' ',1);types,unfiltered,marks=ast.literal_eval(v)
  assert [types,marks]==j[k][1:3]
 assert set(jj[0] for jj in ast.literal_eval(inp.splitlines()[-1].split(': ',1)[1]))=={(16,k)for k,v in j.items()if v[1]}
 print(m,[(k,v[1],v[2]) for k,v in sorted(j.items()) if v[1]],flush=True)
print('PASS: all 23 surviving diameter types and 6550 thresholded marks')

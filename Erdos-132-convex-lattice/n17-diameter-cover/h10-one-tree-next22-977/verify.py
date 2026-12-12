from pathlib import Path
import json,subprocess,sys
expected=json.loads(Path('aggregate.json').read_text())
assert len(expected)==22
rows=json.loads(Path("rows.json").read_text());T=json.loads(Path("one-masks-8.json").read_text())
from collections import Counter
C=Counter(i for i,_,_ in rows)
assert len(rows)==175
o=subprocess.check_output([sys.executable,'filter.py'],text=True)
assert o.splitlines()==[f'{i} {T[int(i)][4]} {C[int(i)]}' for i in expected]
got=subprocess.check_output(['node','rank.cjs'],text=True)
assert got.splitlines()==Path('rank-replay.txt').read_text().splitlines()
count={i:[0,0,0,0] for i in expected}
for line in got.splitlines():
 if line.startswith('START '):
  _,i,w=line.split(' ',2);assert 4<=len(json.loads(w))<=10;continue
 _,s=line.split(' ',1); c=json.loads(s);assert c['complete'] and c['leaves']==0
 count[i][0]+=1
 count[i][1]+=c['visits']
assert count==expected
print('Verified all 175 masks and 350 complete chambers:',expected)

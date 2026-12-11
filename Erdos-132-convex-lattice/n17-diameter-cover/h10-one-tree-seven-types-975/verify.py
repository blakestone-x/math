from pathlib import Path
import json,subprocess,sys
expected=json.loads(Path('aggregate.json').read_text())
assert len(expected)==7
o=subprocess.check_output([sys.executable,'filter.py'],text=True)
assert o.splitlines()==[f'{i} 29 8' for i in expected]
got=subprocess.check_output(['node','rank.cjs'],text=True)
assert got.splitlines()==Path('rank-replay.txt').read_text().splitlines()
count={i:[0,0,0,0] for i in expected}
for line in got.splitlines():
 if line.startswith('START '):
  _,i,w=line.split(' ',2);assert 6<=len(json.loads(w))<=7;continue
 _,s=line.split(' ',1); c=json.loads(s);assert c['complete'] and c['leaves']==0
 count[i][0]+=1
 count[i][1]+=c['visits']
assert count==expected
print('Verified all 56 masks and 112 complete chambers:',expected)

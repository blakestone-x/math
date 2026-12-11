"""Independently regenerate the high-mark list from the pinned Python census."""
from pathlib import Path
from itertools import combinations
import json,subprocess
j=subprocess.check_output(['node','upper.cjs','--list'],text=True)
expect=json.loads(j)
ns={}
s=Path('pairs-input.py').read_text().split('if __name__')[0]
key='if not q:return int(all(v<=selected for e,v in needs.items() if e in selected))'
assert key in s
exec(s.replace(key,'if not q:\n   if all(v<=selected for e,v in needs.items() if e in selected):STORE.append(sorted(selected))\n   return 1'),ns)
rows=[]
for i,(U,T,cap,before,after) in enumerate(json.loads(Path('one-masks-8.json').read_text())):
 U=list(map(tuple,U));ns['STORE']=[];ns['masks'](U,cap);assert len(ns['STORE'])==after
 for W in ns['STORE']:
  if len(W)<9:continue
  n=lambda x: {v for e in W if x in e for v in e if v!=x}
  if any(len(n(a)&n(b))>=2 for a,b in combinations(range(10),2)):continue
  rows.append([i,[list(e) for e in U],[list(e) for e in W]])
def canon(S):
 return sorted((i,tuple(map(tuple,U)),tuple(sorted(map(tuple,W)))) for i,U,W in S)
assert len(rows)==len(expect)==21 and canon(rows)==canon(expect)
print('All 21 individual high-mark inputs agree between Python and JavaScript.')

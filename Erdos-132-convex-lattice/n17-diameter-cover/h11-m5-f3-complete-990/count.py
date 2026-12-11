import json
from pathlib import Path
from collections import Counter
S={};src=Path('input.py').read_text().split('if __name__')[0]
k='if not q:return int(all(v<=selected for e,v in needs.items() if e in selected))'
assert k in src;exec(src.replace(k,'if not q:\n   if all(v<=selected for e,v in needs.items() if e in selected):STORE.append(sorted(selected))\n   return 1'),S)
R=json.load(open('lens-types.json'));total=0;kept=0;rows=[]
for z in R:
 U=list(map(tuple,z['U']));S['STORE']=[];S['masks'](U,6);W=S['STORE'];total+=len(W);C=set(map(tuple,z['C']));F=[w for w in W if C&set(w)];kept+=len(F)
 if F:print(z['idx'],len(W),len(F),flush=True)
 rows.append([z['idx'],len(W),len(F)])
print('Total',total,kept);assert total==192487 and kept==17462
if '--check' in __import__('sys').argv:assert rows==json.load(open('lens-counts.json'))
else:json.dump(rows,open('lens-counts.json','w'))

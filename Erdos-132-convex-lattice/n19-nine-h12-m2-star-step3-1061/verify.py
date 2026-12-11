from pathlib import Path
from itertools import combinations
import json,subprocess,tempfile
from generate import solve,fullmasks,n
P=Path(__file__).resolve().parent;assert n==12
U=solve(2);assert len(U)==36
canon=lambda E:min(tuple(sorted(tuple(sorted(((a+s*x)%12,(a+s*y)%12)))for x,y in E))for a in range(12)for s in[-1,1])
# Independent direct shared-center enumeration; step2 would force3diameters and is unavailable for mD2.
star=set()
for a in range(12):
 ends=[b for b in range(12)if min((a-b)%12,(b-a)%12)>=3]
 for b,c in combinations(ends,2):star.add(canon([(a,b),(a,c)]))
assert len(star)==12 and star=={canon(u)for u in U if len(set(sum(u,())))==3}
select=[(i,u)for i,u in enumerate(U)if len(set(sum(u,())))==3 and min(min(b-a,12-b+a)for a,b in u)==3]
assert [i for i,u in select]==list(range(6))
old=json.loads((P/'grouped.json').read_text());assert len(old)==6
counts=[123,90,58,34,17,8];visits=[138,134,110,58,30,18]
with tempfile.TemporaryDirectory(prefix='h12m2stars-')as td:
 for (i,u),row,count,visit in zip(select,old,counts,visits):
  D=fullmasks(u,12);assert len(D)==count
  txt=subprocess.check_output(['node','--max-old-space-size=512',str(P/'rank-masks.cjs'),f'u{i}'],cwd=td,input=json.dumps(dict(n=12,U=u,D=D)),text=True)
  assert txt==row['out']and row['masks']==count and row['U']==[list(e)for e in u]
  assert txt==f'u{i} {count} chambers 10 group visits {visit} unresolved 0\n'
  assert json.loads((Path(td)/f'u{i}.open').read_text())==row['residual']==[]
  print(txt.strip())
assert sum(counts)==330 and sum(visits)==488
print('PASS independent12starcensus,exact6step3scope;330fullmasks488groupvisits,zeroresidual,no terminals. Other30two-diameter types not claimed.')

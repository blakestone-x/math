from pathlib import Path
from itertools import combinations
import json,subprocess,tempfile,os,sys
from generate import solve,fullmasks,n
P=Path(__file__).resolve().parent;assert n==12
U=solve(2);assert len(U)==36
canon=lambda E:min(tuple(sorted(tuple(sorted(((a+s*x)%12,(a+s*y)%12)))for x,y in E))for a in range(12)for s in[-1,1])
sep=set()
for A in combinations(range(12),4):
 if any((a-b)%12 in[1,11]for a,b in combinations(A,2)):continue
 a,b,c,d=A;sep.add(canon([(a,c),(b,d)]))
selall=[(i,u)for i,u in enumerate(U)if len(set(sum(u,())))==4 and all((a-b)%12 not in[1,11]for a,b in combinations(set(sum(u,())),2))]
assert len(sep)==8 and sep=={canon(u)for i,u in selall}
sel=[(i,u)for i,u in selall if min(min(b-a,12-b+a)for a,b in u)==4]
assert[i for i,u in sel]==[22,23,24]
assert all(min(min(b-a,12-b+a)for a,b in u)>=4 for i,u in selall)
old=json.loads((P/'grouped.json').read_text());counts=[5110,7684,8553];visits=[11146,13778,16742];residual=[34,164,258];pairs=list(combinations(range(12),2))
with tempfile.TemporaryDirectory(prefix='h12sep4-')as td:
 T=Path(td);(T/'terminals').mkdir();paths=[]
 for (i,u),row,count,visit,rr in zip(sel,old,counts,visits,residual):
  D=fullmasks(u,13);assert len(D)==count
  txt=subprocess.check_output(['node','--max-old-space-size=512',str(P/'rank-masks.cjs'),f'u{i}'],cwd=T,input=json.dumps(dict(n=12,U=u,D=D)),text=True)
  assert txt==row['out']==f'u{i} {count} chambers 10 group visits {visit} unresolved {rr}\n'
  rows=json.loads((T/f'u{i}.open').read_text());assert rows==row['residual']and len(rows)==rr
  for k,inds in enumerate(sorted({tuple(sorted(r['D']))for r in rows})):
   name=f'terminals/u{i}-mask{k}.json';paths.append(name);(T/name).write_text(json.dumps(dict(n=12,U=u,D=[pairs[j]for j in inds],off=7)))
 assert len(paths)==174
 print('PASS independent8separatedmatchingcensus,3step4types;21347masks41666groupvisits456rows174terminals')
 for engine,out in [('rank-circle.cjs','terminal.txt'),('rank-circle-reverse.cjs','reverse.txt')]:
  txt=(P/out).read_text()if'--compact'in sys.argv else subprocess.check_output(['node','--max-old-space-size=512',str(P/engine),*paths],cwd=T,env=dict(os.environ,BUDGET='20000'),text=True)
  assert txt==(P/out).read_text();R=[json.loads(l)for l in txt.splitlines()]
  assert len(R)==174 and[r['path']for r in R]==paths and all(r['closed']==10 and r['opens']==[]for r in R)
  print('PASS',('saved'if'--compact'in sys.argv else'fresh'),engine,'1740chambers',sum(r['nodes']for r in R),'visits no opens')
print('PASS3separatedstep4 matching types only; other5separated and16contact matching types not claimed.')

from pathlib import Path
from itertools import combinations
import json,subprocess,tempfile,os,sys
from generate import solve,fullmasks,n
P=Path(__file__).resolve().parent;assert n==12
U=solve(2);assert len(U)==36
canon=lambda E:min(tuple(sorted(tuple(sorted(((a+s*x)%12,(a+s*y)%12)))for x,y in E))for a in range(12)for s in[-1,1])
stars=set()
for a in range(12):
 ends=[b for b in range(12)if min((a-b)%12,(b-a)%12)>=3]
 for b,c in combinations(ends,2):stars.add(canon([(a,b),(a,c)]))
assert len(stars)==12 and stars=={canon(u)for u in U if len(set(sum(u,())))==3}
sel=[(i,u)for i,u in enumerate(U)if len(set(sum(u,())))==3 and min(min(b-a,12-b+a)for a,b in u)==4]
assert [i for i,u in sel]==[13,14,15,16]
old=json.loads((P/'grouped.json').read_text());counts=[262,161,87,40];visits=[910,778,392,114];residual=[128,118,57,4];pairs=list(combinations(range(12),2))
with tempfile.TemporaryDirectory(prefix='h12star-long-')as td:
 T=Path(td);(T/'terminals').mkdir();paths=[]
 for (i,u),row,count,visit,rr in zip(sel,old,counts,visits,residual):
  D=fullmasks(u,12);assert len(D)==count
  txt=subprocess.check_output(['node','--max-old-space-size=512',str(P/'rank-masks.cjs'),f'u{i}'],cwd=T,input=json.dumps(dict(n=12,U=u,D=D)),text=True)
  assert txt==row['out']==f'u{i} {count} chambers 10 group visits {visit} unresolved {rr}\n'
  rows=json.loads((T/f'u{i}.open').read_text());assert rows==row['residual']and len(rows)==rr
  for k,inds in enumerate(sorted({tuple(sorted(r['D']))for r in rows})):
   name=f'terminals/u{i}-mask{k}.json';paths.append(name);(T/name).write_text(json.dumps(dict(n=12,U=u,D=[pairs[j]for j in inds],off=8)))
 assert len(paths)==114
 print('PASS independent12starcensus,disjoint4step4types;550masks2194groupvisits307rows114terminals')
 s=(P/'rank-circle.cjs').read_text();assert(P/'rank-circle-reverse.cjs').read_text()==s.replace('for(let r=L[k];r<=H[k];r++)','for(let r=H[k];r>=L[k];r--)')
 for engine,out in [('rank-circle.cjs','terminal.txt'),('rank-circle-reverse.cjs','reverse.txt')]:
  txt=(P/out).read_text()if'--compact'in sys.argv else subprocess.check_output(['node','--max-old-space-size=512',str(P/engine),*paths],cwd=T,env=dict(os.environ,BUDGET='20000'),text=True)
  assert txt==(P/out).read_text();R=[json.loads(l)for l in txt.splitlines()]
  assert len(R)==114 and[r['path']for r in R]==paths and all(r['closed']==10 and r['opens']==[]for r in R)
  print('PASS',('saved'if'--compact'in sys.argv else'fresh'),engine,'1140chambers',sum(r['nodes']for r in R),'visits no opens')
print('PASS4step4star types only; union with separate6step3 packet covers10 of12sharing-endpoint types, not2step5stars or24matching types.')

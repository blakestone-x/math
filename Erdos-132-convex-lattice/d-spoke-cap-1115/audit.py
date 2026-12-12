"""python verify.py | python audit.py -- compares every reported aggregate with receipt.json."""
import json,sys
from collections import Counter
from pathlib import Path
expected=json.loads(Path(__file__).with_name('receipt.json').read_text())
rows={}
for line in sys.stdin:
 j,d,U,o,t,m,e=json.loads(line)
 if j in rows or d not in (3,4) or o!=8 or not 0<=m<=t<=o: raise ValueError(j)
 if e['total']!=sum(e.get(k,0) for k in ('pass','cap','mark','dd','joint')):raise ValueError(j)
 rows[j]=(d,U,o,t,m,e)
out={}
for d in (3,4):
 c=Counter();cores=Counter();nt=0;empty=[];newempty=[]
 for j,(a,U,o,t,m,e) in sorted(rows.items()):
  if a!=d: continue
  nt+=1; c.update(e);cores[t,m]+=1
  if e.get('capclosed'):empty.append(j)
  elif e.get('closed'):newempty.append(j)
 out[d]=dict(types=nt,baseline=c['total'],single_cut=c['cap'],mark_cut=c['mark'],dd_cut=c['dd'],joint_cut=c['joint'],remain=c['pass'],single_emptied=len(empty),joint_emptied=len(newempty),single_ids=empty,joint_ids=newempty,cap_matrix=[[i,k,v] for (i,k),v in sorted(cores.items())])
 assert c['total']==c['cap']+c['mark']+c['dd']+c['joint']+c['pass']
if {str(k):v for k,v in out.items()}!=expected: raise ValueError(out)
print('PASS',len(rows),'types')

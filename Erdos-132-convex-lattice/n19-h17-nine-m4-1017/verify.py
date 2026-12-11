from pathlib import Path
import json,subprocess,tempfile,shutil,os
from generate import solve,profilecaps,edge,n
P=Path(__file__).resolve().parent
Ulist=solve(4)
def canon(U):return min(tuple(sorted(edge(a+s*x,a+s*y)for x,y in U))for a in range(n)for s in [-1,1])
A={canon(U):profilecaps(U)for U in Ulist};J=json.loads(subprocess.check_output(['node',str(P/'graph-only.cjs'),'4'],text=True))
assert len(A)==len(J)==91
for r in J:assert A.pop(canon(r['U']))==r['off']
assert not A
with tempfile.TemporaryDirectory(prefix='n19-direct-m4-')as t:
 T=Path(t);(T/'graphs4').mkdir()
 for f in ['direct.cjs','direct-alternate.cjs']:shutil.copy2(P/f,T/f)
 for i,U in enumerate(Ulist):(T/f'graphs4/u{i}.json').write_text(json.dumps(dict(n=n,U=U,D=[],off=profilecaps(U))))
 names=sorted(f'graphs4/u{i}.json'for i in range(91));initial=[]
 for name in names:
  q=json.loads(subprocess.check_output(['node','direct.cjs',name],cwd=T,env=dict(os.environ,BUDGET='200'),text=True));initial.append(q)
 assert initial==[json.loads(x)for x in (P/'direct4.out').read_text().splitlines()]
 retry=[]
 for q in initial:
  if q['closed']<10:retry.append(json.loads(subprocess.check_output(['node','direct.cjs',q['path']],cwd=T,env=dict(os.environ,BUDGET='20000'),text=True)))
 assert len(retry)==7 and retry==[json.loads(x)for x in(P/'retry4.out').read_text().splitlines()]
 assert all(q['closed']==10 and not q['opens']for q in retry)
 alternate=[]
 for name in names:alternate.append(json.loads(subprocess.check_output(['node','direct-alternate.cjs',name],cwd=T,env=dict(os.environ,BUDGET='20000'),text=True)))
 assert alternate==[json.loads(x)for x in(P/'alternate.out').read_text().splitlines()]
 assert all(q['closed']==10 and not q['opens']for q in alternate)
print('PASS mD4:91 independently enumerated diameter graphs;all910 chambers excluded;both rank traversals complete')

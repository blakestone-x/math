import os,sys,json,subprocess,zlib,base64
from pathlib import Path
os.chdir(Path(__file__).resolve().parent)
from input import *
def canon(U):return min(tuple(sorted(edge(a+s*x,a+s*y) for x,y in U)) for a in range(n) for s in (1,-1))
P={}
for U in solve(6):
 A={x for e in U for x in e};k=len(A)-6;assert k in (2,3,4,5,6)
 assert profilecaps(U)==4
 P[canon(U)]=(k,masks(U,14))
assert len(P)==277 and sum(v[1] for v in P.values())==106841
src=Path('pure.cjs').read_text().split('const K=Number')[0]+'''let R=[];for(let [i,r] of types().rows.entries()){if(seq(n).some(a=>seq(n).some(b=>b>a&&seq(n).some(c=>c>b&&r.U.every(e=>e.includes(a)||e.includes(b)||e.includes(c))))))continue;assert(!r.cyclic);R.push([i,r.k,r.U,hull14(r).ds.length]);}console.log(JSON.stringify(R));'''
J=json.loads(subprocess.check_output(['node','-e',src,'6']));assert len(J)==len(P)
D={}
for idx,k,U,z in J:
 assert P.pop(canon(U))==(k,z)
 a=D.setdefault((idx%4,'f'+str(k)),[0,0]);a[0]+=1;a[1]+=z
assert not P
mode='combined' if '--accelerated' in sys.argv else 'pure'
if mode=='combined':subprocess.run(['c++','-std=c++17','-O3','-shared','-fPIC','allfast.cpp','-o','allfast.node'],check=True)
R=json.load(open('receipt.json')); env=dict(os.environ);env.pop('SECTOR',None)
S={}
for j in range(4):
 q=subprocess.check_output(['node',mode+'.cjs','4',str(j),'6'],env=env,text=True).strip().splitlines()
 a=json.loads(q[0][7:]);assert a==json.loads(R[str(j)].splitlines()[0][7:])
 assert a['h']=={} and a['remaining']==0
 assert json.loads(zlib.decompress(base64.b64decode(q[1][8:]),-15))==[]
 for k,v in a['stats'].items():
  assert v[1:3]==D.get((j,k),[0,0])
  assert v[4:]==[0,0,0,0]
  s=S.setdefault(k,[0]*8)
  for i,x in enumerate(v):s[i]+=x
print('PER-TYPE independent canonical matching complete277/106841')
print('ALL h15,m6 CLOSED',json.dumps(S))

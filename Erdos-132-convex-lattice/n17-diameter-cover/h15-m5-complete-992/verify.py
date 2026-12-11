import json,zlib,base64,subprocess,os,sys
from pathlib import Path
from input import solve,profilecaps,masks,edge,n
from collections import Counter

def canon(U):
 return min(tuple(sorted(edge(a+s*x,a+s*y) for x,y in U)) for a in range(n) for s in (1,-1))
P={}
for U in solve(5):
 A={x for e in U for x in e}; k=len(A)-5
 assert k in [3,4,5]
 cap=profilecaps(U);assert cap==4
 P[canon(U)]=(k,masks(U,18-cap))
assert len(P)==100
src=Path('pure.cjs').read_text().split('const K=Number')[0]+'''let R=[];for(let r of types().rows){if(seq(n).some(i=>seq(n).some(j=>j>i&&seq(n).some(l=>l>j&&r.U.every(e=>e.includes(i)||e.includes(j)||e.includes(l))))))continue;assert(!r.cyclic);let v=hull14(r);R.push([r.k,r.U,v.ds.length]);}console.log(JSON.stringify(R));'''
J=json.loads(subprocess.check_output(['node','-e',src,'5'],text=True));assert len(J)==len(P)
for k,U,z in J:assert P.pop(canon(U))==(k,z)
assert not P
mode='combined' if '--accelerated' in sys.argv else 'pure'
if mode=='combined':subprocess.run(['c++','-std=c++17','-O3','-shared','-fPIC','allfast.cpp','-o','allfast.node'],check=True)
for sec,expected in [('f3',[60,40,74799,508,0,0,0,0]),('f4',[44,44,52252,496,0,0,0,0]),('f5',[16,16,22267,160,0,0,0,0])]:
 got=subprocess.check_output(['node',mode+'.cjs','1','0','5'],env={**os.environ,'SECTOR':sec},text=True).strip().splitlines()
 a=json.loads(got[0][7:]);assert a=={'J':0,'K':1,'stats':{sec:expected},'h':{},'remaining':0}
 assert json.loads(zlib.decompress(base64.b64decode(got[1][8:]),-15))==[]
 assert got==Path('final-pure-'+sec+'.out').read_text().strip().splitlines()
 print(sec,expected,flush=True)
print('All100 diameter orbits and149318 admissible d masks excluded; no terminal searches.')

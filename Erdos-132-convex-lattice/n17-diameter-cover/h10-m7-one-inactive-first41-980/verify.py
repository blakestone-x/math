import json,subprocess,sys,re
from pathlib import Path
from itertools import combinations
from collections import Counter

accelerated='--accelerated' in sys.argv
if accelerated:subprocess.run(['c++','-std=c++17','-O3','-shared','-fPIC','allfast.cpp','-o','allfast.node'],check=True)
SRC=Path('fast-rank.cjs' if accelerated else 'rank.cjs').read_text()
k="JSON.parse(require('node:fs').readFileSync(process.argv[2]||(__dirname+'/rows.json'),'utf8'))"
assert k in SRC
def run(rows,budget=False):
 s=SRC.replace(k,json.dumps(rows))
 if budget:s=s.replace('budget=90000','budget=1000000')
 out=subprocess.check_output(['node','-','7'],input=s,text=True)
 z=[];words=[]
 for l in out.splitlines():
  if l.startswith('START '):
   _,i,W=l.split(' ',2);W=json.loads(W)
  elif l.startswith('ASSIGN '):words.append(l.split()[-1])
  else:z.append((int(i),W,json.loads(l.split(' ',1)[1])))
 assert len(z)==2*len(rows)
 return z,words

S=json.loads(Path('one-masks-7.json').read_text());E={}
assert len(S)==84
s=Path('pairs-input.py').read_text().split('if __name__')[0]
k0='if not q:return int(all(v<=selected for e,v in needs.items() if e in selected))'
assert k0 in s
exec(s.replace(k0,'if not q:\n   if all(v<=selected for e,v in needs.items() if e in selected):STORE.append(sorted(selected))\n   return 1'),E)
ref={}
for f in ('low','next5','64','93'):
 j=json.loads(Path(f+'-ledger.json').read_text());assert not set(j)&set(ref);ref.update(j)
assert {int(i) for i in ref}=={i for i,t in enumerate(S) if t[4]<=37 or t[4] in (64,93)}
counts=Counter();allwords=[]
for i,expected in sorted(ref.items(),key=lambda z:int(z[0])):
 n=int(i);U,T,m,b,N=S[n];U=list(map(tuple,U))
 H=sorted({v for e in U for v in e});assert len(H)==9 and len(U)==7
 A=next(iter(set(range(10))-set(H)))
 Nb=lambda e,s:{v for a in e if s in a for v in a if v!=s}
 cap=set(map(tuple,E["profilecaps"](U)))
 B=[(a,b) for a,b in zip(H,H[1:]+H[:1]) if tuple(sorted((a,b))) in cap and all(len(Nb(U,c))<=2 for c in Nb(U,a)&Nb(U,b))]
 assert len(B)==T
 E['STORE']=[]; E['masks'](U,m);assert len(E['STORE'])==N
 R=[]
 for W in E['STORE']:
  if any(len(Nb(W,a)&Nb(W,b))>1 for a,b in combinations(range(10),2)):continue
  must=set(H)-Nb(W,A)
  C=[(a,b) for a,b in B if not (Nb(W,a)&Nb(W,b))]
  if any(len(must-{u for e in F for u in e})<=7-k for k in range(max(0,11-len(W)),min(7,len(C))+1) for F in combinations(C,k)):
   R.append([n,U,W])
 v,w=run(R);allwords.extend(w)
 counts[(N if N>37 else 37)]+=len(R)
 assert all(v[j][2]['c']==j%2 for j in range(len(v)))
 C=[a for _,_,a in v]
 r=[len(R),sum(a['visits'] for a in C),max(a['visits'] for a in C),sum(a['leaves'] for a in C),sum(not a['complete'] for a in C)]
 if isinstance(expected,dict):
  assert [v[j][1] for j in range(0,len(v),2)]==expected['marks'] and C==expected['cells'] and not r[-1]
 else: assert r==expected
 if r[-1]:
  assert n==59 and r[-1]==1
  bad=[u for _,u,c in v if not c['complete']];assert bad==[[[1,5],[1,7],[2,6],[2,9],[4,8],[5,9]]]
  z,w2=run([[n,U,bad[0]]],budget=True)
  assert not w2 and [c['visits'] for _,_,c in z]==[35323,92443] and all(c['complete'] and c['leaves']==0 for _,_,c in z)
 print(i,r,flush=True)
assert counts=={37:167,64:435,93:990}
word='358887531245787542468876235678234571246135232'
assert allwords==[word]*2
subprocess.run(['c++','-std=c++17','-O3','gram-pivot.cpp','-o','gram-pivot'],check=True)
z=subprocess.check_output(['./gram-pivot','0','1009','1'],input='10 1\n'+' '.join(word)+'\n',text=True)
assert z.split()[:3]==['0','120','120']
print('Verified 41 classes, 1592 masks, and one distinct full word excluded by rank120.')

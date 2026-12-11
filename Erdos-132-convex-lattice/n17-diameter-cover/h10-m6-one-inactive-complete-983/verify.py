import json,subprocess,sys,re
from pathlib import Path
from itertools import combinations
from collections import Counter
accelerated='--accelerated' in sys.argv
if accelerated:subprocess.run(['c++','-std=c++17','-O3','-shared','-fPIC','allfast.cpp','-o','allfast.node'],check=True)
SRC=Path('fast-rank.cjs' if accelerated else 'rank.cjs').read_text()
k="JSON.parse(require('node:fs').readFileSync(process.argv[2]||(__dirname+'/rows.json'),'utf8'))"
assert k in SRC
S=json.loads(Path('one-masks-6.json').read_text());assert len(S)==32
E={}
s=Path('pairs-input.py').read_text().split('if __name__')[0]
k0='if not q:return int(all(v<=selected for e,v in needs.items() if e in selected))'
assert k0 in s
exec(s.replace(k0,'if not q:\n   if all(v<=selected for e,v in needs.items() if e in selected):STORE.append(sorted(selected))\n   return 1'),E)
P=json.loads(Path('receipt.json').read_text())
def getrows(n):
 U,T,m,b,N=S[n];U=list(map(tuple,U))
 V=sorted({v for e in U for v in e});assert len(V)==9 and len(U)==6
 A=next(iter(set(range(10))-set(V)))
 Nb=lambda e,s:{v for a in e if s in a for v in a if v!=s}
 cap=set(map(tuple,E['profilecaps'](U)))
 B=[(a,b) for a,b in zip(V,V[1:]+V[:1]) if tuple(sorted((a,b))) in cap and all(len(Nb(U,c))<=2 for c in Nb(U,a)&Nb(U,b))]
 assert len(B)==T
 E['STORE']=[]; E['masks'](U,m);assert len(E['STORE'])==N
 R=[]
 for W in E['STORE']:
  if any(len(Nb(W,a)&Nb(W,b))>1 for a,b in combinations(range(10),2)):continue
  must=set(V)-Nb(W,A)
  C=[(a,b) for a,b in B if not (Nb(W,a)&Nb(W,b))]
  if any(len(must-{u for e in F for u in e})<=7-k for k in range(max(0,11-len(W)),min(7,len(C))+1) for F in combinations(C,k)):
   R.append([n,U,W])
 return R
allR={n:getrows(n) for n in range(len(S))}
assert sum(map(len,allR.values()))==10573
assert set(map(int,P['ledger']))=={n for n,v in allR.items() if len(v)<=P['cutoff']}
full=[]
for ns,e in P['ledger'].items():
 R=allR[int(ns)];assert len(R)==e['rows']
 out=subprocess.check_output(['node','-','6'],input=SRC.replace(k,json.dumps(R)),text=True)
 mark=[json.loads(l.split(' ',2)[2]) for l in out.splitlines() if l.startswith('START ')]
 assert mark==[[list(e) for e in v[2]] for v in R]
 C=[json.loads(l.split(' ',1)[1]) for l in out.splitlines() if re.match(r'^\d+ \{',l)]
 assert len(C)==2*len(R) and all(c['c']==i%2 for i,c in enumerate(C))
 assert all(c['complete'] for c in C)
 W=[l.split()[-1] for l in out.splitlines() if l.startswith('ASSIGN ')]
 assert W==e['words'] and sum(c['leaves'] for c in C)==len(W)==e['leafCount']
 full.extend(W)
 assert [len(C),sum(c['visits'] for c in C),max(c['visits'] for c in C)]==[e['cells'],e['visits'],e['max']]
 print(ns,e['rows'],e['cells'],e['visits'],e['max'],flush=True)
cert=json.loads(Path('certificates.json').read_text())
assert len(full)==12 and set(full)=={q['word'] for q in cert}
subprocess.run(['c++','-std=c++17','-O3','gram-pivot.cpp','-o','gram-pivot'],check=True)
subprocess.run([sys.executable,'gram-sign.py','certificates.json','./gram-pivot'],check=True)
print('Verified all 32 types and all ten distinct residual words.')

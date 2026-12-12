from pathlib import Path
from itertools import product
import argparse, json, subprocess
from support import allU,hcheck,candidates

ap=argparse.ArgumentParser()
ap.add_argument('--rank',action='store_true')
a=ap.parse_args()
s=json.loads(Path('h10-two-inactive-entire-final.json').read_text())
cert=json.loads(Path('word-certificates.json').read_text())
assert len(cert)==12
Uall=allU()
assert list(map(len,Uall))==[4,5,5,6,6,6,6,7,7,7]
words=set()
for t in range(3):
 p=json.loads(Path(f'h10-two-inactive-final-type{t}.json').read_text())
 U=Uall[t];P=candidates(U);assert list(map(list,U))==p['diameters']
 _,_,ct,h=hcheck(U,c4=False)
 M=set(h)
 V=p['coverage'];assert M==set(V['ms'])
 def transform(e,b,d):return tuple(sorted((b*x+d)%10 for x in e))
 maps={tuple(P.index(transform(e,b,d)) for e in P)
       for b,d in product((1,-1),(0,5))
       if {transform(e,b,d) for e in U}==set(U)}
 assert maps=={tuple(q) for q in V['maps']}
 def orb(m):return {sum(((m>>i)&1)<<j for i,j in enumerate(q)) for q in maps}
 assert all(orb(m)<=M for m in M)
 reps={min(orb(m)) for m in M}
 assert reps==set(V['reps'])==set(map(int,p['ledger']))
 ekeys=list(__import__('itertools').combinations(range(10),2))
 C=[];W=set()
 for m in sorted(reps):
  ref=p['ledger'][str(m)];cc=ref['cells'];ww=set(ref['words'])
  assert len(cc)==2 and {c['c'] for c in cc}=={0,1}
  assert all(c['complete'] and 0<c['visits']<90000 for c in cc)
  assert sum(c['leaves'] for c in cc)>=len(ww)
  assert bool(sum(c['leaves'] for c in cc))==bool(ww)
  for w in ww:
   assert len(w)==45 and {e for e,k in zip(ekeys,w) if k=='8'}==set(U)
   assert {e for e,k in zip(ekeys,w) if k=='7'}=={e for i,e in enumerate(P) if m>>i&1}
  if a.rank:
   log=subprocess.check_output(['node','rank.cjs',str(t),str(m)],text=True)
   cells=[];leaves=[]
   for line in log.splitlines():
    if line.startswith('ASSIGN '):
     _,k,c,w=line.split();assert int(k)==m;leaves.append((int(c),w))
    else:
     k,rest=line.split(' ',1);assert int(k)==m;cells.append(json.loads(rest))
   assert cells==cc and {w for _,w in leaves}==ww
   assert all(c['leaves']==sum(j==c['c'] for j,_ in leaves) for c in cc)
  C.extend(cc);W.update(ww)
 got=[len(reps),sum(c['visits'] for c in C),max(c['visits'] for c in C),sum(c['leaves'] for c in C),len(W)]
 assert got==s['summary'][str(t)],(t,got)
 words|=W
 print(t,len(M),got,flush=True)
assert words=={v['word'] for v in cert}
print('870 exact chamber receipts; all remaining rank words accounted for.')

"""Certify non-planarity of every emitted rank labelling by cubic Gram-minor span.
Usage: node labels-simple.cjs 9 | python3 gram-final.py
For a second deterministic independent pivot sample: python3 gram-final.py 1009 2026 4 <labels-simple.out
"""
import sys,json,itertools,random
from collections import Counter
V=11
P=int(sys.argv[1]) if len(sys.argv)>1 else 65537
S=int(sys.argv[2]) if len(sys.argv)>2 else 123
O=int(sys.argv[3]) if len(sys.argv)>3 else 0
assert P>=2 and all(P%d for d in range(2,int(P**0.5)+1))
E=list(itertools.combinations(range(V),2));M=list(itertools.combinations_with_replacement(range(1,9),3));ix={t:i for i,t in enumerate(M)}
C=list(itertools.combinations([i for i in range(V) if i!=O],3)); assert len(M)==120 and len(C)==120
perms=[(p,(-1)**sum(p[i]>p[j] for i,j in itertools.combinations(range(3),2))) for p in itertools.permutations(range(3))]
def rank_and_count(row):
 assert len(row)==len(E) and set(row)<=set(range(1,9))
 rank=dict(zip(E,row));q={}
 def dist(i,j):return rank[tuple(sorted((i,j)))]
 for i in range(V):
  for j in range(V):
   if O in (i,j):continue
   f=Counter([dist(O,i),dist(O,j)])
   if i!=j:f[dist(i,j)]-=1
   q[i,j]=[(a,b) for a,b in f.items() if b]
 rng=random.Random(S);piv={}
 for trial in range(1,501):
  R,T=((4,5,6),(8,9,10)) if trial==1 else (rng.choice(C),rng.choice(C));v=[0]*len(M)
  for pi,sign in perms:
   for x,u in q[R[0],T[pi[0]]]:
    for y,w in q[R[1],T[pi[1]]]:
     for z,t in q[R[2],T[pi[2]]]:
      v[ix[tuple(sorted((x,y,z)))]]+=sign*u*w*t
  for i in range(len(M)):
   a=v[i]%P
   if not a:continue
   if i not in piv:
    inv=pow(a,-1,P);piv[i]=[0]*i+[x*inv%P for x in v[i:]]
    break
   r=piv[i]
   for j in range(i,len(v)):v[j]=(v[j]-a*r[j])%P
  if len(piv)==len(M):return len(piv),trial
 return len(piv),500
o=json.load(sys.stdin);assert all(v[0] for v in o['chambers']),"exhausted chamber";R=[];bad=[]
for lab in o['labels']:
 a=rank_and_count(lab);R.append(a)
 if a[0]!=120:bad.append(lab)
print(json.dumps(dict(r=o['r'],chambers=o['chambers'],leafCount=o['leafCount'],nLabels=len(o['labels']),minRank=min((v[0] for v in R),default=None),maxMinorRows=max((v[1] for v in R),default=None),notClosed=bad)))

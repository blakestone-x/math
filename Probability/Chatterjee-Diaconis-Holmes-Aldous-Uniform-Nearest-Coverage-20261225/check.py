from itertools import combinations,product
from fractions import Fraction as Q
from random import Random
from math import comb

def matchings(V):
 if not V: yield (); return
 i,*R=V
 for j in R:
  for m in matchings([k for k in R if k!=j]): yield ((i,j),)+m

def trial(N,seed):
 rng=Random(seed); V=list(range(N));
 # arbitrary directed discrete threshold levels, including ties
 A=[[rng.randrange(1,6) if i!=j else 999 for j in V] for i in V]
 lists=[sorted((j for j in V if j!=i),key=lambda j:(A[i][j],j)) for i in V]
 masks=[[{j for j in V if j!=i and A[i][j]<=r} for i in V] for r in range(6)]
 pair=list(matchings(V)); m2=[0]*N; counts={}; checks=0;max2=0
 for M in pair:
  idx={i:k for k,e in enumerate(M) for i in e}; partner={i:j for a,b in M for i,j in [(a,b),(b,a)]}
  bad=[[i for i in V if partner[i] in lists[i][:d]] for d in range(N)]
  for d in range(N): m2[d]+=len(bad[d])**2
  activ=[[0]*N for _ in range(N)]
  for orient in product((0,1),repeat=N//2):
   R={e[z] for e,z in zip(M,orient)}; key=tuple(sorted(R));counts[key]=counts.get(key,0)+1
   B=set(V)-R; sign=[1 if i in R else -1 for i in V]; fs=[]
   for r in range(6):
    F=sum(sign[i] for i in V if masks[r][i]<=B)
    IR=sum(1 for i in R if masks[r][i]<=B); IB=sum(1 for i in B if masks[r][i]<=B)
    assert F==IR-IB
    fs.append(F)
    assert F==sum(sum(sign[i] for i in V if len(masks[r][i])==d and set(lists[i][:d])<=B) for d in range(N))
   max2+=max(abs(f) for f in fs)**2
   for d in range(N):
    for i in V:
     alive=set(lists[i][:d])<=B;activ[d][i]+=alive
     if i in bad[d] or len({idx[j] for j in lists[i][:d]})<d:continue
     alpha=Q(1,d+1)*(Q(d,d+1)**d) if d else Q(1)
     # exact probability retention by all pair tags, independent of orientation
     pr=Q(0)
     for tags in product((0,1),repeat=N//2):
      if tags[idx[i]] and not any(tags[idx[j]] for j in lists[i][:d]):
       pr+=Q(1,d+1)**sum(tags)*Q(d,d+1)**(N//2-sum(tags)) if d else int(all(tags))
     assert pr==alpha; checks+=1
  for d in range(N):
   for i in V:
    distinct=len({idx[j] for j in lists[i][:d]})==d
    assert Q(activ[d][i],2**(N//2))==(Q(1,2**d) if distinct else 0)
 for d in range(N): assert Q(m2[d],len(pair))<=4*d*d+4*d
 assert len(counts)==comb(N,N//2) and len(set(counts.values()))==1
 assert Q(max2,len(pair)*2**(N//2))<=126**2*N
 return checks,len(pair)*2**(N//2),Q(max2,len(pair)*2**(N//2))
if __name__=='__main__':
 totals=[0,0]
 for N,seeds in [(2,4),(4,4),(6,3),(8,1)]:
  for seed in range(seeds):
   a,b,c=trial(N,seed);totals[0]+=a;totals[1]+=b;print(N,seed,a,b,c)
 print('PASS:',totals[0],'exact retention probability checks,',totals[1],'matching-orientation configurations')

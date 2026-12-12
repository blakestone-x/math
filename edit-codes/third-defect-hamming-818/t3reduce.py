from itertools import permutations, product
from collections import Counter,defaultdict
def canon(s,mode):
 e=[(int(s[2*i])-1,int(s[2*i+1])-1) for i in range(6)]
 W=[[0]*9 for i in range(9)]
 for i,(a,b) in enumerate(e):
  z=1 if mode==0 else 1+((i>=3)^(mode==2));W[a][b]=W[b][a]=z
 groups=defaultdict(list)
 for i in range(9):groups[tuple(W[i].count(z) for z in (1,2))].append(i)
 best=None
 for P in product(*[permutations(groups[k]) for k in sorted(groups)]):
  p=sum(P,());k=bytes(W[p[i]][p[j]] for i in range(9) for j in range(i))
  if best is None or best>k:best=k
 return best
def reduce(path):
 A=[x.split() for x in open(path)]
 unique=set();U=defaultdict(set);C=defaultdict(set);passing=defaultdict(set);half=defaultdict(dict)
 for s,_,tau,_,L,R in A:
  p,q0,q1=[canon(s,i) for i in range(3)]; assert q0 not in unique;unique.add(q0)
  U[tau].add(p);q=min(q0,q1);C[tau].add(q);half[tau].setdefault(q,{})[q0]=(L,R)
  if L==R=='1':passing[tau].add(q)
 for tau,scope in sorted(C.items()):
  ucpass={canon(s,0) for s,_,t,_,L,R in A if t==tau and L==R=='1'}
  print('cover',tau,'uncolored',len(U[tau]),'uncolored both-H realizable',len(ucpass),'colored modulo side-swap',len(scope),'both H modulo swap',len(passing[tau]))
  for q,v in half[tau].items():
   if len(v)==1: assert len(set(next(iter(v.values()))))==1
   if len(v)==2:
    a,b=v.values();assert a==tuple(reversed(b))
if __name__=='__main__':
 import sys
 reduce(sys.argv[1])

from itertools import product,combinations
from collections import Counter
from math import comb

def tree(seq,n):
 d=[1]*n
 for v in seq:d[v]+=1
 T=[]
 for v in seq:
  u=d.index(1);T.append(tuple(sorted((u,v))));d[u]-=1;d[v]-=1
 T.append(tuple(i for i in range(n) if d[i]==1))
 return T

def check(n,H,expected):
 H=set(H);r=[sum(i in e for e in H) for i in range(n)];s=n-2;C=2*(comb(n,2)-len(H))-n+comb(s,2)
 G=set(combinations(range(n),2))-H
 shock=[(a,b) for a,b in combinations(G,2) if set(a)&set(b)]
 count=Counter();total=0
 for seq in product(range(n),repeat=s):
  t=Counter(seq)
  hubs=[i for i in range(n) if t[i]==s-r[i]]
  if not hubs:continue
  T=set(tree(seq,n))
  if T&H:continue
  assert len(hubs)==1
  D=sum(a in T or b in T for a,b in shock)-C
  assert D==(s*s-sum(v*v for v in t.values()))//2-sum(r[i]*t[i] for i in range(n))
  count[D]+=1;total+=1
 assert count==Counter(expected), (n,H,count,expected)
 return total
allN=0
for n in range(7,9):
 allN+=check(n,[],{0:n})
 N=n-2;allN+=check(n,[(0,1)],{0:3*N})
 N=n-3;allN+=check(n,[(0,1),(0,2)],{1:N*(N-1),0:6*N})
 N=n-4;allN+=check(n,[(0,1),(2,3)],{0:5*N,-1:8})
print('8 fixtures',allN,'saturated labelled trees checked via exact shock incidence')

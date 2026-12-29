from functools import lru_cache
from collections import defaultdict
# Literal tree rules for source spider S(1,3,7), all edge variables incl permanent pendant zero.
E=[];k=1
for x in (1,3,7):
    v=0
    for _ in range(x+1):E.append((v,k));v=k;k+=1
inc=defaultdict(list)
for i,(a,b) in enumerate(E):inc[a].append((i,1));inc[b].append((i,2))
M=[i for i,(a,b) in enumerate(E) if len(inc[a])>1 and len(inc[b])>1]
@lru_cache(None)
def grundy(s):
    opts=set()
    for i in M:
        if s[i]:continue
        a,b=E[i]
        for d in (1,2):
            ss=s[:i]+(d,)+s[i+1:]
            if any(all(ss[j]==sign for j,sign in inc[v]) or all(ss[j]==3-sign for j,sign in inc[v]) for v in (a,b)):continue
            opts.add(grundy(ss))
    x=0
    while x in opts:x+=1
    return x
assert grundy((0,)*len(E))==0 and len(M)==11 and k==15
print('S(1,3,7): vertices=15, markable=11, Grundy=0;',grundy.cache_info())
# Exact multiset parity bias formulas by coefficient of (1-x)^(-E)(1+x)^(-O).
from math import comb
from fractions import Fraction as F
z=0
for N in range(2,50):
 for E0 in range(1,N):
  O=N-E0
  if abs(E0-O)*3>N:continue
  d=F(abs(E0-O),N)
  for k0 in range(1,30):
   num=sum((-1)**j*comb(O+j-1,j)*comb(E0+k0-j-1,k0-j) for j in range(k0+1));den=comb(N+k0-1,k0);v=abs(F(num,den))
   assert v<=F(1,3) and v<=F(6,k0+1)
   if k0>=2:assert v<=d*d+F(1-d*d,N+1)
   z+=1
print('Exact multiset bias bounds',z,'cases PASS')

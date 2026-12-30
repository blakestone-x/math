from fractions import Fraction as F
from itertools import combinations_with_replacement
from collections import Counter
from math import gcd,lcm

def trace_rank1(xs,c,w):
    # Direct rank-one exponential-polynomial basis, p∈Q/Z.
    pts={F(i,abs(a)) for a in xs for i in range(abs(a))}
    C=Counter()
    for p in pts:
        if ((w-1)*p).denominator!=1: continue
        s=sum((p*a).denominator==1 for a in xs)
        ph=F(p*(w-1)*c)
        assert (2*ph).denominator==1
        sign=(-1)**int(2*ph)
        for i in range(s):
            C[s-1-i]+=sign*(w**i)
    return {j:v for j,v in C.items() if v}

def count(xs,c,w,interior):
    z=F(sum(map(abs,xs)),2)
    return sum((w-1)*(c+m)==0 and (abs(c+m)<z if interior else abs(c+m)<=z)
               for m in range(-int(z)-3,int(z)+4))
nfixture=ntrans=nint=nclosed=0
for size in range(1,5):
 for xs in combinations_with_replacement(range(1,7),size):
  for c in (F(0),F(1,2)):
   for w in (-1,1):
    xtr=trace_rank1(xs,c,w)
    empty=(c+F(sum(xs),2)).denominator==1
    sigma=w**len(xs)
    assert sum(xtr.values())+sigma*empty==count(xs,c,w,False)
    assert sum(xtr.values())+(-1 if w==1 else 1)*sigma*empty==count(xs,c,w,True)
    nfixture+=1;nint+=1;nclosed+=1
    # independently use direct basis traces at every dilated list
    for n in range(1,8):
      got=trace_rank1(tuple(n*a for a in xs),n*c,w)
      if w==1: expected={j:n*v for j,v in xtr.items()}
      elif n%2: expected=xtr
      else:
        # C_w=Z/2; image trivial; two q lifts, local D(X) only.
        expected={len(xs)-1-i:2*(-1)**i for i in range(len(xs))}
      assert got==expected
      ntrans+=1
print(nfixture,ntrans,nint,nclosed)

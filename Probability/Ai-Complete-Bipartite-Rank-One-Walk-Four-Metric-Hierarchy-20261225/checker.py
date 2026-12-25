from itertools import product
from fractions import Fraction as Q
from collections import Counter

def rank(M,q):
    a=len(M); b=len(M[0]) if a else 0
    M=[list(row) for row in M]; r=0
    for j in range(b):
      x=next((i for i in range(r,a) if M[i][j]),None)
      if x is None: continue
      M[r],M[x]=M[x],M[r]; v=pow(M[r][j],-1,q)
      M[r]=[v*y%q for y in M[r]]
      for i in range(r+1,a):
        v=M[i][j]; M[i]=[(y-v*z)%q for y,z in zip(M[i],M[r])]
      r+=1
    return r
def phi(q,n):
    z=Q(1)
    for i in range(1,n+1):z*=1-Q(1,q**i)
    return z
def p(q,a,c,i):
    if not(max(0,-c)<=i<=a): return Q(0)
    return Q(q)**(-i*(i+c))*phi(q,a)*phi(q,a+c)/(phi(q,i)*phi(q,i+c)*phi(q,a-i))
for q,a,b in [(2,1,4),(2,2,3),(2,2,4),(3,1,3),(3,2,2)]:
  Z=(0,)*(a*b); states=list(product(range(q),repeat=a*b)); ranks={s:rank([s[i*b:(i+1)*b] for i in range(a)],q) for s in states}
  increments=Counter(tuple(x*y%q for x in u for y in v) for u in product(range(q),repeat=a) for v in product(range(q),repeat=b))
  counts=Counter({Z:1}); denominator=1
  N=Counter(ranks.values())
  for t in range(9):
    pmf=Counter({h:Q(sum(v for s,v in counts.items() if a-ranks[s]==h),denominator) for h in range(a+1)})
    for h in range(a+1):
      exact=sum(p(q,a,t-a,i)*p(q,a-i,b-a+i,h-i) for i in range(h+1))
      assert pmf[h]==exact,(q,a,b,t,h)
    likelihood=[Q(counts[s]*len(states),denominator) for s in states]
    assert 1-min(likelihood)==1-p(q,a,t-a,0)
    assert sum((z-1)**2 for z in likelihood)/len(states)==sum(N[r]*Q(q)**(-2*t*r) for r in range(1,a+1))
    assert max(abs(z-1) for z in likelihood)==sum(N[r]*Q(q)**(-t*r) for r in range(1,a+1))
    new=Counter()
    for s,w in counts.items():
      for h,v in increments.items():
        new[tuple((x+y)%q for x,y in zip(s,h))]+=w*v
    counts=new; denominator*=q**(a+b)
  print('PASS',q,a,b)

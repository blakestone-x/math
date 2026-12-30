from fractions import Fraction as F
from math import comb
from functools import lru_cache

def choose(n,k):
    return comb(n,k) if 0<=k<=n else 0

def conditional(m,j,p,rule):
    q=1-(1-p)**j
    if rule=="independent":
        return [choose(m,z)*q**z*(1-q)**(m-z) for z in range(m+1)]
    if rule=="shared":
        return [F(1)] if m==0 else [1-q]+[F(0)]*(m-1)+[q]
    mean=m*q; lo=mean.numerator//mean.denominator
    d=[F(0)]*(m+1);d[lo]=1-(mean-lo)
    if lo<m:d[lo+1]=mean-lo
    return d

def chain(n,c,p,gamma,beta,rule):
    lam=beta/(p*c*(c-1)); den=comb(n,c)
    @lru_cache(None)
    def dist(s,i):
        if i==0:
            return tuple(F(z==n-s) for z in range(n+1))
        r=n-s-i
        rate=[F(0)]*(s+1)
        for m in range(min(c,s)+1):
            for j in range(min(c-m,i)+1):
                w=F(choose(s,m)*choose(i,j)*choose(r,c-m-j),den)
                if not w:continue
                d=conditional(m,j,p,rule)
                for z in range(1,m+1):
                    rate[z]+=n*lam*w*d[z]
        assert sum(z*rate[z] for z in range(1,s+1))<=beta*s*i/(n-1)
        total=gamma*i+sum(rate)
        out=[gamma*i*v for v in dist(s,i-1)]
        for z in range(1,s+1):
            if rate[z]:
                for k,v in enumerate(dist(s-z,i+z)):out[k]+=rate[z]*v
        assert sum(out)==total
        return tuple(v/total for v in out)
    return dist

cases=states=caps=strict=equal=0
counter=None
for n in range(3,9):
  for p in [F(1,4),F(1,2),F(3,4)]:
    for beta in [F(1,2),F(1),F(3)]:
      gamma=F(1)
      pd=chain(n,2,p,gamma,beta,"independent")
      for c in range(3,n+1):
       for rule in ["independent","shared","lower"]:
        gd=chain(n,c,p,gamma,beta,rule);cases+=1
        for s in range(n+1):
         for i in range(n-s+1):
          a,b=pd(s,i),gd(s,i);states+=1
          for k in range(1,n+1):
            da=sum(min(k,z)*(a[z]-b[z]) for z in range(n+1))
            assert da>=0,(n,p,beta,c,rule,s,i,k)
            caps+=1
            if k==n:
             if s>0 and i>0 and s+i>=3:assert da>0;strict+=1
             else:assert da==0;equal+=1
          if counter is None:
           for k in range(1,n+1):
            if sum(b[k:])>sum(a[k:]):
             counter=(n,p,beta,c,rule,s,i,k,sum(a[k:]),sum(b[k:]));break
print("cases",cases,"states",states,"cap checks",caps,"strict mean",strict,"equality",equal)
print("counterexample ordinary stochastic order:",counter)

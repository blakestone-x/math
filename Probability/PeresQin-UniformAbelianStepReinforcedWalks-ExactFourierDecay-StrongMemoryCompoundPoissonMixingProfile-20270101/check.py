from fractions import Fraction as F
from collections import defaultdict, Counter
from math import factorial

N=18
def mul(a,b):
    c=[F(0)]*N
    for i,x in enumerate(a):
        if x:
            for j,y in enumerate(b[:N-i]):
                if y:c[i+j]+=x*y
    return c
def powp(a,k):
    r=[F(1)]+[F(0)]*(N-1)
    for _ in range(k):r=mul(r,a)
    return r
def binomial_series(v,b):
    # (1-v)**(-b)
    out=[F(1)]+[F(0)]*(N-1); coeff=F(1)
    for k in range(1,N):
        coeff*= (b+k-1)/k
        p=powp(v,k)
        if not any(p):break
        out=[x+coeff*y for x,y in zip(out,p)]
    return out
def series(a,q):
    nu=(1-a)/(q*a);w=[F(0)]*N
    for j in range(N-1):
        w[j+1]=a*binomial_series(powp(w,q),nu)[j]/(j+1)
    return mul(powp(w,q-1),binomial_series(powp(w,q),1+nu))
def forest(a):
    states={(1,):F(1)}
    hist=[states]
    for n in range(1,N):
        new=defaultdict(F)
        for s,p in states.items():
            new[tuple(sorted(s+(1,)))]+=p*(1-a)
            for j,m in Counter(s).items():
                t=list(s);t.remove(j);t.append(j+1)
                new[tuple(sorted(t))]+=p*a*j*m/n
        assert sum(new.values())==1
        hist.append(new);states=new
    return hist
checks=0
for a in [F(1,5),F(1,2),F(4,5),F(19,20)]:
    hist=forest(a)
    for q in range(2,7):
        p=series(a,q)
        for n,h in enumerate(hist,1):
            v=sum((prob for s,prob in h.items() if all(j%q==0 for j in s)),F(0))
            assert v==p[n-1],(a,q,n,v,p[n-1])
            checks+=1
print('exact Yule-series vs forest recursion:',checks,'PASS')

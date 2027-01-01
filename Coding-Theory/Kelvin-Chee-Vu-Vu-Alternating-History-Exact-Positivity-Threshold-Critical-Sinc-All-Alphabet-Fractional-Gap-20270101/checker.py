from fractions import Fraction as Q
from functools import lru_cache
from math import factorial
from itertools import product
def canon(x):
    d={}
    return tuple(d.setdefault(c,len(d)) for c in x)
def patterns(n):
    def rec(x):
        if len(x)==n:yield x;return
        for b in range(max(x)+2 if x else 1):yield from rec(x+(b,))
    return rec(())
@lru_cache(None)
def history(x):
    if not x:return (1,)
    ds={x[:i]+x[i+1:] for i in range(len(x))}
    # Different deletions remain distinct even if canon(y) coincides.
    hs=[history(canon(y)) for y in ds]
    return (1,)+tuple(sum(v[j] for v in hs) for j in range(len(x)))
def val(x,t):
    n=len(x);return sum(Q((-1)**j*c,factorial(j))*t**j for j,c in enumerate(history(canon(x))))
t=Q(71,250);r=Q(1,2);lam=Q(417,1000);c=1-r-lam;A=(1-2*t)*t*t/2
assert r*lam-t+c*(r+lam)>=0
assert A-c*r*lam>=0
assert 1-t-(r+lam)+r*lam>0
assert A<=t*r
fixture=0
for n in range(10):
    for x in patterns(n):
        p=val(x,t)
        assert 0<p<=1
        fixture+=1
print('universal positivity exact parameter inequalities and',fixture,'equality-pattern histories PASS')
# Exact formal reciprocal of denominator 1+sin(tz)-z cos(tz).
def alt_series(t,N):
    den=[Q(1)]+[Q(0)]*N
    for k in range(1,N+1,2):
        den[k]+=(-1)**((k-1)//2)*t**k/factorial(k)
        den[k]-=(-1)**((k-1)//2)*t**(k-1)/factorial(k-1)
    out=[Q(1)]
    for n in range(1,N+1):out.append(-sum(den[k]*out[n-k] for k in range(1,n+1)))
    return out
# Independently compute histories from interval α and gamma recurrences.
def alt_rec(t,N):
    a=[Q(1)]
    for n in range(1,N+1):
        a.append(sum(a[l-1]*a[n-l] for l in range(1,n+1) if (n-l)%2==0)/n)
    g=[Q(1)]
    for n in range(1,N+1):
        g.append(sum(a[l-1]*g[n-l] for l in range(1,n+1))/n)
    p=[Q(1)] # index j+1 represents Pi_j
    for n in range(1,N+2):p.append(sum((-t)**i*a[i]*p[n-i-1] for i in range(n)))
    return [sum((-t)**i*g[i]*p[n-i] for i in range(n+1)) for n in range(N+1)]
count=0
for z in (Q(1,4),Q(71,250),Q(3,10),Q(1,3),Q(1,2)):
    a=alt_series(z,40)
    assert a==alt_rec(z,40)
    for n in range(10):assert a[n]==val(tuple(i%2 for i in range(n)),z)
    count+=len(a)
assert any(x<0 for x in alt_series(Q(1,3),40))
print('alternating reciprocal/interval-recursion exact',count,'coefficients PASS')
# Check generalized binomial mean on alphabet q via equality pattern weights.
def choose(a,j):
    v=Q(1)
    for i in range(j):v*=Q(a-i,i+1)
    return v
ct=0
for q in range(2,7):
    for n in range(8):
        actual=Q(0)
        for x in patterns(n):
            k=max(x)+1 if x else 0
            m=1
            for i in range(k):m*=q-i
            actual+=m*val(x,t)
        actual/=q**n
        expected=sum(choose(Q(n)+Q(1,q-1),j)*(-t*Q(q-1,q))**j for j in range(n+1))
        assert actual==expected
        ct+=1
print('generalized binomial mean',ct,'exact alphabet/length fixtures PASS')

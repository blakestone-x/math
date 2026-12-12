"""Independent checks for the uniform packed-matrix formulas."""
from functools import lru_cache
from math import comb, factorial, exp, expm1, log
from fractions import Fraction

@lru_cache(None)
def weak(n,h):
    if h==0:return int(n==0)
    return comb(n+h-1,n)
def cols(n,k,m):
    return sum((-1)**(m-j)*comb(m,j)*weak(n,k*j) for j in range(m+1))
def packed(n,k,m):
    return sum((-1)**(k-i)*comb(k,i)*cols(n,i,m) for i in range(k+1))
def literal(n,k,m):
    def go(idx,left,rows,columns):
        if idx==k*m:
            if left: return 0,0
            return int(columns==(1<<m)-1),int(rows==(1<<k)-1 and columns==(1<<m)-1)
        a,b=divmod(idx,m);c=d=0
        for z in range(left+1):
            x,y=go(idx+1,left-z,rows|((1<<a) if z else 0),columns|((1<<b) if z else 0))
            c+=x;d+=y
        return c,d
    return go(0,n,0,0)
lit=0
for n in range(1,7):
    for k in range(1,min(n,4)+1):
        for m in range(1,min(n,4)+1):
            assert literal(n,k,m)==(cols(n,k,m),packed(n,k,m))
            lit+=1

N=260
cycles=[[1]]
onto=[[1]]
for n in range(1,N+1):
    prev=cycles[-1]
    cycles.append([(n-1)*(prev[i] if i<n else 0)+(prev[i-1] if i else 0)
                   for i in range(n+1)])
    prev=onto[-1]
    onto.append([i*((prev[i] if i<n else 0)+prev[i-1]) if i else 0
                 for i in range(n+1)])
def burnside(n,k,m,require_k):
    value=sum(cycles[n][s]*(onto[s][k] if require_k else k**s)*onto[s][m]
              for s in range(max(k if require_k else 1,m),n+1))
    q,r=divmod(value,factorial(n));assert not r
    return q
small=0
for n in range(1,14):
    for k in range(1,n+1):
        for m in range(1,n+1):
            assert burnside(n,k,m,False)==cols(n,k,m)
            assert burnside(n,k,m,True)==packed(n,k,m)
            small+=1
print('PASS literal weak compositions:',lit,'shape/weight triples')
print('PASS independent inclusion-exclusion vs Burnside:',small,'shape/weight triples')

def lam(n,k):
    lo=0.;hi=n/k
    for _ in range(80):
        c=(lo+hi)/2
        if c/(-expm1(-c))>n/k:hi=c
        else:lo=c
    return (lo+hi)/2
for n in (60,120,260):
    ans=[]
    for k,m in [(1,n),(2,2),(max(1,n//10),n//2),(n//2,n//2),(n//2,n-1),(n-1,n-1),(n,n)]:
        a=burnside(n,k,m,True);b=burnside(n,k,m,False)
        scaled=float(Fraction(a*k**n,b*onto[n][k]))/exp((lam(n,k)-n/k)*lam(n,m)/2)
        ans.append((k,m,round(scaled,8)))
    print('Fixed shape correction diagnostic n=',n,ans)

# Binary cells use falling instead of rising factorials before inclusion-exclusion.
binary=0
for n in range(1,12):
    for k in range(1,n+1):
        for m in range(1,n+1):
            true=sum((-1)**(k+m-i-j)*comb(k,i)*comb(m,j)*comb(i*j,n)
                      for i in range(k+1) for j in range(m+1))
            alt=sum((-1)**(n-c)*cycles[n][c]*onto[c][k]*onto[c][m]
                      for c in range(max(k,m),n+1))
            assert alt==factorial(n)*true
            binary+=1
print('PASS binary inclusion-exclusion vs signed Stirling:',binary,'shape/weight triples')

F=[sum(r) for r in onto]
G=[sum(k*v for k,v in enumerate(r)) for r in onto]
for n in (8,16,40,100,260):
    q=[cycles[n][s] for s in range(n+1)]
    W=sum(c*f*f for c,f in zip(q,F))
    S=sum(c*f*g for c,f,g in zip(q,F,G))
    H=sum(c*g*g for c,g in zip(q,G))
    cov=Fraction(H*W-S*S,W*W)
    print('Exact marked-mixture covariance diagnostic n=',n,float(cov),'n² residual:',n*n*(float(cov)-1/8-(log(2)**2/12-1/8)/n))

for n in (8,16,40,100,260):
    q=[cycles[n][s]*(-1)**(n-s) for s in range(n+1)]
    W=sum(c*f*f for c,f in zip(q,F))
    S=sum(c*f*g for c,f,g in zip(q,F,G))
    H=sum(c*g*g for c,g in zip(q,G))
    cov=float(Fraction(H*W-S*S,W*W))
    print('Exact binary covariance diagnostic n=',n,cov,'n² residual:',n*n*(cov+1/8-(log(2)**2/12+1/8)/n))

# At k=n, m variable, each row has one positive unit, so all matrices are
# simply functions assigning one column to each row, with each column used.
for n in range(1,25):
    assert sum(burnside(n,n,m,True) for m in range(1,n+1))==F[n]
print('PASS k=n exact ordered-Bell identity through n=24')

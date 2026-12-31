from fractions import Fraction as F
from math import factorial
cases=0; checks=0
def diff(v):
    return [v[i+1]-v[i] for i in range(len(v)-1)]
for n in range(4,41):
    A=[]
    for l in range(2,n-1):
        m=n-l
        row=[F(0) for _ in range(n-3)]
        for j in range(1,l):
            for k in range(1,m):
                den=l*(l-1)*m*(m-1)
                row[n-j-k-2]+=F(j*(m-k),den)
                row[j+k-2]+=F(k*(l-j),den)
        assert sum(row)==F(1,2)
        A.append(row)
    for r in range(n-3):
        v=[(2*l-n)**r for l in range(2,n-1)]
        w=[sum(x*y for x,y in zip(row,v)) for row in A]
        assert w==[(-1)**r*x for x in reversed(w)]
        for _ in range(r): w=diff(w)
        lam=F(2,(r+1)*(r+4)) if r%2==0 else F(-2,(r+2)*(r+3))
        assert all(x==lam*2**r*factorial(r) for x in w)
        checks+=len(w)
    hits=[r for r in range(0,n-3,2) if F(2,(r+1)*(r+4))==F(1,n-1)]
    assert len(hits)<=1
    if hits: print('exception',n,hits[0])
    cases+=1
print('PASS',cases,checks)

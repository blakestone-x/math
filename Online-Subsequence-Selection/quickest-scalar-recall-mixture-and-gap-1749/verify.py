"""Independent finite tests for the scalar-recall comparison, standard library only."""
from fractions import Fraction as F
from itertools import combinations, product
from math import comb
if not __debug__: raise SystemExit("enable assertions")

def integral(c,r,s,l,h):
    # Integral of (t-c)^r (1-t)^s on [l,h].
    return sum(comb(s,j)*(-1)**j*(1-c)**(s-j)
               *((h-c)**(r+j+1)-(l-c)**(r+j+1))/(r+j+1)
               for j in range(s+1))

def prefix_test(w,n,k):
    # Literal sorted costs, costs are 0,1,3,7 truncated.
    costs=(0,1,3,7)[:len(w)]
    def masses():
        D=sum(w)**k
        counts={}
        for t in product(range(len(w)),repeat=k):
            b=sum(sorted(costs[j] for j in t)[:n])
            p=1
            for j in t:p*=w[j]
            counts[b]=counts.get(b,0)+p
        return {b:F(a,D) for b,a in counts.items()}
    literal=masses()
    # kth-prefix feasibility = E BinTail(k,n,p_*). Integrate derivative
    # n C(k,n) t^(n-1)(1-t)^(k-n) against P(p_*>t), split by nth cost.
    # Mean vector below t consists of n-1 independent draws uniform on (0,t).
    via={}
    C=F(0)
    probs=[F(x,sum(w)) for x in w]
    for j,u in enumerate(probs):
        for t in product(range(j+1),repeat=n-1):
            b=costs[j]+sum(costs[z] for z in t)
            p=n*comb(k,n)
            for z in t:
                if z!=j:p*=probs[z]
            p*=integral(C,t.count(j),k-n,C,C+u)
            via[b]=via.get(b,F(0))+p
        C+=u
    assert literal==via
    return len(literal)
def moments(n,d):
    # H = 1 + sum U_i^(1/d).
    a=[F(1)]*(2*d+1)
    for _ in range(n-1):
        a=[sum(comb(j,i)*a[j-i]*F(d,d+i) for i in range(j+1))
           for j in range(2*d+1)]
    return a[d],a[2*d]
def check():
    sums=pairs=0
    for w in ((1,1),(5,7),(1,1,1),(6,3,2),(1,3,2,7),(2,1,1,1)):
        for k in range(1,8):
            for n in range(1,k+1):
                sums+=prefix_test(w,n,k)
                pairs+=1
    print("literal discrete laws:",pairs,"mass atoms:",sums)
    total=0
    for n in range(1,41):
        a,b=moments(n,1)
        for p in (F(1),F(1,2),F(2,3),F(3,19)):
            mean=n*a/p
            var=n*(n+1)*b/p**2-mean-mean**2
            assert mean==sum(F(i)/p for i in range(1,n+1))
            assert var==sum(F(i)*(i-p)/p**2 for i in range(1,n+1))
            total+=1
    print("uniform sum of geometrics mean/variance checks:",total)
    total=0
    for a in range(1,24):
        for b in range(1,24):
            d=F(a,b);r=1/d
            mu=d/(d+1);nu=d/(d+2)
            s=2*r*r/((r+1)*(2*r+1))
            var1=d*d*s*(r+1)**2
            var2=1+d*d*(nu-mu**2)/mu**2
            bias1=d*r*(r+1)/2+d*(d-1)*s*(r+1)**2/2
            bias2=d*(1-mu)/mu+d*(d-1)*(nu-mu**2)/(2*mu**2)
            assert var1==var2==2*(d+1)/(d+2)
            assert bias1==bias2==3*(d+1)/(2*(d+2))
            assert d/(d+1)*nu/mu**2==(d+1)/(d+2)
            total+=1
    print("cumulative-gamma vs bounded-iid coefficient checks:",total)
    # Integer d: E H^d polynomial in n of degree d. Recover its two
    # leading coefficients from finite differences.
    for d in range(1,9):
        a=[moments(n,d)[0] for n in range(1,d+5)]
        mu=F(d,d+1)
        c=3*F(d+1,2*(d+2))
        residual=[u-mu**d*(n**d+c*n**(d-1)) for n,u in enumerate(a,1)]
        for _ in range(d-1):
            residual=[x-y for x,y in zip(residual,residual[1:])]
        assert all(x==0 for x in residual)
    print("pure powers through d=8: leading two coefficients recovered")
    print("PASS")
if __name__=='__main__':check()

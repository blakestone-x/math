"""Exact five-site examples realizing matched→single and matched→U, not global sharpness."""
from itertools import combinations
from fractions import Fraction as F

def ph(t): return ((1-t*t)/(1+t*t),2*t/(1+t*t))
def mul(a,v): return tuple(a*x for x in v)
def sub(a,b): return tuple(x-y for x,y in zip(a,b))
def dot(a,b): return sum(x*y for x,y in zip(a,b))
def dist(a,b):
    d=sub(a,b)
    return dot(d,d)

counts={False:0,True:0}
for k in [10**j for j in range(3,12)]+list(range(1600,2000,29)):
    for j in [2,3,4,9]:
        r=F(1,k)
        _,s=ph(r)
        m=2*s
        c,h=ph(j*r)
        X=(0,0); i=(m*c,-m*h)
        P=(-1,0); Q=(h*h-c*c,2*c*h)
        D2=dist(i,P)
        assert D2==dist(i,Q) and 1<D2<2 and D2<=(1+m)**2
        assert (D2-1)/m>1
        for a in [1,F(5,4),F(3,2),2]:
            v,u=ph(a*r)
            Y=(-m*u,m*v)
            assert dist(X,Y)==dist(X,i)==m*m
            g=(1,F(3,200))
            assert dot(g,Y)>0 and dot(g,i)>0
            assert dist(Y,Q)<1 and dist(Y,P)<=1
            assert (dist(Y,P)==1)==(a==1)
            points=(X,Y,i,P,Q)
            pairs=[dist(x,y) for x,y in combinations(points,2)]
            assert min(pairs)==m*m and pairs.count(m*m)==2
            assert max(pairs)==D2 and pairs.count(D2)==2
            assert max(t for t in pairs if t<D2)==1
            assert pairs.count(1)==2+(a==1)
            assert dist(Y,i)>m*m
            counts[a==1]+=1
print("Exact matched→U / matched→single local sets:",counts[False],counts[True])

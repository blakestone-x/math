"""Exact rational P4 checkpoints for the analytic homothety theorem."""
from fractions import Fraction as F
from itertools import combinations

def sq(U,V):
    return sum((x-y)**2 for x,y in zip(U,V))

n=0
for k in range(956,960):
    c,s=F(24,25),F(7,25)
    slope=F(k,1000)
    q=2*(c-slope)/((c-slope)**2+s*s)
    D=1+slope*q
    X,Z=(F(0),F(0)),(D,F(0))
    T=(D*(c*c-s*s),2*D*s*c)
    U=(D-T[0],T[1])
    Y,Yp=(q*c,q*s),(D-q*c,q*s)
    P=[X,Z,T,U,Y,Yp]
    assert len(set(P))==6 and D>1 and 0<q<1
    D_edges={(i,j) for i,j in combinations(range(6),2) if sq(P[i],P[j])==D*D}
    other=[sq(P[i],P[j]) for i,j in combinations(range(6),2) if (i,j) not in D_edges]
    assert D_edges=={(0,1),(0,2),(1,3)} and max(other)==1
    assert sq(Y,Z)==sq(Y,T)==sq(Yp,X)==sq(Yp,U)==1
    assert sq(Y,X)==sq(Yp,Z)==q*q
    lam=(1-q*q)/(D*D)
    assert tuple(Yp[i]-Y[i] for i in range(2))==tuple(lam*(Z[i]-X[i]) for i in range(2))
    n+=1
print("rational embedded P4 controls with two adjacent selected pivots",n)

"""Nonauthor diagnostic via two products of line equations (Python 3.9+)."""
from itertools import combinations as C
from fractions import Fraction as F

def det(p,q,z):
    return (p[0]-z[0])*(q[1]-z[1])-(p[1]-z[1])*(q[0]-z[0])

def solve(P,L):
    triples=set(C(P,3))
    col={t for t in triples if not det(*t)}
    rich=set()
    for five in C(P,5):
        if any(t in col for t in C(five,3)):
            continue
        a,b,c,d,e=five
        f=lambda x:det(a,b,x)*det(c,d,x)
        g=lambda x:det(a,c,x)*det(b,d,x)
        p,q=f(e),g(e)
        assert p*q
        # f,g have exactly the four base points in common. Their
        # combination through e cannot factor: no three of the five
        # are on any line. No coefficient rank routine is used.
        locus=tuple(x for x in P if f(x)*q==g(x)*p)
        assert set(five)<=set(locus)
        if len(locus)>L:
            rich.add(locus)
    bad=col.union(*(set(C(T,3)) for T in rich))
    return len(rich),6*len(col),6*len(bad),6*len(triples-bad)

cases=[([(x,y) for x in range(4) for y in range(4)],5,(95,264,3216,144)),
       ([(x,x*x) for x in range(-4,5)]+[(x,-2) for x in range(4)],7,(1,60,564,1152)),
       ([(x,y) for x in range(8) for y in range(2)],4,(0,672,672,2688))]
for P,L,E in cases:
    assert solve(P,L)==E
    print("pencil reconstruction",*E)
for j in range(1,1401):
    th=F(4,15)+F(j,6000)
    gap=15*th-4
    eps=min(F(1,42),gap/126)
    goal=min(F(1,2),gap/4)
    coeff=F(19,21)+eps
    # Insert the claimed loss into the full incidence power, without
    # first solving algebraically for the rich-curve count.
    count=3-goal-3*th
    assert th+count>F(10,21)+coeff*count
    assert 2*count+2<3*th+3*count
    assert 3-goal>=F(5,2)
assert F(15*27-400,400)==F(1,80)
print("unisolated substitution checks",j)

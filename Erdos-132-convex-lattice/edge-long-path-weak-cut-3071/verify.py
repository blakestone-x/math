from fractions import Fraction as Q
from math import factorial
from itertools import combinations
def cos_lower(x):return sum((-1)**j*x**(2*j)/factorial(2*j) for j in range(4))
def angles(D,chi,psi,tau):
    return (cos_lower(chi)>(3-D*D)/(2*D) and cos_lower(psi)>1/D and
            (not tau or cos_lower(tau)>(1+1/D)/2))
D=Q('1.076568'); chi,psi,tau=map(Q,('.54518','.37942','.26748'))
assert angles(D,chi,psi,tau) and chi+2*psi+tau>Q(11,7)
assert D*D-1<Q('.159')
D1=Q('1.114'); chi1,psi1=map(Q,('.660','.456'))
assert angles(D1,chi1,psi1,0) and chi1+2*psi1>Q(11,7)
assert D1*D1-1<Q('.241')
D2=Q('1.09'); chi2,psi2,tau2=map(Q,('.589','.409','.288'))
assert angles(D2,chi2,psi2,tau2) and chi2+psi2+2*tau2>Q(11,7)
assert D2*D2-1==Q('.1881')
print("3071: exact projective-gap caps 0.159, 0.241, 0.1881")
def induced_extra(r,j,edges):
    E={(k,k+1) for k in range(r-1)}
    if j is not None:E.add((j,r))
    T={a for edge in edges for a in edge}
    assert len(T)==2*len(edges)
    assert all(edge in E for edge in edges)
    return [edge for edge in E if set(edge)<=T and edge not in edges]
for r in range(5,21):
    assert induced_extra(r,None,[(0,1),(r-2,r-1)])==[]
for r in range(7,21):
    assert set(induced_extra(r,None,[(0,1),(2,3),(5,6)]))=={(1,2)}
for j in (2,3):
    assert len(induced_extra(6,j,[(0,1),(4,5),(j,6)]))==1
for r,j,es in [(6,1,[(0,1),(2,3),(4,5)]),(6,4,[(0,1),(2,3),(4,5)]),(5,2,[(0,1),(3,4),(2,5)])]:
    assert len(induced_extra(r,j,es))==2
for q in (1,2):
    for score in range(3):
        if q==2 and score:continue
        for E in range(12):
            excess=score+q-1-E
            if excess>0:
                assert (q,score,E,excess) in ((2,0,0,1),(1,1,0,1),(1,2,0,2),(1,2,1,1))
print("3071: exact two-jump ledgers and actual long-block matching witnesses")

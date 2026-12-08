from fractions import Fraction as Q
from itertools import combinations,product

# Coordinates (x,y) stand for x+i*sqrt(11)*y.
def mul(v,w):return (v[0]*w[0]-11*v[1]*w[1],v[0]*w[1]+v[1]*w[0])
def sq(v,w):return (v[0]-w[0])**2+11*(v[1]-w[1])**2
t=(Q(-5,6),Q(1,6));u=(Q(-1,10),Q(-3,10));S=[(t[0],-t[1]),(Q(1),Q(0)),t]
A=S+[mul(u,v) for v in S]
assert all(sq(v,(0,0))==1 for v in A)
old={sq(v,w) for v,w in combinations(A,2)}
assert len(old)==7
catalogue={}
for i,j,k in combinations(range(6),3):
    x,y=A[i];s,t=A[j];u,v=A[k]
    r1,s1=2*(s-x),22*(t-y)
    r2,s2=2*(u-x),22*(v-y)
    G=r1*s2-r2*s1
    assert G
    for d,e,f in product(old,repeat=3):
        X=((d-e)*s2-(d-f)*s1)/G
        Y=(r1*(d-f)-r2*(d-e))/G
        W=X,Y
        if sq(W,(0,0))==1 or sq(W,A[i])!=d:continue
        new={sq(W,V) for V in A}-old
        if len(new)<=1:catalogue[W]=next(iter(new),None)
catalogue[Q(0),Q(0)]=None if 1 in old else Q(1)
B=(Q(-7,15),Q(-1,15));C=(Q(4,15),Q(2,15));E=(Q(-1,10),Q(1,30))
assert catalogue=={
    (Q(1),Q(-1,3)):Q(55,9), B:None, C:None,
    (Q(-6,5),Q(2,5)):Q(33,5), E:Q(44,45), (Q(0),Q(0)):Q(1),
}
star=[(frozenset(V),n) for n in {v for v in catalogue.values() if v is not None}|{sq(B,C)}
      for V in combinations(catalogue,3)
      if all(catalogue[W] in (None,n) for W in V) and {sq(W,Z) for W,Z in combinations(V,2)}<=old|{n}]
assert star==[(frozenset((B,C,E)),Q(44,45))]
print('six exact geometric candidates; unique compatible triple; no four')

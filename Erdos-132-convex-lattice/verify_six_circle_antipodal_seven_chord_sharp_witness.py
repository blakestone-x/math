from fractions import Fraction as Q
from itertools import combinations
# Coordinates (x,y) denote geometric coordinates (x,y*sqrt(11)).
def sq(p,q):return (p[0]-q[0])**2+11*(p[1]-q[1])**2
def dot(p,q):return p[0]*q[0]+11*p[1]*q[1]
def orbit(p):return [p,(-p[0],-p[1])]
v=[(1,0),(Q(-5,6),Q(1,6)),(Q(7,15),Q(4,15))]
A=[u for p in v for u in orbit(p)]
w=(Q(-4,15),Q(2,15))
W=orbit(w)
O={sq(p,q) for p,q in combinations(A,2)}
assert O=={Q(1,3),Q(16,15),Q(9,5),Q(11,5),Q(44,15),Q(11,3),Q(4)}
assert all(sq(vv,(0,0))==1 for vv in v)
assert sq(w,(0,0))==Q(4,15) and sq(*W)==Q(16,15)
assert {sq(p,q) for p,q in combinations(A+W,2)}==O|{Q(11,15)}
assert [{sq(w,z) for z in orbit(p)} for p in v]==[
    {Q(11,15),Q(9,5)}, {Q(1,3),Q(11,5)}, {Q(11,15),Q(9,5)}]
a,b,c=(2*dot(v[i],v[j]) for i,j in [(0,1),(0,2),(1,2)])
assert (a,b,c)==(Q(-5,3),Q(14,15),Q(1,5))
q=(c-a)/(b-2);D=1+q*q-a*q
assert q==Q(-7,4) and D==Q(55,48)
J=(2-b)*D;H=(a-c)*D;P=4*dot(w,v[1])*D;B=2*(1+sq(w,(0,0)))*D
assert P*P*J==2*(B-2*D)*H*H
assert D*P*P*J!=2*(B-2*D)*H*H
# Above 5 the valuation of t is zero, whereas that of u is nonzero.
# A rational trace t+1/t with nonzero v(t) has valuation -abs(v(t)).
assert a.denominator%5 and b.denominator%5==0 and a.denominator!=1
print('two compatible genuinely rank-two outsiders, both of exact Case II')

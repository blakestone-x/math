from fractions import Fraction as Q
from itertools import combinations
# (x,y) denotes x+i*sqrt(11)*y.
def mul(v,w):return (v[0]*w[0]-11*v[1]*w[1],v[0]*w[1]+v[1]*w[0])
def sq(v,w):return (v[0]-w[0])**2+11*(v[1]-w[1])**2
t=(Q(-5,6),Q(1,6));u=(Q(-1,10),Q(-3,10));ti=(t[0],-t[1])
R=[ti,(1,0),t];A=R+[mul(u,x) for x in R]
W=[(Q(-7,15),Q(-1,15)),(Q(4,15),Q(2,15)),(Q(-1,10),Q(1,30))]
assert len(set(A+W))==9 and all(sq(x,(0,0))==1 for x in A)
assert [sq(x,(0,0)) for x in W]==[Q(4,15),Q(4,15),Q(1,45)]
d=Q(11,45)
old={sq(v,w)/d for v,w in combinations(A,2)}
all_colors={sq(v,w)/d for v,w in combinations(A+W,2)}
assert old=={1,3,5,9,12,15,16}
assert all_colors==old|{4}
assert [sq(v,w)/d for v,w in combinations(W,2)]==[4,1,1]
assert [[sq(v,w)/d for v in A] for w in W]==[
    [1,9,3,5,3,9], [9,3,5,3,9,1], [4,5,3,3,5,4]]
a,b,c=2*t[0],2*u[0],2*mul(t,u)[0]
assert (a,b,c)==(Q(-5,3),Q(-1,5),Q(19,15))
assert (c-a)/(b-2)==Q(-4,3)
# At any prime above 5, the valuation of t is zero whereas that of u
# is nonzero: v(z+z^-1)=-abs(v(z)) when v(z) is nonzero.
assert a.denominator%5 and b.denominator%5==0
# A relation modulo roots of unity thus has u-exponent zero.  The rational
# nonintegral trace of t excludes torsion, so its exponent is also zero.
assert a.denominator>1
print('three off-circle points with one globally shared new squared color; actual angular rank two')

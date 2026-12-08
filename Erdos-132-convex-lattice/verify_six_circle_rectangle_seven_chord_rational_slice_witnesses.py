from fractions import Fraction as Q
from itertools import combinations

def check(a,q,points,new):
    H=4-a*a;D=1+q*q-a*q;b=2-H/D
    # (x,y) denotes x+i*sqrt(H)*y; point list below uses the X,Y chart.
    def mul(v,w):return v[0]*w[0]-H*v[1]*w[1],v[0]*w[1]+v[1]*w[0]
    def sq(v,w):return (v[0]-w[0])**2+H*(v[1]-w[1])**2
    t=(a/2,Q(1,2));u=(b/2,(2*q-a)/(2*D))
    anchors=[(t[0],-t[1]),(1,0),t]
    anchors += [mul(u,v) for v in anchors]
    W=[(X/2,Y/H) for X,Y in points]
    assert len(set(anchors+W))==6+len(W)
    assert all(sq(v,(0,0))==1 for v in anchors)
    assert all(sq(v,(0,0))!=1 for v in W)
    old={sq(v,w) for v,w in combinations(anchors,2)}
    assert len(old)==7
    assert {sq(v,w) for v,w in combinations(anchors+W,2)}==old|{new}
    print(a,q,'attains',len(W),'with new squared color',new)

check(Q(-5,3),Q(-2),[(Q(0),Q(0))],Q(1))
check(Q(1),Q(-2),[(Q(25,7),Q(-15,14)),(Q(5,7),Q(-3,14))],Q(4,7))
check(Q(1),Q(-1,2),[(Q(16,7),Q(-12,7)),(Q(-4,7),Q(3,7))],Q(13,7))
check(Q(1),Q(1,3),[(Q(1,7),Q(-9,14)),(Q(0),Q(0))],Q(1,7))
check(Q(-5,3),Q(-4,3),[(Q(-14,15),Q(-11,45)),(Q(8,15),Q(22,45)),(Q(-1,5),Q(11,90))],Q(44,45))

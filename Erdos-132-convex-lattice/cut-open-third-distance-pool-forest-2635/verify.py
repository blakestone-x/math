from fractions import Fraction as F
from itertools import combinations


def plus(A,B): return tuple(a+b for a,b in zip(A,B))
def minus(A,B): return tuple(a-b for a,b in zip(A,B))
def rot(A,t):
    x,y=A
    c,s=(1-t*t)/(1+t*t),2*t/(1+t*t)
    return x*c-y*s,x*s+y*c


def d2(A,B): return sum(x*x for x in minus(A,B))


def orientation(A,B,C):
    x,y=minus(B,A)
    a,b=minus(C,A)
    return x*b-y*a


def crosses(A,B,C,D):
    return orientation(A,B,C)*orientation(A,B,D)<0 and orientation(C,D,A)*orientation(C,D,B)<0


def main():
    W,N,R=(F(0),F(0)),(F(4,5),F(0)),(F(19,25),F(67,100))
    G,L,X=(F(27,100),-F(19,100)),(F(27,100),F(81,100)),(F(4,25),-F(13,100))
    S=plus(N,rot(R,F(51,50)))
    P=plus(X,rot(minus(R,G),-F(3,100)))
    Q=plus(X,rot(minus(P,X),F(7,1000)))
    pts=dict(W=W,N=N,R=R,G=G,L=L,X=X,S=S,P=P,Q=Q)
    lens={(a,b):d2(pts[a],pts[b]) for a,b in combinations(pts,2)}
    rev={frozenset(k):v for k,v in lens.items()}
    diameter,third=F(10265,10000),F(9797,10000)
    assert sorted(set(lens.values()),reverse=True)[:3]==[diameter,F(1),third]
    assert {K for K,v in rev.items() if v==diameter}==set(map(frozenset,("WR","NS")))
    assert {K for K,v in rev.items() if v==1}==set(map(frozenset,("GL","XR")))
    assert {K for K,v in rev.items() if v==third}==set(map(frozenset,("XP","XQ","RG")))
    assert all(orientation(a,b,c)>0 for a,b,c in combinations([pts[k] for k in "WXGNRLS"],3))
    assert crosses(X,P,G,L) and crosses(X,Q,G,L)
    assert orientation(G,L,X)>0 and orientation(G,L,P)<0 and orientation(G,L,Q)<0
    assert rev[frozenset("WL")]==F(729,1000)<third
    Z=[X,P,Q]
    assert sorted(d2(a,b) for a,b in combinations(Z,2))==[d2(P,Q),third,third]
    m2=min(rev.values())
    assert m2==d2(P,Q) and F(13,1000)**2<m2<F(14,1000)**2
    assert F(14,1000)**2+F(7,4)*F(14,1000)<diameter-1
    assert (1-third)/F(13,1000)+F(14,1000)<F(17,10)
    assert F(17,10)**2<3<F(7,4)**2
    print("36 exact squared pairs; two diameters, two unit pairs, three third-distance pairs.")
    print("Both pooled d-edges properly cross GL; graph XP,XQ attains 3 vertices minus 1 component.")
    print("WL strictly below d; own arm RG equals d; strict low ratio and m<w in fixture.")


if __name__=="__main__":
    main()

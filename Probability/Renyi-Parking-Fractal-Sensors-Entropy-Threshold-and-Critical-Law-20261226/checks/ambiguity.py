"""Exact ambiguous jammed layouts below the row transition.

The two hypotheses have the same walls, anchors, camera reports and label
order. Their true errors differ at the leading bit of one car.
"""
from fractions import Fraction as F

def chain(center, r, B):
    # A copy of the signed Cantor support on [center-r, center+r].
    # Store an address pair realizing each displacement, in length units.
    if 2*r < 1:
        return [(center-r, 0, r), (center+r, r, 0)]
    amp = r*(B-1)/B
    ans=[]
    for digit in (-1,0,1):
        for z,p,q in chain(center+digit*amp,r/B,B):
            ans.append((z,p+max(digit,0)*amp,q+max(-digit,0)*amp))
    return ans

def verify(B,margin):
    s=margin*(B-1)/(B-3)
    h=s/(B-1)
    assert s-2*h==margin<1
    v=[(0,0,0)]+[z for z in chain(0,h,B) if z[0]>0]
    assert v[-1][0]==h
    assert all(p-q==z and 0<=p<=h and 0<=q<=h for z,p,q in v)
    v=v+[(s-h,s,h)]+list(reversed(v))
    X=[F(1,2)]
    for (a,_,_),(b,_,_) in zip(v,v[1:]):
        assert abs(b-a)<1
        X.append(X[-1]+1+(1-(b-a))/2)
    Xp=[x+z for x,(z,p,q) in zip(X,v)]
    L=X[-1]+1+F(1,2)
    def jammed(xs):
        return 0<xs[0]<1 and 0<L-xs[-1]-1<1 and all(
            1<b-a<2 for a,b in zip(xs,xs[1:]))
    assert jammed(X) and jammed(Xp)
    assert X[0]==Xp[0] and X[-1]==Xp[-1]
    assert any(p>=s>q for z,p,q in v)
    assert all(x+p==y+q for x,y,(z,p,q) in zip(X,Xp,v))
    return len(v)
for B in (F(301,100),F(31,10),F(7,2),F(4),F(6),F(7),F(4096)):
    for margin in (F(1,4),F(9,10),1-F(1,10**10)):
        print("base",B,"separation",margin,"cars",verify(B,margin))

"""Finite second-variation algebra guards, exact rational arithmetic only."""
from fractions import Fraction as F
from itertools import product

def curved_identity():
    count=0
    for S,C in [(F(1,3),F(-1,2)),(F(2,3),F(0)),(F(11,12),F(4,5))]:
        assert S>C
        for c,mu in product(map(F,range(-3,4)),repeat=2):
            A=(mu-c)/(S-C)
            B=c-A*C
            assert A*S+B==mu
            assert -(A*c*S+B*mu)==S/(S-C)*(mu-c)**2-mu**2
            count+=1
    assert count==147
    print("curved even bulk identity: 147 exact controls")

def add(a,b):
    z=dict(a)
    for i,v in b.items(): z[i]=z.get(i,F(0))+v
    return z

def mul(a,b):
    z={}
    for i,s in a.items():
        for j,t in b.items(): z[i+j]=z.get(i+j,F(0))+s*t
    return z

def derivative(p):return {i-1:i*c for i,c in p.items() if i}
def integrate(p):return sum((2*v/F(i+1) for i,v in p.items() if i%2==0),F(0))
def square(p):return mul(p,p)

def flat_and_remainder():
    # ℓ=2, x in [-1,1]. A nonzero h with zero endpoints and mean.
    h=mul({2:F(1),0:F(-1)},{2:F(1),0:F(-1,5)})
    assert integrate(h)==sum(h.values())==sum((-1)**i*v for i,v in h.items())==0
    length=F(2)
    for a,b,mu in product(map(F,range(-2,3)),repeat=3):
        c,d=(a+b)/2,(b-a)/2
        g=6*(mu-c)/(length*length)
        u={0:c+g,1:d,2:-g}
        assert sum(u.values())==b and sum((-1)**i*v for i,v in u.items())==a
        assert integrate(u)==length*mu
        K=integrate(square(derivative(u)))
        assert K==(4*d*d+12*(mu-c)**2)/length
        assert integrate(mul(derivative(u),derivative(h)))==0
        assert integrate(square(derivative(add(u,h))))>K
    print("flat profiles and positive zero-data remainder: 125 exact controls")

def fragment():
    # At c=mu and d=0 each quarter arc contributes -π/(2r).
    r=F(1,5)
    finite_Q_over_pi=-2*F(1,2*r)
    direct_radius_second=-2/r
    assert finite_Q_over_pi==direct_radius_second/2==-5
    print("two actual opposite quarter fragments: finite and direct Q/pi = -5")

curved_identity()
flat_and_remainder()
fragment()

"""Rational upper/lower endpoints and supplemental finite ledgers."""
from fractions import Fraction as R
def q(x):
    return R(str(x))

def arithmetic():
    p=q(.0001)
    # h = sqrt(p) <= 1/100, X and Y lie between 1/sqrt(2) and sqrt(2)
    r=q(1.415)
    assert r*r>2 and 8*q(1.061)**2>9
    assert q(.9999)**2<1-2*p/4
    assert 8*q(.9999)>q(7.99) and q(1.5)/q(7.99)<q(.2)
    assert q(1.061)**2<2
    assert q(1.061)+r<3
    assert r/2+3*p<q(.71)
    assert q(1.5)+2*r*q(1.061)+2*r*(3+2*q(.71))<20
    assert q(1.5)+2*r*q(1.061)+4*(q(1.5)+2)<20
    assert 1-q(1.5)*p-2*r*q(1.061)*p>q(.99)
    assert q(1.5)-20*p==q(1.498) and 3+20*p==q(3.002)
    assert q(.999)**2<1-q(3.002)*p
    assert q(4.002)/(q(.999)*q(1.999))<q(2.01)
    assert 2*q(2.01)*p<1 and q(2.01)*(1+p)<q(2.998)
    # arcsin(z) < t when z < t-t^3/6
    assert r/2<1-p/6 and q(1.061)<q(1.1)-q(1.1)**3*p/6
    assert 1-q(3.2)**2*p/2>q(.99)
    assert q(.5)-q(.01)*q(1.5)/4-q(.2)**2*p>q(.48)
    assert q(.5)+q(1.5)*(2/q(7.99)-R(1,4))<q(.52)
    assert R(1,8)-q(.2)**2*p>0 and q(1.498)/2+q(.48)>1
    assert q(1.498)/2>q(.52)
    assert 40/q(.998)<41 and 60-41-60*41*p>18
    assert q(.999)**2<1-q(3.502)*p
    assert q(3.002)/q(1.998)<2
    assert (q(3.002)+q(.375))/q(1.998)<q(1.8)
    assert 2*2*q(1.8)**2<13
    h=q(.01)
    assert r/2+q(.2)*h<q(.71) and r+2*q(.71)<3
    assert (1+3*h)**2<2 and 11*q(2.2)*h<6
    assert 1-q(.11)**2/2>q(.99)
    assert q(.99)/(2*r)-q(.4)*h>q(.01)
    assert q(.4)*h*2*r/q(.99)<q(.02)-q(.02)**3/6
    print("uniform error and projection bounds: pass")

def ledger():
    charges=0
    for a in range(6,102,2):
        f=a//2
        edge=lambda i:frozenset(((i+f)%a,(i+2)%a))
        assert len({edge(i) for i in range(a)})==a
        for i in range(a):
            assert edge(i-2+f)==frozenset(((i+f)%a,(i-2)%a))
            assert edge(i).isdisjoint({i,(i+1)%a})
            for l in ((i+1)%a,(i-1)%a):
                k=(l+f)%a
                assert l==(k+f)%a
                flank={l,(l+1)%a}-{i,(i+1)%a}
                assert flank=={(i+2)%a} or flank=={(i-1)%a}
                charges+=1
    print("ordered neighboring-slot checks:",charges)
    cases=0
    for v in range(3,301):
        for w in range(3,2*v-1):
            assert (3*v-3-w)+2*min(v,w)<=4*v-3
            cases+=1
    print("outer-face ledger checks:",cases)

if __name__=="__main__":
    assert __debug__
    arithmetic()
    ledger()

"""Rational margin and cyclic-label diagnostics; the proof is analytic."""
from fractions import Fraction as F
from itertools import combinations

def check():
    p=F(1,100)
    X,Y=F(6,7),F(7,6)
    D=F('1.005')
    assert D**2>1+p and D*(D-1)<1
    C,c=F('1.012'),F('.995')
    assert c<1/D and (X+Y)/2<C
    S=F('.994')
    assert S**2<1-p*C**2
    b=F('.988')
    assert b<1-F('.005')*(1+Y**2)
    Z=F('.998')
    assert Z**2<1-p*Y**2/4
    assert (2-X**2)/(8*Z)<F('.16')
    assert c*Z-Y/2>F('.409') and C-X*S/2<F('.587')
    assert 1-p*F('.587')**2>Z**2
    tiltb=b-2*Y*C*(1-Z)
    assert tiltb>F('.98')
    assert tiltb+2*X*S*F('.409')>F('1.67')
    assert 1+2*Y*F('.587')<F('2.37')
    eta=F('.992')
    assert 1-p*Y**2/2>eta
    assert (X**2-p/4)*(1+eta)/(2*D)>F('.85')**2
    assert b-2*Y*C*(1-eta)+2*X*S*F('.85')>F('2.4')
    d=F('.98')
    assert d**2<1-F('2.37')*p and D**2<2*d**2
    assert 1-D**2/(4*d**2)>F('.85')**2
    assert F('3.37')/(1+d)<F('1.71')
    assert 2*F('1.71')*(1-F('.85'))<1
    assert X**2/4-p*F('.16')**2>F('.18')
    assert Y**2/4+2*F('.16')<F('.67')
    assert F('1.67')/2+F('.18')>1 and F('.67')<F('1.67')/2
    print("uniform rational thresholds: pass")

def ledger():
    count=charges=0
    for a in range(6,17,2):
        f=a//2
        for j in range(1,f+1):
            for J in combinations(range(a),j):
                if any((i+f)%a in J for i in J):
                    continue
                debits=set()
                F0=0
                for u,v in combinations(J,2):
                    if (u-v)%a not in (f-1,f+1):
                        continue
                    F0+=1
                    for i,k in ((u,v),(v,u)):
                        l=(k+f)%a
                        flank={l,(l+1)%a}-{i,(i+1)%a}
                        assert len(flank)==1
                        q=flank.pop()
                        assert q in ((i-1)%a,(i+2)%a)
                        assert (i,q) not in debits
                        debits.add((i,q))
                assert len(debits)==2*F0<=2*j
                for t in range(j):
                    assert F0+(2*j-len(debits))+2*t<a+j+t
                count+=1
                charges+=len(debits)
    print("opposite-free cyclic selections:",count)
    print("distinct incident flank charges:",charges)

if __name__=="__main__":
    assert __debug__
    check()
    ledger()

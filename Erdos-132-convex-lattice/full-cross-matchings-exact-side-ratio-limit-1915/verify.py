"""Supplemental endpoint checks; not a geometric case enumeration."""
from fractions import Fraction as R
from itertools import product

def r(t):
    return R(str(t))

def check():
    p=r(.0001)
    h=r(.01)
    l,w=r(1.414),r(1.415)
    assert l*l<2<w*w
    assert 1/(2*w)>r(.35)
    assert (1+13*p)*(w+40*p)/(2*l)<r(.51)
    assert l/((w+40*p)*(1+13*p))>r(.99)
    assert l*r(.99)-20*p>r(1.39)
    assert w/(r(1.39)-20*p)<r(1.02)
    assert (r(1.39)-20*p)*r(.99)>r(1.35)
    assert 1/r(.99)<r(1.02) and 1/r(1.02)>r(.98)
    assert 1/r(1.35)<r(.75)
    assert 1/l+r(3.81)*h<r(.75)
    assert r(.999)**2-r(.75)**2*p/4>r(.998)**2
    assert r(.75)**2/4/(r(.999)+r(.998))<r(.15)
    assert r(2.01)+r(.15)<r(2.2)
    assert 1/l+r(2.2)*h<r(.73)
    assert 2*(r(.73)+r(.51))<3
    assert 1-r(.121)**2/2>r(.99)
    assert r(.99)/w-r(.4)*h>r(.51)
    assert r(.35)-r(4.4)*h==r(.306)
    assert r(.044)/r(.306)<r(.15)-r(.15)**3/6
    assert r(.242)+r(.30)<1
    print("closed endpoint margins: pass")

def placement():
    n=0
    for f in range(3,10):
        # short labels on one of each pair of opposite indices or absent
        for word in product((0,1,2),repeat=f):
            G={k+(v-1)*f for k,v in enumerate(word) if v}
            H=G|{(k+f)%(2*f) for k in G}
            assert len(H)==2*len(G)
            if all((k+1)%(2*f) not in H for k in H):
                assert 2*len(G)<=f
                n+=1
    print("short independent placements:",n)

def ledger():
    n1=n2=0
    for f in range(3,36):
        a=2*f
        for j in range(1,f+1):
            for t in range(j):
                for u in range(t+1):
                    q=t-u # most permissive value
                    if q<=u: continue
                    for g in range(j+1):
                        case1=(a-j-g)+j+q>a+u
                        case2=2*g<=f
                        n1+=case1
                        n2+=case2
                        if case1 or case2:
                            assert g+u<=f and 2*g+2*t+2*u<a+j+t
    print("coarse ledgers (not disjoint):",n1,n2)

if __name__=="__main__":
    assert __debug__
    check()
    placement()
    ledger()

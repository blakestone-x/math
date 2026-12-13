"""Supplementary rational checks for the weak-gap connected-tree argument.

No root existence, path classification or all-k assertion relies on sampling.
"""
from fractions import Fraction as F
from itertools import combinations, product

def cos_lower(x):
    return 1-x*x/2+x**4/24-x**6/720

def guards():
    assert cos_lower(F(".584")) > F(5, 6)
    assert cos_lower(F(".409")) > F(11, 12)
    assert 4*F(".584")+2*F(".409") > F(22, 7)
    assert F(".231")**2+F(".231")*F("1.73") > F(".44")
    assert F("1.73")**2 < 3
    assert F(".94")**2 < 1-F(".44")/4
    assert F("2.2")/(2*F("1.94")) < F(".57")
    assert F(".88")**2 > F(".44")
    assert 1-(F(22, 7)/12)**2/2 > F(".96")
    assert 1/(4*F(".96")**3*F("1.96")) < F(".15")
    assert F("1.2")*F(".15")*F("2.2") < F(".24")*F("1.73")
    assert 2*F(".8")-F(".231") > F("1.36")
    assert 4*(1-F(".44")) > 1
    print("scalar guards: OK")

def cis(t):
    return (1-t*t)/(1+t*t), 2*t/(1+t*t)

def mul(z,w):
    return z[0]*w[0]-z[1]*w[1], z[1]*w[0]+z[0]*w[1]

def plus(z,w):
    return z[0]+w[0],z[1]+w[1]

def scale(s,z):
    return s*z[0],s*z[1]

def norm2(z):
    return z[0]**2+z[1]**2

def rotations():
    identities=ties=charges=0
    for j in range(1,13):
        u=cis(F(j,132))
        us=[(1,0)]
        for _ in range(42):
            us.append(mul(us[-1],u))
        C=[v[0] for v in us]
        S=[v[1] for v in us]
        for k in range(3,21):
            A=S[k]
            B=S[k-1]
            # Cleared leg and hinge residual, before imposing a root.
            assert A*A+B*B+2*A*B*C[3]-4*A*A*B*B == (
                S[1]**2+4*A*B*C[k+1]*C[k-2])
            assert B*B-A*S[k-2] == S[1]**2
            b=(C[k]/A+C[k-1]/B)/2
            c=(C[k-1]/B-C[k]/A)/4
            assert 2*c*S[2*k-1] == b*S[1]
            r,R=1/(2*A),1/(2*B)
            assert R*R-r*r == 2*b*c
            assert 1+b*b == r*r+R*R+2*r*R*C[1]
            identities+=1
        for q in (F(11,20), F(3,5), F(7,10)):
            L=(q-1,0)
            for sign in (-1,1):
                T=scale(q,(C[2],sign*S[2]))
                assert norm2(plus(T,scale(-1,L))) == 1-4*q*(1-q)*S[1]**2
                ties+=1
        for k in range(1,11):
            # Parametrize both the end rectangle and the unit intersections.
            h,bhalf=cis(F(k,60))
            H=2*h-1
            b=2*bhalf
            for i in range(1,5):
                c=i*b/10
                E=(F(1,2), bhalf-c)
                U=(F(1,2),-bhalf-c)
                negJ=(H/2,c)
                assert norm2(plus(E,negJ)) == norm2(plus(U,negJ)) == 1
                A=plus(mul(E,(C[2], S[2])),negJ)
                B=plus(mul(U,(C[2],-S[2])),negJ)
                assert norm2(A)-norm2(B) == 2*c*((1+H)*S[2]+b*(C[2]-1)) > 0
                charges+=1
    print("rational angle tests:",identities,"row identities,",ties,
          "radial tests,",charges,"signed junction tests")

def cross(e,f):
    a,b=sorted(e)
    c,d=f
    return (a<c<b)!=(a<d<b)

def cuts():
    chains=0
    for f,g in product(range(1,5),repeat=2):
        P,Q,U,V=0,f+1,f+2,f+g+3
        X=range(P+1,Q)
        Y=range(U+1,V)
        cells=list(product(X,Y))
        allowed={(X[0],U),(X[-1],V),(Y[0],P),(Y[-1],Q)}
        for n in range(max(f,g),f+g):
            for chosen in combinations(cells,n):
                if len({a for a,b in chosen})<f or len({b for a,b in chosen})<g:
                    continue
                if any(len(set(e+t))==4 and not cross(e,t)
                       for e,t in combinations(chosen,2)):
                    continue
                for e in list(product(X,(U,V)))+list(product(Y,(P,Q))):
                    if all(len(set(e+t))<4 or cross(e,t) for t in chosen):
                        assert e in allowed
                chains+=1
    print("small fully participating cut chains:",chains)

if __name__=="__main__":
    guards()
    rotations()
    cuts()

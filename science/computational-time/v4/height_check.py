"""Checks for height.md. Python 3.10+, standard library only."""
from fractions import Fraction as F
from math import comb, factorial as fac, exp, expm1, prod, lgamma, sqrt
from itertools import product, permutations
from collections import defaultdict, Counter

def lorentz(D, n):
    # Use half-integer gamma ratios. The powers of sqrt(pi) cancel.
    def gamma(t):
        if t % 2 == 0:
            return F(fac(t//2-1)), 0
        m=t//2
        return F(fac(2*m), 4**m*fac(m)), 1
    x,j=gamma((n-1)*D+2)
    y,k=gamma((n+1)*D)
    assert j==k
    return fac(D-1)*x/(n*y)

def lower4(p,g3,g4):
    return 6*p-24*g3-3*p*p+8*g4

def upper3(g2,g3,g4):
    return 24*g2*g3-36*g3*g4

def g_product(w,n):
    return prod(1/F(n) if d==1 else lorentz(d,n) for d in w)

def orthant(D,n):
    return F(1,n**D)

def h2_orthant(D):
    return lower4(2*orthant(D,2),orthant(D,3),orthant(D,4))+24*F(5,24)**D-6*F(1,6)**D

def triangle_gammas(K,n):
    ans=0
    for a,b in K:
        x,d=1+a/2,1+(a+b)/2
        ans+=lgamma(x+(n-1)*d)+lgamma(x+d)-lgamma(x+n*d)-lgamma(x)
    return exp(ans)

def W(K,t):
    def summand(a,b):
        x,d=1+a/2,1+(a+b)/2
        return exp(-x*t/d)/(-expm1(-t/d))
    return sum(summand(a,b) for a,b in K)

def ranks():
    # Nonnegative arrays include the actual homogeneous parameters and
    # formal multiplicities with no claimed realizing cone.
    count=0
    for r in range(2,6):
        edges=[(i,j) for i in range(r) for j in range(i+1,r)]
        for coeff in product(range(3 if r<5 else 2),repeat=len(edges)):
            K=[[0,0] for _ in range(r)]
            for (i,j),k in zip(edges,coeff):
                K[i][1]+=k;K[j][0]+=k
            M=sum(coeff); D=M+r
            canonical=[(0,M),(M,0)]+[(0,0)]*(r-2)
            L=[(0,D-2),(D-2,0)]
            O=[(0,0)]*D
            for t in (.01,.15,1.,3.,7.):
                vals=[W(A,t) for A in (O,K,canonical,L)]
                assert all(a<=b+2e-10 for a,b in zip(vals,vals[1:]))
                if t==1 and sum(x>0 for x in coeff)>1:
                    assert vals[1]<vals[2]-1.e-8
            for n in (2,3,5):
                reference=float(lorentz(D,n))
                assert abs(triangle_gammas(L,n)/reference-1)<1.e-11
                vals=[triangle_gammas(B,n)/triangle_gammas(B,n-1) for B in (L,canonical,K,O)]
                assert all(a<=b*(1+1e-11) for a,b in zip(vals,vals[1:]))
            count+=1
    print('Kernel and adjacent moment comparisons on',count,'formal multiplicity arrays.')

def zmoment(D,k):
    # Z=1 -(A+B)(C+F)/2 -(A-B)(C-F)xi/2 + ABCF.
    terms={(0,0,0,0,0):F(1),(1,1,1,1,0):F(1)}
    for i,j,h in product(range(2),repeat=3):
        terms[(i,1-i,j,1-j,h)]=-F((-1)**((i+j)*h),2)
    poly={(0,)*5:F(1)}
    for _ in range(k):
        out=defaultdict(F)
        for p,f in poly.items():
            for q,g in terms.items():
                out[tuple(a+b for a,b in zip(p,q))]+=f*g
        poly=out
    def J(m,i,j):
        return F(fac(D-2)*fac(m+j),(2*m+i+j+D)*fac(m+j+D-1))
    return sum(c*J(D,i,j)*J(0,l,m)/J(D,0,0)/J(0,0,0)*
               prod(F(2*t-1,D+2*t-3) for t in range(1,h//2+1))
               for (i,j,l,m,h),c in poly.items() if h%2==0)

def small():
    for D in range(3,31):
        p=2*lorentz(D,2)
        pmin=lorentz(D-1,2)
        assert pmin>=p*F(35,32)
        if D>=4:assert pmin>=p*F(8,7)
        ratio=lorentz(D,3)/lorentz(D,2)
        assert pmin*(1-F(2,3)**D)>p*(1-ratio)
        if D<=5:
            assert pmin*(1-F(2,3)**D)/p>[.769,.916,1.018][D-3]
            assert 1-ratio<[.709,.810,.876][D-3]
        if D>=7:
            assert F(8,7)*(1-2*F(2,3)**D-F(1,2**D))>1
    moments=[(F(79,220),F(18383,112112)),(F(953,6720),)*2,
             (F(5435,42636),F(499095,8754592)),(F(22193,448448),)*2]
    for D,(s,t) in enumerate(moments,3):
        assert (s,t)==(zmoment(D,D//2),zmoment(D,(D+1)//2))
        g2,g3,g4=[lorentz(D,n) for n in (2,3,4)]
        base=lower4(2*g2,g3,g4)
        threshold=F([721,398,198,91][D-3],1000)
        assert threshold>base and (threshold-base)**2>24**2*g3**2*s*t
        if D<=4:
            comp=h2_orthant(D)
            assert comp>F([737,478][D-3],1000)
            if D==4:
                h=[g_product([3,1],n) for n in (2,3,4)]
                comp=min(comp,lower4(2*h[0],*h[1:]))
                assert comp>F(407,1000)
            else:assert upper3(*(orthant(3,n) for n in (2,3,4)))>upper3(g2,g3,g4)
        else:
            comp=6*lorentz(D-1,2)*(1-2*F(2,3)**D-F(1,2**D))
            assert comp>F([211,103][D-5],1000)
        assert comp>threshold
        print('D',D,'H4 >= 2 probability bounds, Lorentz at most %.8f, others at least %.8f'%(base+24*g3*sqrt(s*t),comp))
    assert F(8,7)**2*(1-F(3,2**5))>1

def actual_orthant():
    # Fix the first coordinate order by relabelling. Enumerate the others.
    perms=list(permutations(range(4)))
    for D in range(2,5):
        counts=Counter()
        for table in product(perms,repeat=D-1):
            heights=[]
            for i in range(4):
                heights.append(1+max((heights[j] for j in range(i) if all(row[j]<row[i] for row in table)),default=0))
            counts[max(heights)]+=1
        assert F(sum(v for k,v in counts.items() if k>=2),24**(D-1))==h2_orthant(D)
        assert F(sum(v for k,v in counts.items() if k>=3),24**(D-1))==upper3(*(orthant(D,n) for n in (2,3,4)))
        assert counts[4]==1
        print('Orthant D',D,'four-site exact enumerations',sum(counts.values()),'passed')

if __name__=='__main__':
    ranks()
    small()
    actual_orthant()

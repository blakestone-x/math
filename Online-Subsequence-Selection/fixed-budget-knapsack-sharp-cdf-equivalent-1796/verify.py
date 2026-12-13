"""Finite arithmetic diagnostics for the sharp gap comparison. No packages."""
from bisect import bisect_right
from fractions import Fraction as F
from itertools import product

def psd(a,b,c):
    # Ax²+2Bxy+Cy²
    assert a >= 0 and c >= 0 and a*c >= b*b

exponents=[F(1,4),F(1,2),F(1),F(2),F(3),F(8)]
ns=0
for d in exponents:
    c=1/(d+1)
    for j in (3,6,10):
        eta=c/2**j
        for low in (F(1,8),F(2,3),F(1)):
            D=4/(c*low)
            for sigma2 in (low,F(3,2),F(5)):
                for sign in (+1,-1):
                    u=1/(2*(c-sign*eta))
                    theta=(1+sign*eta)*u
                    kappa=sign*D/eta
                    # The worst allowed gain at either comparison endpoint.
                    psd(sign*(theta-u),sign*u,sign*(kappa*sigma2/2-u))
                    ns+=1
print("signed residual 2x2 PSD checks:",ns)

# Test the spectral cross-term absorption on a small-potential model.
ne=0
for j,k in product(range(5,21),range(1,5)):
    eta=F(1,2**j)
    M=eta**2
    alpha=k/eta
    assert 2*alpha*M<=F(1,4)
    # Put X=sqrt(mu)||B|| and Y=sigma||B'||.  Worst mixed sign.
    psd(4*alpha**2*M,-alpha*eta,F(1,2)-2*alpha*M)
    ne+=1
print("spectral cross-term PSD checks:",ne)

# Test (17) directly for broken lines and exact nonsymmetric mean-zero atoms.
# Coordinate t is already scaled by h'=c h.  Each profile is
# D(t) = psi(h't)/h; write P(t)=D(t)/c=psi(h't)/h'.
atoms=[(F(-2),F(1,6)),(F(1),F(1,3)),(F(-1,2),F(3,8)),(F(3,2),F(1,8))]
assert sum(p for u,p in atoms)==1 and sum(u*p for u,p in atoms)==0
def inverse_test(c,eta,os):
    x=list(map(F,[-2,-1,0,1,2]))
    slopes=[1+eta*o for o in os]
    v=[-slopes[0]-slopes[1],-slopes[1],F(0),slopes[2],slopes[2]+slopes[3]]
    def interp(a,b,z):
        j=min(3,max(0,bisect_right(a,z)-1))
        return b[j]+(b[j+1]-b[j])*(z-a[j])/(a[j+1]-a[j])
    def D(t): return interp(x,v,t)
    def inv(y): return interp(v,x,y)
    # Normal equations for the affine fit to P on [-1,1].
    alpha=(slopes[2]-slopes[1])/(4*c)
    lam=(slopes[2]+slopes[1])/(2*c)
    def E(t): return D(t)/c-alpha-lam*t
    assert (E(-1)+2*E(0)+E(1))==0 and E(-1)==E(1)
    assert all(abs(c/r-c)<=eta for r in slopes)
    n=nonzero=0
    for y in map(F,["-7/3","-1","-1/6","0","2/3","5/4","2"]):
        direct=rem=F(0)
        for u,p in atoms:
            t=inv(D(y)+u)
            assert D(t)-D(y)==u==c*lam*(t-y)+c*(E(t)-E(y))
            direct+=p*c*(t-y)
            rem+=p*(E(t)-E(y))
        assert direct==-c/lam*rem
        nonzero+=bool(direct)
        n+=1
    return n,nonzero
ninv=nnon=0
for d,den in product(exponents,(4,32)):
    c=1/(d+1)
    for os in product((-1,0,1),repeat=4):
        n,k=inverse_test(c,c/den,os)
        ninv+=n; nnon+=k
assert nnon>ninv//2
print("inverse pullback evaluations:",ninv,"with nonzero discrepancy:",nnon)

# Exact hinge integration and coefficient consistency.
for i in range(1,301):
    b=1+F(i,37)
    assert (1-1/b)/(b*b-1)==1/(b*(b+1))
# Integral on [1,infinity): substitute t=1/(b+1) to integrate 1/(1-t)
# on [0,1/2]. Positive-series lower/upper enclosure.
J=sum(F(1,k*2**k) for k in range(1,101))
U=J+F(1,101*2**100)
cut=F(693147180559945309417232121458,10**30)
assert cut<J<U<cut+F(1,10**30)
for d in exponents:
    c=1/(d+1)
    sigma2=(d+1)/(d+2)
    lam=(d+1)/d
    coeff=1/(2*c)*2*c**4*lam**2*sigma2
    assert coeff==1/(d**2*(d+2))
    assert coeff*d**2/4/2==1/(8*(d+2))
    assert c*sigma2/2/(d+1)==1/(2*(d+1)*(d+2))
print("hinge log(2) enclosure: 30 decimals; coefficient checks:",len(exponents))

"""Independent finite diagnostics for the fixed-sample variance proof.
No imports from the original checker. Run python3 -IB audit.py.
"""
from fractions import Fraction as F
from math import isqrt,comb
if not __debug__:raise RuntimeError("assertions disabled")

# At n=3 and x=1, first acceptance iff residual y>=2-sqrt(3).
# Conditional second raw moment: 5/2 at rejection, 1+6y-y^2/2 otherwise.
# Integrating gives 8sqrt(3)-59/6; mean is sqrt(3)+1/6.
a=F(isqrt(3*10**40),10**20)
b=a+F(1,10**20)
lo,hi=(F(23,3)*t-F(463,36) for t in (a,b))
assert F(417455,10**6)<=lo<=hi<=F(418437,10**6)
print("B3(1) floor at 10^-12",lo*10**12//1,hi*10**12//1)

# Compact states with all offers affordable when above the mark.
# Discrete distribution by records of a binomial sample versus
# exact raw-moment polynomial Bellman recursions.
def poly(a,x):
    return sum(c*x**j for j,c in enumerate(a))
def records(n,x):
    u=v=F(0)
    d=e=F(0)
    for j in range(n+1):
        if j:
            u+=F(1,j)
            v+=F(j-1,j*j)
        p=comb(n,j)*x**j*(1-x)**(n-j)
        d+=p*u
        e+=p*(u*u+v)
    return d,e-d*d
a=b=[F(0)]
count=0
for n in range(1,25):
    # m_next(x)=(1-x)m(x)+int_0^x[1+2w(y)+m(y)]dy, likewise w.
    aa=a+[F(0)];bb=b+[F(0)]
    aa[1]+=1;bb[1]+=1
    for j in range(n):
        aa[j+1]-=a[j]*F(j,j+1)
        bb[j+1]+=(2*a[j]-j*b[j])/(j+1)
    a,b=aa,bb
    for x in (F(1,n),F(1,2*n),F(2,3*n),F(1,10*n)):
        m=poly(a,x)
        assert records(n,x)==(m,poly(b,x)-m*m)
        count+=1
print('record versus Bellman raw-moment tests',count)

# Use fabricated strictly convex radial continuation values co*r^p,
# normalized to a prescribed cutoff v<r. Test the actual differentiated
# update against the Q integral for nonconstant polynomial inputs, and
# the D comparison against a *different* power continuation and cutoff.
def profile(r,v,p):
    c=1/(r**p-v**p)
    D=p*c*r**(p-1)
    Q=p*(p-1)*c*r**(p-2)
    q=(r/v)**(p-1)
    stay=1-r*r+v*v
    Dnew=2*r+stay*D
    Qnew=2+stay*Q-2*(r-v*q)*D
    # Integrate 2[vq-(s-v)] Q(s) ds by monomials.
    integ=2*p*(p-1)*c*(v*(q+1)*(r**(p-1)-v**(p-1))/(p-1)
                            -(r**p-v**p)/p)
    assert Qnew==stay*Q+integ
    return D,Dnew,c
count=0
for i in range(1,8):
    r=F(i,7)
    for j in range(1,8):
        v,w=F(j,8)*r,F(8-j,9)*r
        assert v!=w
        for p in range(2,9):
            for k in range(2,7):
                D,Dnew,c=profile(r,v,p)
                R,Rnew,b=profile(r,w,k)
                Rbar=b*(v**k-w**k)/(v-w)
                eps_integral=c*(r**p-v**p)-b*(r**k-v**k)
                assert Dnew-Rnew==(1-r*r+v*v)*(D-R)+(v+w)*R/Rbar*eps_integral
                count+=1
print('differentiated profile pair tests',count)
print('PASS')

"""Run with python-flint 0.9.0. All numerical data entering bounds use Arb."""
from math import comb
from flint import arb as A, ctx
ctx.prec=220
n=42
K=n+1
s=A(5288)/1000
a=-A(62)/10

L=[None]+[(A(K)/j).log() for j in range(1,K+1)]
r2=A(2).sqrt()
def Phi(x):
    return (-x/r2).erfc()/2
def means(v):
    p=[None]+[Phi((v-s*s/2-L[j])/s) for j in range(1,K+1)]
    out=[]
    for d in [0,1]:
        # A[t] no later crossing after t nulls have been taken
        B=[A(1) for t in range(n+1)]
        for t in reversed(range(n)):
            B[t]-=sum(comb(n-t,r)*p[t+r+d]**r*B[t+r] for r in range(1,n-t+1))
        if d==0:
            out.append(1-B[0])
        else:
            out.append(sum(comb(n,t)*p[t+1]**t*B[t]*t/(t+1) for t in range(1,n+1)))
    return out

m=23
nodes=[A.legendre_p_root(m,k,weight=True) for k in range(m)]
tot=[A(0),A(0)]
err=A(0)
R=A(5)
for c in range(-31,15,2):
    err+=4*(-c+R+n*R**2/(2*s*s)).exp()*R**(-2*m)/(1-1/R)
    for x,w in nodes:
        v=c+x
        h=means(v)
        for d in [0,1]:
            tot[d]+=w*(-v).exp()*h[d]
print("baseline integrals quadrature",tot)
print("quadrature bound",err)
for d in (A(1),A(99)/100):
    D=s*s*(1-d/n)
    print("d",d)
    def F(j,v):
        return Phi((v-D/2-L[j])/D.sqrt())
    def I(j,b):
        return j*A(1)/K*Phi((b+D/2-L[j])/D.sqrt())-(-b).exp()*F(j,b)
    b=a-L[2]
    gain=n*(I(2,b)/2-I(1,b))/2
    loss=sum((A(1)+A(r)/2)*comb(n,r)*(-a).exp()*F(r+1,a)**r/(r*(D/2+L[r+1]-a)/D-1) for r in range(2,n+1))/2
    print("single gain",gain,"multiple loss bound",loss,flush=True)
    lower=sum(tot)/2-err+gain-loss
    print("model lower",lower)
    assert lower>1+A(198)/1000000
    u=A(10)**6
    tails=n*I(K,A(-70))+A(-30).exp()
    wrong=n*A(70-500).exp()  # u^2/2 > 500
    mismatch=3*3000*n*22/u**2+3*12*(-a).exp()*K*5/u**2
    finite=(1-A(2450)/u**2)*(lower-tails-wrong-mismatch)
    print("finite FDR/q lower",finite)
    assert finite>1+A(18)/100000

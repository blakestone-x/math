"""Explicit finite u without asymptotic comparison. python-flint 0.9.0."""
from math import comb
from flint import arb as A, ctx
ctx.prec=320
n=42
K=n+1
s=A(526)/100
a=-A(626)/100
u=A(27)
r2=A(2).sqrt()
q=(u/r2).erfc()
t=[None]+[u*(r2*(q*j/K).erfcinv()-u) for j in range(1,K+1)]
C=(-u*u/2).exp()/(A.pi()/2).sqrt()/u/q
def rho(V):
    return (1-V/u**2).sqrt()
def F(j,v,V):
    return ((t[j]+V/(1+rho(V))-rho(V)*v)/(2*V).sqrt()).erfc()/2
def weight(v):
    return C*(-v-v*v/(2*u*u)).exp()
def baseline(v):
    p=[None]+[F(j,v,s*s) for j in range(1,K+1)]
    out=A(0)
    for h in (0,1):
        B=[A(1) for t0 in range(n+1)]
        for k in reversed(range(n)):
            B[k]-=sum(comb(n-k,r)*p[k+r+h]**r*B[k+r] for r in range(1,n-k+1))
        if h==0:
            out+=1-B[0]
        else:
            out+=sum(comb(n,r)*p[r+1]**r*B[r]*r/(r+1) for r in range(1,n+1))
    return out/2

m=34
nodes=[A.legendre_p_root(m,k,weight=True) for k in range(m)]
def integral(g,l,b,N,H):
    width=(b-l)/(2*N)
    assert 0<width and width<A('1.001')
    total=err=A(0)
    R=A(5)
    for i in range(N):
        c=l+(2*i+1)*width
        err+=4*width*C*H*(-c+R+R**2/(2*u*u)+n*R**2/(2*27)).exp()*(width/R)**(2*m)/(1-width/R)
        for x,w in nodes:
            v=c+width*x
            total+=width*w*weight(v)*g(v)
    print("quadrature, error",total,err)
    return total-err

print("q",q)
base=integral(baseline,A(-46),A(24),35,1)
wrong=n*(-u**4/(2*s*s)).exp()/q
for d in (A(1),A(9999)/10000):
    D=s*s*(1-d/n)
    assert 27<D<s*s
    def single(v):
        return n*(F(2,v,D)/2-F(1,v,D))/2
    gain=integral(single,A(-56),a-t[2],24,n)
    def J(j,b,r):
        slope=rho(D)*(t[j]+D/(1+rho(D))-rho(D)*b)/D
        assert r*slope>1
        return C*(-b).exp()*F(j,b,D)**r/(r*slope-1)
    tail=n*J(K,A(-56),1)/2
    loss=sum((1+A(r)/2)*comb(n,r)*J(r+1,a-t[r+1],r) for r in range(2,n+1))/2
    opposite=C*(-(2*u*u+a)).exp()/2
    print("d, tail, loss, opposite",d,tail,loss,opposite)
    result=base+gain-loss-tail-opposite-2*wrong
    print("FDR/q lower",result)
    assert result>1+A(2)/10**6

from fractions import Fraction as F
from math import comb,isqrt
import json
from pathlib import Path
J=json.loads(Path(__file__).with_name('candidate.json').read_text()); den=J['den']; H=[[F(a,den) for a in row]for row in J['H']]; L=[F(a,den) for a in J['L']]
# polynomial x^odd represented dense degree arrays later
for j,row in enumerate(H):
    d=(1 if j==0 else 0)-sum(row); e=-sum((2*i+1)*a for i,a in enumerate(row))
    row[1]+=(e-d)/2;row[0]+=(3*d-e)/2
    assert sum(row)==(1 if j==0 else 0) and sum((2*i+1)*a for i,a in enumerate(row))==0
def add(a,b):
    c=[F(0)]*max(len(a),len(b))
    for i,v in enumerate(a):c[i]+=v
    for i,v in enumerate(b):c[i]+=v
    return c
def scale(a,b):return [v*b for v in a]
def mul(a,b):
    c=[F(0)]*(len(a)+len(b)-1)
    for i,v in enumerate(a):
        for j,w in enumerate(b):c[i+j]+=v*w
    return c
def pad(a,m):return a+[F(0)]*(m-len(a))
def podd(v):
    p=[F(0)]*(2*len(v))
    for i,a in enumerate(v):p[2*i+1]=a
    return p
def deriv(p):return [i*p[i] for i in range(1,len(p))]
def bern(p):
    n=len(p)-1
    return [sum(p[i]*F(comb(j,i),comb(n,i)) for i in range(j+1)) for j in range(n+1)]
def integral(p):return sum(v/F(i+1) for i,v in enumerate(p))
# interval rational constants
def atan_bounds(x,n):
    val=sum((-1)**k*x**(2*k+1)/(2*k+1) for k in range(n))
    next=(-1)**n*x**(2*n+1)/(2*n+1)
    return min(val,val+next),max(val,val+next)
a,b=atan_bounds(F(1,5),80); c,d=atan_bounds(F(1,239),40)
pi=(16*a-4*d,16*b-4*c)
loglo=sum(F(2,3**(2*k+1)*(2*k+1)) for k in range(100))
log2=(loglo,loglo+F(2,3**201*201)*F(9,8))
def imul(a,b):return min(x*y for x in a for y in b),max(x*y for x in a for y in b)
def iadd(a,b):return a[0]+b[0],a[1]+b[1]
def iscale(a,s):return imul(a,(s,s))
ipi=(1/pi[1],1/pi[0]); pi2=imul(pi,pi)
# L moments as symbolic linear forms r+s log2+t pi²
def lm(n):
    if n%2: # n=2m-1
        m=(n+1)//2
        return (sum(F(1,m*(2*j+1)) for j in range(m)),F(0),F(0))
    m=n//2
    val=sum(F(1,2*j+1) for j in range(m))+sum(F((-1)**j,n-j) for j in range(n))
    # x^n/(1+x)=x^(n-1)-x^(n-2)+...-1+1/(1+x)
    return (2*val/F(n+1),F(2,n+1),F(0))
def sadd(a,b):return tuple(x+y for x,y in zip(a,b))
def sscale(a,s):return tuple(x*s for x in a)
def l2m(n):
    # used only even powers n
    assert n%2==0
    m=n//2
    val=(F(0),F(0),F(1,12))
    for j in range(m):val=sadd(val,lm(2*j))
    for j in range(n):val=sadd(val,sscale(lm(n-1-j),(-1)**j))
    return sscale(val,F(4,n+1))
def symval(v):
    return iadd(iadd((v[0],v[0]),iscale(log2,v[1])),iscale(pi2,v[2]))
def lint(p,l2=False):
    out=(F(0),F(0),F(0))
    for i,v in enumerate(p):
        if v:out=sadd(out,sscale(l2m(i) if l2 else lm(i),v))
    return out
def norm2(p,q,r):
    # function p+(q+r log ratio)/pi
    A=integral(mul(p,p))
    B=sadd((2*integral(mul(p,q)),F(0),F(0)),sscale(lint(mul(p,r)),2))
    C=sadd(sadd((integral(mul(q,q)),F(0),F(0)),sscale(lint(mul(q,r)),2)),lint(mul(r,r),True))
    return iadd((A,A),iadd(imul(symval(B),ipi),imul(symval(C),imul(ipi,ipi))))
def norm_upper(sq,den=10**8):
    val=max(sq[1],0)*den*den
    return F(isqrt(val.numerator//val.denominator)+1,den)
def kn(v):
    P=[F(0)]*(2*len(v));Q=[F(0)]*(2*len(v)+1)
    for i,a in enumerate(v):
        m=i+1
        Q[0]+=a/(2*m);Q[2*m]-=a/(2*m)
        for j in range(m):P[2*j+1]+=a/F(m*(2*m-1-2*j))
    return P,Q
B=[F(33,4),F(15,4)]; W=[scale(H[j],F(4*j,15)) for j in range(1,len(H))]
Hp=list(map(podd,H));Wp=list(map(podd,W))
K=[kn(h) for h in H]
R=[]
for k in range(len(H)+len(L)-1):
    p=[F(0)];q=[F(0)];r=[F(0)]
    if k<len(H):p=scale(deriv(deriv(Hp[k])),-1)
    for j,b in enumerate(B):
        if 0<=k-j<len(H):p=add(p,scale(Hp[k-j],b))
    for j,l in enumerate(L):
        if 0<=k-j<len(K):
            q=add(q,scale(K[k-j][0],-l));r=add(r,scale(K[k-j][1],-l))
    R.append((p,q,r))
eps=[]
for p,q,r in R:
    sq=norm2(p,q,r); assert sq[1]>=0
    eps.append(norm_upper(sq))
# epsilon for derivative of residual
eps0=sum(eps); eps1=sum(F(4*j,15)*e for j,e in enumerate(eps))
print('residual norm coefficients',[float(v)for v in eps]);print('eps0,eps1',float(eps0),float(eps1))
# Uniform H positive using Bernstein in x² and triangle in z
HB=list(map(bern,H))
minH=min(HB[0][j]-sum(abs(h[j]) for h in HB[1:]) for j in range(len(H[0])))
print('H/x lower',float(minH))
Hmoment=[sum(a/F(2*i+3) for i,a in enumerate(h)) for h in H]
print('int xH lower',float(Hmoment[0]-sum(map(abs,Hmoment[1:]))))
Hnorm=sum(norm_upper((integral(mul(p,p)),)*2)for p in Hp)
Wnorm=sum(norm_upper((integral(mul(p,p)),)*2)for p in Wp)
print('Hnorm Wnorm',float(Hnorm),float(Wnorm))
# exact residual-H inner product, as polynomials in z
I=[]
for k in range(len(R)+len(H)-1):
  A=F(0); S=(F(0),F(0),F(0))
  for j,(p,q,r) in enumerate(R):
    if 0<=k-j<len(H):
      v=Hp[k-j]
      A+=integral(mul(p,v))
      S=sadd(S,sadd((integral(mul(q,v)),F(0),F(0)),lint(mul(r,v))))
  I.append(iadd((A,A),imul(symval(S),ipi)))
rh=sum(max(map(abs,i)) for i in I)
print('RH bound',float(rh))
# curvature derivative of candidate and endpoint K values
K1=[sum(a/F(i+1)*sum(F(1,2*i+1-2*j)for j in range(i+1)) for i,a in enumerate(h))for h in H]
K1W=[F(4*j,15)*K1[j]for j in range(1,len(H))]
k1w=imul((0,sum(map(abs,K1W))),ipi)[1]
d=scale(deriv(mul(L,K1)),F(4,15))
dc=iadd((F(1),F(1)),iscale(ipi,-d[0]))
for x in d[1:]:dc=iadd(dc,(-abs(x)*ipi[1],abs(x)*ipi[1]))
print('K W(1)',float(k1w),'Capp derivative lower',float(dc[0]))
print('L derivative upper',float(sum(abs(x)*F(4*j,15)for j,x in enumerate(L))))

# Certified uniform bounds (all exact rational assertions, no printed float is used).
assert eps0 <= F(1,2000) and eps1 <= F(1,25000)
assert minH >= F(1,2)
assert Hmoment[0]-sum(map(abs,Hmoment[1:])) >= F(2,5)
assert Hnorm <= F(3,4) and Wnorm <= F(1,250)
assert rh <= F(1,100000)
assert k1w <= F(1,500)
assert dc[0] > F(187,1000)
assert sum(abs(x)*F(4*j,15)for j,x in enumerate(L)) <= F(253,125)
# Bound lambda, spectral inverse, endpoint and Hilbert--Schmidt norms.
assert F(157,50) < pi[0] and pi[1] < F(22,7)
assert F(29,50)**2 > F(1,3)
kap=F(29,50); gap=F(47,10)
assert F(8,5)*F(22,7)+F(68,105)*F(22,7)*12 < 30
assert kap*F(8,5)*F(22,7)+(kap*F(68,105)*F(22,7)-1)*12 < F(51,10)
assert F(157,50)**2-F(51,10)>gap
assert F(32,5)/F(157,50) < F(51,25)
assert F(68,105)*F(22,7) < F(51,25)
assert F(51,25)*kap-1 < F(43,100)**2
Dmin=F(2,25)
assert 2*F(2,5)/3/F(22,7)>Dmin
# At a true curvature zero h >= x, ||h|| <= 1. First and refined residual bounds.
dl0=F(1,2000)/Dmin
dh0=(F(1,2000)+dl0*kap*F(3,4))/gap
assert dh0 < F(7,10000)
dl=(F(1,100000)+F(1,2000)*F(7,10000))/Dmin
assert dl < F(13,100000)
dl=F(13,100000)
dh=(F(1,2000)+dl*kap*F(3,4))/gap
assert dh < F(12,100000)
dh=F(12,100000)
dlp=(F(1,25000)+dl*kap*F(1,250)+dh*F(43,100))/Dmin
assert dlp < F(12,10000)
dlp=F(12,10000)
dw=(F(1,25000)+(1+F(253,125)*kap)*dh+dlp*kap+dl*kap*F(1,250))/gap
assert dw < F(22,100000)
dw=F(22,100000)
errCprime=dlp*kap+F(253,125)*kap*dh+30*kap*dw+dl*F(1,500)
assert errCprime < F(47,10000)
assert F(187,1000)-errCprime>F(18,100)
# At a true root C=0: Cbar=B-ell K H(1). ell <= 30+dl.
errC=dl*kap+(30+dl)*kap*dh
assert errC < F(22,10000)
def Cbar(b):
    z=(b-F(33,4))/F(15,4)
    l=sum(a*z**j for j,a in enumerate(L))
    k=sum(a*z**j for j,a in enumerate(K1))
    return iadd((b,b),iscale(ipi,-l*k))
assert Cbar(F(897,100))[1] < -F(22,10000)
assert Cbar(F(9))[0] > F(22,10000)
print('PASS: exact uniform rational residual/derivative bounds, all-root transversality Cprime > 0.18, unique zero in (8.97,9.00).')

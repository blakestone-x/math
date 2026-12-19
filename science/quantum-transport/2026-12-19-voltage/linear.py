"""Certified linear-response saddle and first nonlinear correction."""
from cold import Box,B,fixed,power,S
from fractions import Fraction as F
from math import comb, factorial, isqrt
if not __debug__:raise RuntimeError("Run with assertions enabled")

def pi_bound():
    def atan(k):
        x=sum(F((-1)**j,(2*j+1)*k**(2*j+1)) for j in range(30))
        return x,x+F(1,61*k**61)
    a,b=atan(5)
    c,d=atan(239)
    return Box(B(16*a-4*d).l,B(16*b-4*c).h)

pi=pi_bound()
M=pi*pi/3
sqrt8=Box(isqrt(8*S*S),isqrt(8*S*S)+1)
l,h=3-sqrt8,3+sqrt8

def signed(n):
    return (-1)**n

def pos(q):
    return q.l>0
def uint(q):
    return max(-q.l,q.h)
def powi(q,k):
    y=B(1)
    for j in range(k):y*=q
    return y

def tail(x,degree=2):
    # Moments of g(x+u) in u >=0.
    z=power(-x)
    assert z.h<fixed('.88')
    N=64 if z.h<fixed('.2') else 480
    f=z/(1+z)
    J=[f]+[B(0) for _ in range(degree)]
    a=B(1)
    for n in range(1,N+1):
        a=a*z
        for j in range(1,degree+1):
            J[j]+=a*(signed(n+1)*factorial(j))/(n**j)
    for j in range(1,degree+1):
        J[j]=Box(J[j].l,(J[j]+a*z*factorial(j)/((N+1)**j)).h)
    return J

def moments(v,w):
    def cut(x):
        m=tail(v+x)
        return m[0],x*m[0]+m[1],x*x*m[0]+2*x*m[1]+m[2]
    return [a-b for a,b in zip(cut(w*l),cut(w*h))]

def profile(v,z):
    w=v+z
    m0,m1,m2=moments(v,w)
    P=(M+z*z+6*w*m1-w*w*m0-m2)/(8*w)
    dv=(m1-z)/(4*w)-3*m0/4
    dw=(1-m0-(M+v*v-m2)/(w*w))/8
    return v*P,P+v*(dv+dw),v*dw

def gauss_limit():
    # Exterior voltage intervals via endpoint chord and lower curvature.
    high=0
    for i in list(range(81))+list(range(105,261)):
        val=profile(B(F(i,50)),B('.8'))[0]
        high=max(high,val.h)
    assert high+fixed('.0002')<fixed('.45')
    assert (M/8+B('5.2')*power(B('-5.2'))).h<fixed('.45')
    print("Exterior endpoint upper",high/S)
    # Interior strict concavity and convexity.
    assert l.h<fixed('.1716') and h.h<fixed('5.83')
    assert power(-2*sqrt8*B('2.39')).h<fixed('.0000014')
    assert (1/(1+power(B('2.1')+l*B('2.91')))).l>fixed('.068')
    g= -2*(1-B('.0000028'))+2*sqrt8*B('2.1')*(l*B('.932')+h*B('.0000028'))
    assert (g*B('.068')).h<fixed('-.005')
    assert (B('1.6')*M/(8*powi(B('2.91'),3))).l>fixed('.02')
    v=B('1.865408549537')
    z=B('.8007595967752')
    P,dv,dz=profile(v,z)
    assert max(uint(dv),uint(dz))<fixed('4e-15')
    assert P.l>fixed('.45037472940696370') and P.h<fixed('.45037472940696376')
    print("Center power",P.l/S,P.h/S,"gradient bounds",uint(dv)/S,uint(dz)/S)
    return v,z

def add(*polys):
    return [sum((p[i] for p in polys if i<len(p)),B(0)) for i in range(max(map(len,polys)))]
def mul(*polys):
    y=[B(1)]
    for p in polys:
        if not isinstance(p,list):p=[B(p)]
        q=[B(0)]*(len(y)+len(p)-1)
        for i,u in enumerate(p):
            for j,v in enumerate(y):q[i+j]+=u*v
        y=q
    return y

def correction(v,z):
    # Enclose true saddle by strong monotonicity.
    w=v+z
    def tail_poly(x):
        m=tail(x,4)
        g=m[0]*(1-m[0])
        gp=(2*m[0]-1)*g
        v0=[sum((comb(k,j)*powi(x,k-j)*m[j] for j in range(k+1)),B(0)) for k in range(5)]
        v1=[-powi(x,k)*g-(k*v0[k-1] if k else 0) for k in range(5)]
        v2=[-powi(x,k)*gp-(k*v1[k-1] if k else 0) for k in range(5)]
        return (v0,v1,v2)
    all0=[B(1),B(0),M,B(0),7*powi(pi,4)/15]
    all1=[B(0)]+[-k*all0[k-1] for k in range(1,5)]
    all2=[B(0)]+[-k*all1[k-1] for k in range(1,5)]
    low,high=tail_poly(v+w*l),tail_poly(v+w*h)
    on=[[a-b for a,b in zip(u,t)] for u,t in zip(low,high)]
    off=[[a-b for a,b in zip(u,t)] for u,t in zip([all0,all1,all2],on)]
    def integ(P,C):
        return sum((x*y for x,y in zip(P,C)),B(0))
    R=[-v,B(1)]
    L=[z,B(1)]
    p=B(('.4503747294069636','.4503747294069639'))
    m0,m1,m2=moments(v,w)
    q=m2+v*m1+(M-m2-(v+w)*m1-v*w*m0)/4
    share=v*m1/p
    eta=p/q
    assert q.l>fixed("1.0315675779") and q.h<fixed("1.0315675780")
    assert share.l>fixed(".5562994561") and share.h<fixed(".5562994562")
    assert eta.l>fixed(".4365925597") and eta.h<fixed(".4365925598")
    print("Leading heat, direct share, Carnot fraction",q,share,eta)
    def coeff(a,b):
        a,b=B(a),B(b)
        G=[b+v,a-1]
        J=[(a-1)*v,B(1)]
        d0=add(mul(G,G,F(1,4)),mul(L,J,F(1,2)),mul(L,L,L,L,F(1,768)))
        d1=add(mul(R,L,G,F(-1,2)),mul(R,L,L,F(1,4)),mul(L,L,G,F(3,16)))
        d2=add(mul(R,R,L,L,F(1,8)),mul(R,L,L,L,F(-1,16)),mul(L,L,L,L,F(5,384)))
        h0=mul(R,w+a*v)
        h1=mul(R,R,w)
        h2=mul(R,R,R,w,F(1,6))
        Q=sum((integ(P,C) for P,C in zip([d0,d1,d2],off)),B(0))/2
        Q+=sum((integ(P,C) for P,C in zip([h0,h1,h2],on)),B(0))
        return v*(Q-a*p)/w
    K=coeff(0,0)
    a,b,c,d=coeff(1,0),coeff(-1,0),coeff(0,1),coeff(0,-1)
    H11,H22,H12=a+b-2*K,c+d-2*K,coeff(1,1)+K-a-c
    D=H11*H22-H12*H12
    assert pos(H11) and pos(D)
    x,y=(a-b)/2,(c-d)/2
    result=K-(H22*x*x+H11*y*y-2*H12*x*y)/(2*D)
    print("Correction enclosure",result.l/S,result.h/S)
    assert result.l>fixed('-.109170211') and result.h<fixed('-.109170209')

if __name__=="__main__":
    v,z=gauss_limit()
    u=Box(-fixed('2e-12'),fixed('2e-12'))
    correction(v+u,z+u)

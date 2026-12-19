"""Three integrated measurements, no scattering order assumption."""
from weights import *
def atan(t,n):
    return sum(F((-1)**k,(2*k+1)*t**(2*k+1)) for k in range(n))
c=F("1.64493406684");C=F("1.64493406686")
assert c<(16*atan(5,12)-4*atan(239,13))**2/6<(16*atan(5,13)-4*atan(239,12))**2/6<C
def escape():
    top=3*V**2+6*C+3*K
    assert top<18
    loss=EPS[0]*F(MASS[0],N*Q)
    assert loss<F('.53')
    A=B=0
    for a,b,_,w in CELLS:
        x=max(a,-b)
        if 10*M<=x<14*M:
            assert x+M//N<=6*M*w[0][0]//Q
            if a>0:A+=x
        if 10*M<=x<30*M:
            t=x+M//N
            assert 2*t*ff(x,6*M)<=3*M*w[0][0]
            if a>0:B+=2*x*(Q-ff(-t,6*M))
    assert min(F(A,2*N*M),F(B,N*M*Q))>20>top+3*loss
    print("Forced |z| < 14, T < 6.")
def integrals(r):
    l=h=ll=hh=0
    for x in range(L,R,M//D):
        u=x+M//D
        a,b=occup(x,u,r)
        l+=a;h+=b;ll+=x*a;hh+=u*b
    return F(l,D*Q),F(h,D*Q),F(ll,M*D*Q),F(hh,M*D*Q)

def bounds(s):
    q0=[0]*2;q1=[0]*2
    for a,b,k,w in CELLS:
        fs=profile(s,a,b)
        m=max(t for l,t in fs)-min(l for l,t in fs)
        for j in range(2):
            q0[j]=max(q0[j],ceil(m*Q,w[j][0]))
            q1[j]=max(q1[j],ceil(m*Q*max(b,-a),M*w[j][0]))
    z=max(max(t,-l) for l,t,_,_ in states(s))
    u=max(t for l,h,p,t in states(s))
    r=2*F(u,M)*F(expo(64*M-z,u)[1],S)
    return (min(score_bound(q0[i],i) for i in (0,1))+r,
            min(score_bound(q1[i],i) for i in (0,1))+r*(64+F(u,M)))
def floor(x):return x.__floor__()
def up(x):return x.__ceil__()
def root(x):return isqrt(max(0,floor(x)))
def trap():
    s=[(-14*M,14*M,0,6*M)]*2
    hot,_,_,cold=states(s)
    external=[integrals(cold),integrals(hot)]
    for step in range(30):
        dz,dh=bounds(s)
        out=[]
        for i in range(2):
            a,b,l,u=s[i];o,p,h,g=s[1-i]
            z0,z1,h0,h1=integrals(s[1-i])
            y0,y1,g0,g1=external[i]
            L0=max(a,floor(M*(z0-y1-dz))-v*(1+i))
            U0=min(b,up(M*(z1-y0+dz))-v*(1+i))
            low=((V**2/2+c)*(1+i)**2+h0-g1-dh+K*(1+i+F(h-2*u,M)))
            high=((V**2/2+C)*(1+i)**2+h1-g0+dh+K*(1+i+F(g-2*l,M)))
            L1=max(l,root((M*M*low-F(max(L0**2,U0**2),2))/C))
            U1=min(u,root((M*M*high-F(max(0,L0,-U0)**2,2))/c)+1)
            assert L0<U0 and L1<U1
            out.append((L0,U0,L1,U1))
        s=out
        if step in (0,4,9,14,19,29):
            print(step+1,[[x/M for x in z] for z in s],float(dz),float(dh),flush=True)
    for (a,b,l,u),(x,y,p,q) in zip(s,box(12000)):
        assert x<a<b<y and p<l<u<q
if __name__=="__main__":
    print("Total incident weights",[x/(N*Q) for x in MASS])
    escape()
    trap()

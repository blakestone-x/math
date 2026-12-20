"""Cross-check thermal-cycle scales with the unexpanded contact inventories."""
from mpmath import mp
mp.dps = 90
one = mp.mpf(1)
s, ell, L = one*3/2, one*5/4, 3
c = mp.pi**2/3
def F(x):
    return 1/(1+mp.exp(x))
f=F(1)
K0=f/(f-F(L))
K=K0*999/1000
D=(1-f)*K0/ell
k=(1-f)*K
S=f+k
A=D/(1+c)
b=f*k/S
B=ell*b
C=ell*f*D/(S*(1+c))
J=b/(1+c)
t0=(mp.sqrt(1+8*K/K0)-1)/2
r=mp.sqrt(1-t0*t0)
def fmt(x):
    return mp.nstr(x,11)
print("r",fmt(r),"limiting period",fmt(2*mp.pi/mp.sqrt(A*B)))
print("limiting A temperature endpoints",fmt(s*(1-r)),fmt(s*(1+r)))

# Independently integrate the perturbation one-form over several levels.
def integral(q):
    def line(t):
        z=q*mp.cos(t)
        u=z/(1-z)
        v=mp.sqrt(B/A)*q*mp.sin(t)
        du=-q*mp.sin(t)/(1-z)**2
        dv=mp.sqrt(B/A)*z
        f1=-(1+u)**3*(J*u+A*D*v*v/2)
        g1=3*B*u*v+C*(1+u)*v
        return (f1*dv-g1*du)/(1+u)**3
    root=mp.sqrt(1-q*q)
    direct=mp.quad(line,[0,mp.pi,2*mp.pi])/(mp.pi*q*q*mp.sqrt(B/A))
    exact=C-2*J/(root*(1+root))
    assert abs(direct-exact)<mp.mpf('1e-75')
    return direct
assert integral(9*r/10)>0 and integral(11*r/10)<0
print("normalized return below and above",fmt(integral(9*r/10)),fmt(integral(11*r/10)))

def test(e,dark):
    # Potentials 0,V, temperatures 2,1. Compute with arbitrary exponents.
    R=e**-2
    M=(ell-1)*R
    X=ell*R
    d=X+D
    a=1+e**2
    V=one
    m=F(a)*(1-1/K)
    E0=(V+mp.log((1-m)/m)-s*(a-1)) if dark else mp.mpf(5)
    def H(x):return F((E0+s*(x-1))/2)
    def cold(x):return F(E0+s*(x-1)-V)
    def pair(x):return F(x-M)-F(x)
    t=(a-1)/(X-1)
    w1,wx=(1-t)/pair(1),t/pair(X)
    assert abs(w1*pair(1)+wx*pair(X)-1)<mp.mpf('1e-78')
    assert abs(w1*pair(1)+X*wx*pair(X)-a)<mp.mpf('1e-78')
    ma=m
    mx=H(X) if dark else F(R-10*mp.log(R))
    md=cold(d) if dark else F(R+D)/2
    Ja,Jx,Jd=-1,(d-a)/D,-(X-a)/D
    wa=Ja/(ma-F(a))
    W=Jx/(mx-F(R))
    wd=Jd/(md-F(R+D))
    assert min(wa,W,wd)>0 and abs(X*Jx+d*Jd-a)<mp.mpf('1e-76')
    if not dark:
        assert all(cold(x)<q<H(x) for x,q in [(a,ma),(X,mx),(d,md)])
    else:
        assert abs(cold(a)-ma)<mp.mpf('1e-78')
        # Rank-one rows in physical order H,C,A,B.
        y=e**40
        p=y*W/(wx+y*W)
        h=[0,0,mp.sqrt(y),mp.sqrt(1-y)]
        hu=[mp.sqrt(p),0,mp.sqrt((1-p)*y),mp.sqrt((1-p)*(1-y))]
        co=[0,mp.sqrt(1-y),mp.sqrt(y*(1-y)),-y]
        for i in (hu,h):
            assert abs(mp.fdot(i,co))<mp.mpf('1e-78')
        def match(v,i,j,w):
            assert abs(mp.fdot(v,v)-1)<mp.mpf('1e-78')
            L=w/(2*v[i]**2*v[j]**2)
            return lambda m,n:2*L*v[m]**2*v[n]**2
        rows=[match(h,2,3,w1),match(co,2,1,wa),match(hu,3,0,W),match(co,3,1,wd)]
        assert abs(rows[2](2,3)/wx-1)<mp.mpf('1e-75')
        assert all(g(0,1)==0 for g in rows)

    err=mp.mpf(0)
    for n in range(16):
        z=r*mp.cos(n*mp.pi/8)
        u=z/(1-z)
        v=mp.sqrt(B/A)*r*mp.sin(n*mp.pi/8)
        P=-k*u/S-e*D*(1+u)*v/(S*(1+c))
        Q=-D*(ell-1)*f*P/(ell if dark else 2*ell)
        za=1+e**2*P
        zb=R+D+e**4*Q
        ba=(1+u)*mp.sqrt((za**2+c)/(1+c))
        bb=(1+e*v)*mp.sqrt((zb**2+c)/((R+D)**2+c))
        def fa(x):return F(za+ba*(x-1))
        def fb(x):return F(zb+bb*(x-d))
        j1=w1*(fa(1)-fb(1))
        jx=wx*(fa(X)-fb(X))
        aout=wa*(fa(a)-ma)
        xout=W*(fb(X)-mx)
        # Outgoing first moments about 1 and d. No expansion here.
        mA=(X-1)*jx+(a-1)*aout
        mB=-(1-d)*j1-(X-d)*jx+(X-d)*xout
        if dark:
            for x,g in [(a,rows[1]),(X,rows[2]),(d,rows[3])]:
                jab=g(2,3)*(fa(x)-fb(x)) if x!=X else 0
                jac=g(2,1)*(fa(x)-cold(x)) if x==d else 0
                jah=g(2,0)*(fa(x)-H(x)) if x==X else 0
                jbc=g(3,1)*(fb(x)-cold(x)) if x==a else 0
                mA+=(x-1)*(jab+jac+jah)
                mB+=(x-d)*(-jab+jbc)
        du=mA*(1+u)**3/((1+c)*e**3)
        dv=mB*(1+e*v)**3/(((R+D)**2+c)*e**4)
        first=-(1+u)**3*(A*v+e*(J*u+A*D*v*v/2))
        second=B*u+e*(3*B*u*v+C*(1+u)*v)
        err=max(err,abs(du-first),abs(dv-second))
    return err/e**2

print("epsilon   maximum sampled drift error / epsilon^2: split, isolated")
for n in (40,80,160,320,640):
    e=one/n
    print(fmt(e),fmt(test(e,False)),fmt(test(e,True)))

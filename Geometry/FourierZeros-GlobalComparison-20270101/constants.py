"""Verify scalar bounds used throughout the comparison."""
from pathlib import Path
import sys
sys.path.insert(0,str(Path(__file__).resolve().parent.parent/
    "FourierZeros-GlobalLocalization-20270101"))
from weighted import *
from harmonics import cf
if not __debug__:raise SystemExit("Do not use -O.")

h=dec(24700)
l=dec(12500)
W=dec(1076)/10
P=dec(740)/1000
H,M,ref=kernel(12)
u0=1-1/M
u=zero_to(dec(335))
r0=I(2)/5

def tail(lim=19,Q=h):
    return 2000*Q**(lim-4)/r0**lim/(1-Q/r0)


def mean_derivative():
    # Taylor coefficients of y*(J_0(k sqrt(y))-lambda), y=(1-u)/(1-x)^2.
    def derived(j):
        v=[I(0)for i in range(52)]
        for r in range(51):
            g=(-1)**r*z**r*comb(2*r+1+j,j)/factorial(r)**2
            for i in range(r+2):v[i]+=g*((-1)**i*comb(r+1,i))
        v[0]-=lam*(j+1)
        v[1]+=lam*(j+1)
        s=I(0)
        for w in reversed(v):s=w+s*u
        return s+Box(-1,1)
    g=[derived(i)for i in range(19)]
    B=sum(absbox(g[j])*h**(j-2)for j in range(3,19))+tail()*h**2
    above(g[2]-B,0)
    low=2*(a(6)*I(86)/100)**2
    d=(g[0]+Box(low.a,W.b)*(g[2]+Box(-B.b,B.b)))/(1+u/(1-u))
    d.inside(180,349,10**6)
    print('Negative mean derivative in the denominator',d)

def mean():
    above(M,1)
    below(M,1000335,10**6)
    below((3-2*h)*W/(1-h)**2,335,10**6)
    below(H,23,1000)
    below(l,13,1000)
    below(ref[2],105768,10**9)
    below(ref[3],690851,10**12)
    below(ref[4],24,10**9)
    below(I(3)/(1-h)**4,3316,1000)
    above(I(3)/(1+l)**4,2854,1000)
    below(h*19/r0/17,1,2)
    print('Reference moments',ref[2:5])
    b=[mean_cf(j,u0)for j in range(19)]
    b[2].inside(-937,-936,10**6)
    b[3].inside(19676,19677,10**4)
    above(b[4],689,100)
    for j in (5,6,7,8):above(b[j],0)
    print('Reference coefficients',*b[2:5])
    mean_derivative()
    R=sum(j*(j-1)*absbox(b[j])*h**(j-4)/12 for j in range(4,19))
    R+=4000*19*18*h**15/r0**19/12
    err=sum(j*(j-1)*absbox(b[j])*h**(j-2)/2 for j in range(9,19))
    err+=4000*19*18*h**17/r0**19/2
    below(R,752,100)
    below(err,5,10**9)
    print('Residual curvature multiplier and late error',R,err)
    # Absolute comparison.
    below(mean_cf(0,u),-13188,10**10)
    mean_cf(3,u).inside(0,19712,10**4)
    res=sum(absbox(mean_cf(j,u))*h**(j-4)for j in range(4,19))+tail()
    below(res,7264,1000)
    co=polynomial(0,2)[:]
    co[0]-=3*lam
    co[1]+=3*lam
    v=I(0)
    for x in reversed(co[1:]):v=x+v*u
    below(co[0]+Box(-1,1),97,10**7)
    below(v,0)
    below(v*(3+2*l)/(1+l)**2/(1+dec(335)),-871,100)
    print('Absolute mean residual',res,'quadratic slope',v*(3+2*l)/(1+l)**2/(1+dec(335)))

def major(r,n):
    return z**r/((r+1)*factorial(r+n)*factorial(r-n))/(1-h)**(2*r+2)
def total(n,p=0,extra=0,linear=0):
    # Sum of positive Taylor majorants from harmonic n onward.
    assert n in (6,8,10,12) and 0<=p<=2 and 0<=extra<=1 and 0<=linear<=2
    def term(r):
        w=major(r,n)*(2*r+2)**p
        if p==2:w*=I(2*r+3)/(2*r+2)
        return w/(1-h)**p*(r+1)**extra*r**linear
    return sum((r-n+1)*term(r)for r in range(n,31))+50*term(31)

def coefficient7(d):
    # Expansion at current denominator, for n=7 only.
    v=sum((-1)**(r-7)*z**r*(1-u)**(r+1)*comb(2*r+1+d,d)/
          ((r+1)*factorial(r-7)*factorial(r+7))for r in range(7,51))
    return v+Box(-1,1)

def angular():
    C=[0,805500000,510800000,79710000,5926000,261250,7659]
    bl=[0,499,2649,3932,5066,6144,7195]
    bu=[0,502,2654,3942,5082,6169,7228]
    gu=[0,2114,4910,11252,18588,27137,36964]
    eu=[0,8,7,28,60,106,168]
    F=(h-l)*P+h*l*W
    below(F,4225,10**11)
    below(F.sqrt(),206,10**6)
    for j in range(1,7):
        c,b,g,d=envelope(j,u,h)
        K=sum(i*absbox(cf(j,i,u))*h**(i-4)for i in range(4,19))+4000*19*h**15/r0**19
        above(c,C[j],10**9)
        b.inside(bl[j],bu[j],1000)
        below(absbox(g),gu[j],1000)
        below(K/c/4,eu[j])
        print('Harmonic',j,'linear',c,'quadratic ratio',b,'derivative of remainder / (4 c x^3)',K/c/4)
    # Modes 4, 5, 6, including both signs.
    x=[I(0),dec(245)/10,dec(102),dec(148),dec(197),dec(66000)/99]+[a(j)for j in range(6,13)]
    Q=gram(x,6)*cross(6,6)+sum(x[j]*x[6-j]+2*x[j]*x[6+j] for j in range(1,6))
    full6=2*c*(a(6)+b*Q+absbox(g)*(W*F).sqrt()+d*F)
    below(full6,113,10**9)
    below(2*total(8,0),3,10**9)
    below(2*total(10,0),1,10**9)
    above(2*a(6)*a(12),2432,10**8)
    below(cross(6,6)-2*a(6)*a(12),386,10**8)
    # Angular error in the comparison at the reference denominator.
    v=[cf(6,j,u0)for j in range(1,19)]
    G2=2*sum(a(6*j)*a(6*j+6)*(j*j+j+I(104)/100)for j in range(1,101))+4*a(6)**2/100
    f=2*a(6)*sum((j+1)**2*absbox(v[j])*H**j for j in range(18)if j!=1)
    f+=2*a(6)*4000*19**2*H**18/r0**19
    f+=2*a(6)*(total(12,1)+H*total(12,2))
    phase=f*100/186+2*G2*absbox(v[1])
    angular_cost=sum(j*(j-1)*absbox(v[j-1])*h**(j-2)for j in range(2,19))
    angular_cost+=4000*19*18*h**17/r0**19+total(12,2)
    dil=2*total(6,1,1)*W.sqrt()
    print('Phase, angular quadratic cost, dilation',phase,angular_cost,dil)
    below(angular_cost,163,10**6)
    below(dil,41,10**7)
    # Angular variation above the sixth mode under the auxiliary tests.
    F7=absbox(coefficient7(1))
    D7=sum(j*absbox(coefficient7(j))*h**(j-2)for j in range(2,19))+4000*19*h**17/r0**19
    G7=2*W.sqrt()*D7/2
    print('7, nonlinear, higher modes',F7,G7,total(8,1,0,1))
    print('multiples',total(12,0,0,2))
    below(F7,162,10**9)
    below(total(12,0,0,2),1,10**14)
    above((I(1415)/1000)**2,2)
    below(G7,35,10**9)
    below(total(8,1,0,1),66,10**9)
    below(I(2415)*162/1000,392)
    below((I(2415)*35+I(400)*66)/1000,112)
    below(phase,84,10**9)
    below(gram(x,6),1086,1000)
    below(gram(x,5),102,100)
    below(cross(6,5)*gram(x,6),361,10**7)
    above(180-I(41)/10,0)
    below(349+I(41)/10,354)
    below(I(937)/10**6+I(354)*3316/10**9+I(5)/10**9,2112,10**6)
    above(I(936)/10**6+I(354)*2854/10**9,1946,10**6)

def radii():
    c=poly(6,0)
    d=poly(6,1)
    low=(-pi/8-sum((-1)**(j-1)*j*j*c[j] for j in range(1,6)))/36
    high=(sum((-1)**j*d[j]for j in range(6))-pi/2)/2
    above(low,377,10**5)
    above(high,187,10**5)
    below(1-c[0],22952,10**6)
    below(d[0]-1,11516,10**6)
    for j,v in enumerate([0,69928,15543,7015,3623,1598]):
        if j:below(absbox(c[j]),v,10**5)
    for j,v in enumerate([0,64955,11958,4518,2038,827]):
        if j:below(absbox(d[j]),v,10**5)
    print('Extra radial improvement constants',low,high)

def scaling():
    # Inflate the scale if needed to control harmonics 1 through 4.
    X=[I(0)]+[dec(t)for t in (500,2000,3000,5000,10600)]
    above(2*a(6)**2*(I(86)/100)**2,72,10**6)
    for x,t in zip(X[1:5],[25,102,148,197]):
        above(x*52, t,1000)
    below(3*X[1]+(I(200)/186).sqrt(),99*10600,10**6)
    L=sum(((4*j*j-1)*X[j])**2 for j in range(1,6)).sqrt()
    G=I(102)/100
    B=2*sum(t*t for t in X)+2*sum(
        a(6*r+1)**2*(G.sqrt()*r+L)**2 for r in range(1,101))
    B+=2*a(6)**2*(G.sqrt()+L/100)**2/100
    below(B,7,10000)
    cap=I(7)/10000
    s0=I(2112)*161/10**12+I(84)/10**9
    below(s0,5,10**7)
    below(I(19677)/10**4*(h+2*H)+I(752)/100*6*h*h+dec(163),17,100)
    s=I(17)/100*cap+I(5)/10**7
    above(I(1),52*18,1000)
    above(I(1),52*4*4,1000)
    r=[]
    for j in range(1,5):
        m=4 if j<=3 else 18
        cost=4 if j<=3 else 1
        eta=(I(392)*a(7)*(G.sqrt()+L)+I(112)*cap.sqrt())/10**9
        c,b,g,d=envelope(j,u,h)
        gain=(s/(2*m)+I(cost*114*m)/(2*10**9)+2*eta)/c
        bound=gain+(b*2*W.sqrt()+absbox(g)*3*dec(206)+[0,8,7,28,60][j]*4*h*dec(206))*cap.sqrt()
        assert bound.b<X[j].a,(j,bound,X[j])
        r.append(bound)
    print("Bound at an inflated scale",B,*r)
def links():
    # The regular minimum is 1 - alpha/sin(alpha).
    alpha=pi/12
    from symmetric import sinc
    below(1/sinc(alpha)-1,11516,10**6)
    below(H,22952,10**6)
    below(2*sum(j*j*a(6*j)**2 for j in range(1,101))+2*a(6)**2/100,161,10**6)
    below((I(206)*155).sqrt()+206+155,540)
    below(1-(I(86)/100)**2,511**2,10**6)
    below(3*dec(500)+(I(200)/186).sqrt(),105,100)
    E4=I(4225)/10**11
    below(-I(13188)/10**10+I(97)/10**7*W+I(7264)/1000*E4,0)
    f=a(6)*I(86)/100-I(7228)/1000*W-I(36964)/1000*(W*E4).sqrt()-168*E4
    above(f,5,1000)
    above(2*I(7659)/10**9*f-I(1)/10**12,0)
    # At r>=31 the controlling ratio before the geometric tail is <1/10.
    below(I(4)/((32-12)*32)/(1-h)**2*(I(33)/31)**6,1,10)
    below(h/r0*(I(20)/18)**2,1,2)
    assert 2*4**51*comb(121,18)*S<factorial(51)**2
    # Bound on Cauchy's circle, including the mean adjustment.
    R=I(64)/10
    below(k*5/3,64,10)
    ex=sum(R**i/factorial(i)for i in range(30))+2*R**30/factorial(30)
    below((ex+1)*25/9+1,2000)
    print("All interfaces checked")
if __name__=="__main__":
    mean()
    angular()
    radii()
    scaling()
    links()
    print("PASS")

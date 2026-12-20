"""Finite channel and asymptotic bypass limits. Python standard library only."""
from fractions import Fraction as F
from math import isqrt
if not __debug__:
    raise RuntimeError('Enable assertions')

# All e^-x and integral bounds are integers in units of 1/S.
S = 10**23
P = F(1,50)
K = F(40,19)
DATA = [
  # n, feasible leak, infeasible leak, support alpha, V, trial width center
  (6, '0.000060103', '0.00006011', '1.5355', '3.303', '0.388871329'),
  (8, '0.000282160', '0.00028217', '1.5308', '3.35323', '0.338320520'),
  (12,'0.000540985', '0.00054100', '1.5253', '3.42631', '0.279069582'),
  (16,'0.000693103', '0.00069311', '1.5221', '3.48056', '0.244072320')]

BETWEEN = [
  (6, '0.000059063','0.00005907','1.5355','3.30288','0.388881725'),
  (8, '0.000277344','0.00027735','1.5308','3.35281','0.338380891'),
  (12,'0.000531903','0.00053191','1.5253','3.42549','0.279164221'),
  (16,'0.000681580','0.00068159','1.5221','3.47950','0.244178468')]

def atan_inv(n):
    z=sum(F((-1)**i,(2*i+1)*n**(2*i+1)) for i in range(22))
    return z,z+F(1,45*n**45)

p,q=atan_inv(5)
r,s=atan_inv(239)
c0=(16*p-4*s)**2/3
c1=(16*q-4*r)**2/3
assert F('3.28')<c0<c1<F('3.29')

def floor(x):
    return x.numerator//x.denominator

def up(a,b):
    return -(-a//b)

def expneg(x):
    """Enclose exp(-x/S) on the S grid by inversion of exp(x/S)."""
    assert 0<x<16*S
    a=b=t=u=S
    for k in range(1,23):
        t=t*x//(32*S*k)
        u=up(u*x,32*S*k)
        a+=t
        b+=u
    b+=up(u,23)
    for k in range(5):
        a=a*a//S
        b=up(b*b,S)
    return S*S//b,up(S*S,a)

def primitive(T,U,h,w):
    """Inputs are exact integers scaled by S.
    Return outward J = int j and H = int (w-t) j at these parameters."""
    assert T>U>0 and w>0 and h*4>=3*S
    e=expneg(h)
    a0=expneg(h+w*S//T)[1]
    a1=expneg(h+up(w*S,T))[0]
    b0=expneg(h+w*S//U)[1]
    b1=expneg(h+up(w*S,U))[0]
    E0=E1=A0=A1=B0=B1=S
    j0=j1=d0=d1=0
    for k in range(1,74):
        E0=E0*e[0]//S
        E1=up(E1*e[1],S)
        A0=A0*a1//S
        A1=up(A1*a0,S)
        B0=B0*b1//S
        B1=up(B1*b0,S)
        # Coefficients times powers of the three endpoint exponentials.
        m=(T-U)*(k*w-T-U)
        jl=((T-U)*E0-T*A1+U*B0)//(k*S)
        jh=up((T-U)*E1-T*A0+U*B1,k*S)
        dl=(min(m*E0,m*E1)+T*T*A0-U*U*B1)//((k*S)**2)
        dh=up(max(m*E0,m*E1)+T*T*A1-U*U*B0,(k*S)**2)
        # Both functions have alternating expansions with decreasing terms.
        if k%2:
            j1+=jh
            d1+=dh
            if k==73 or E1<=2:
                break
            j0+=jl
            d0+=dl
        else:
            j0-=jh
            j1-=jl
            d0-=dh
            d1-=dl
    return j0,j1,d0,d1

def state(v0,v1,theta,z):
    """Bounds for every v on a rational panel. The electronic mean is theta*v, the total hot-contact heat is z*P."""
    i0,i1=P/v1,P/v0
    t0=isqrt(floor((4-(2*z*P+i1*i1)/c0)*S*S))
    t1=isqrt(floor((4-(2*z*P+i0*i0)/c1)*S*S))+1
    u0=isqrt(floor((1+(2*(z-1)*P-i1*i1)/c1)*S*S))
    u1=isqrt(floor((1+(2*(z-1)*P-i0*i0)/c0)*S*S))+1
    h0=floor((v0+2*i1)*S*S/(t1-u0))
    h1=floor((v1+2*i0)*S*S/(t0-u1))+1
    m0,m1=F(t1,t1-u0),F(t0,t0-u1)
    d0=min((theta-m1)*v for v in (v0,v1))-(2*m1-1)*i1
    d1=max((theta-m0)*v for v in (v0,v1))-(2*m0-1)*i0
    return t0,t1,u0,u1,h0,h1,d0,d1

def exclude(n,q,alpha,between):
    assert q<=F('.00070') and F('1.52')<=alpha<=F('1.54') and n<=16
    theta=K-q/P
    z=K if between else theta
    stack=[(F(3,4),F(9),0)]
    depth=count=0
    while stack:
        l,r,k=stack.pop()
        t0,t1,u0,u1,h0,h1,d0,d1=state(l,r,theta,z)
        count+=1
        depth=max(depth,k)
        if d1<=0:
            continue
        w=floor(alpha*d1*S)+1
        # For very small widths avoid cancellation using g<=1/4.
        if n*r*alpha*F(w,S)**2<48*(alpha-1)*P:
            continue
        H=primitive(t1,u0,h0,w)[3]
        if n*r*alpha*H<(alpha-1)*P*w:
            continue
        if k>40:
            raise ValueError((n,float(l),float(r),float(z)))
        m=(l+r)/2
        stack.extend([(l,m,k+1),(m,r,k+1)])
    return count,depth

def realize(n,q,v,w,between):
    theta=K-q/P
    z=K if between else theta
    t0,t1,u0,u1,h0,h1,d0,d1=state(v,v,theta,z)
    assert t0>u1>S
    # Both trial bands have sufficient mass. Their first moments bracket d.
    for sign in [-1,1]:
        y=w+sign*F(2,10**9)
        W=floor(y*S)
        assert F(W,S)==y and y>d1>0
        J0,_,H0,_=primitive(t0,u1,h1,W)
        _,J1,_,H1=primitive(t1,u0,h0,W)
        assert n*J0*v>S*P
        if sign<0:
            assert (y-d0)*J1 < H0
        else:
            assert (y-d1)*J0 > H1
    x0,x1=theta*v-d1,theta*v-d0
    assert x0>v+P/v
    assert P/v*(1+(x1+y+P/v)**2/3)<F('.11')

def limit():
    def sign(z):
        return 373*z**4-1470*z**3+1876*z**2-960*z+160
    l,r=F(2),K
    for k in range(90):
        t=(l+r)/2
        if sign(t)<0:
            l=t
        else:
            r=t
    assert sign(l)<0<sign(r)
    p0=c0*(3*l*l-8*l+4)/(2*r*(r-1)*(2*r-1))
    p1=c1*(3*r*r-8*r+4)/(2*l*(l-1)*(2*l-1))
    assert p0>P
    print('theta x 1e15',floor(l*10**15),floor(r*10**15)+1)
    print('power x 1e15',floor(p0*10**15),floor(p1*10**15)+1)
    print('leak x 1e15',floor((K-r)*p0*10**15),floor((K-l)*p1*10**15)+1)

def interprobe():
    def sign(y):
        return 3040*y**4-3840*y**3+5644*y**2+4836*y-62
    l,r=F(0),F(1,40)
    for k in range(90):
        t=(l+r)/2
        if sign(t)<0:
            l=t
        else:
            r=t
    assert sign(l)<0<sign(r)
    l+=F(1,2)
    r+=F(1,2)
    p0=c0*(4*l*l-1)/(2*(K*r*r+K-1))
    p1=c1*(4*r*r-1)/(2*(K*l*l+K-1))
    assert p0>P
    print('U/T x 1e15',floor(l*10**15),floor(r*10**15)+1)
    print('power x 1e15',floor(p0*10**15),floor(p1*10**15)+1)
    print('leak x 1e15',floor((K-1/(1-r))*p0*10**15),floor((K-1/(1-l))*p1*10**15)+1)

if __name__=='__main__':
    for between,table in [(False,DATA),(True,BETWEEN)]:
        print('Interprobe heat' if between else 'Direct heat')
        interprobe() if between else limit()
        for n,lo,hi,alpha,v,w in table:
            realize(n,F(lo),F(v),F(w),between)
            print('channels',n,'feasible',lo,'excluded',hi,'panels and maximum depth',*exclude(n,F(hi),F(alpha),between),flush=True)
    print('PASS')

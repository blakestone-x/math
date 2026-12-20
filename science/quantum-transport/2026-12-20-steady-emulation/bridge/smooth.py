"""Uniform four-site filter certificate. Integer quadrature and rational tails."""
from fractions import Fraction as F
from math import isqrt
if not __debug__:
    raise RuntimeError("Enable assertions")
D = 10**18

def ceil(x,y):
    return -(-x//y)

def down(f):
    return int(f*D//1)

def number(s):
    x=F(s)*D
    assert x.denominator==1
    return int(x)

def expbox(x):
    # e^x = (e^(x/16))^16. Enclose the degree 16 remainder.
    assert 0 < x < 8*D
    lo=hi=t=u=D
    for j in range(1,17):
        t=t*x//(16*D*j)
        u=ceil(u*x,16*D*j)
        lo+=t
        hi+=u
    hi+=ceil(u,17) # twice next term
    for j in range(4):
        lo=lo*lo//D
        hi=ceil(hi*hi,D)
    return lo,hi

def temp(l,h):
    return isqrt(down(l*D)),isqrt(down(h*D))+1

def currents(iL,iU,wL,wU,center,width,epsilon,steps,modes,leak):
    # W=Q-6.9 I. Evaluate the entire moment map on the given box.
    L,H,Y,Z=map(F,(iL,iU,wL,wU))
    pi=F(3141592653589793,10**15)
    cL,cH=pi*pi/3,(pi+F(1,10**15))**2/3
    v,z=F('3.3'), F('6.9')
    assert 0<L<H<1 and 0<Y<Z
    A,B=temp(4-(2*(z*H+Z)+H*H)/cL,4-(2*(z*L+Y)+L*L)/cH)
    U,V=temp(1+(2*((z-v)*L+Y)-H*H)/cH,1+(2*((z-v)*H+Z)-L*L)/cL)
    i,j,b,m,w,r=map(number,(iL,iU,v,center,width,epsilon))
    start,stop=m-2*D,m+2*D
    assert D%steps==0 and start>b+j>0 and start>0 and w>r>0
    step=D//steps
    x0=number(z)
    p=q=k=l=loss=0
    for a in range(start,stop,step):
        e=a+step
        far=max(abs(a-m),abs(e-m))+r
        near=max(0,a-m-r,m-e-r)
        # B(x)=(x^2-1/2)^2-3/20.
        s=near*near*D//(w+r)**2-D//2
        y=ceil(far*far*D,(w-r)**2)-D//2
        loB=min(s*s,y*y) if s*y>0 else 0
        uB=max(s*s,y*y)
        loB-=15*D*D//100
        uB-=15*D*D//100
        t=modes*D**5//(D**4+max(loB**2,uB**2))
        u=ceil(modes*D**5,D**4+(min(loB**2,uB**2) if loB*uB>0 else 0))
        f=D*D//(D+expbox(ceil((e+j)*D,A))[1])
        g=ceil(D*D,D+expbox((a+i)*D//B)[0])
        h=D*D//(D+expbox(ceil((e-b-i)*D,U))[1])
        o=ceil(D*D,D+expbox((a-b-j)*D//V)[0])
        lo=min(t*(f-o),u*(f-o))
        hi=max(t*(g-h),u*(g-h))
        p+=lo
        q+=hi
        vals=(lo*(a-x0),lo*(e-x0),hi*(a-x0),hi*(e-x0))
        k+=min(vals)
        l+=max(vals)
        # (sqrt(g_A)-sqrt(g_B))^2 <= |f_A-f_B|.
        lev=D+(e+j)**2//(3*D)+1
        loss+=u*max(abs(g-h),abs(f-o))*lev
    # For t=|E-m|>2: |x|>10, so |B| >= .99 |x|^4.
    assert F(2*D-r,w+r)>10
    const=2*modes*(F(w+r,D)/(1-F(r,2*D)))**8/F('.99')**2
    q0,q1,q2=[const/((7-a)*2**(7-a)) for a in range(3)]
    tail=q1+abs(F(m,D)-z)*q0
    output=[F(p,D**2*steps)-q0,F(q,D**2*steps)+q0,F(k,D**3*steps)-tail,F(l,D**3*steps)+tail]
    # |E-mu| <= t+8 in the tails, T>=1 and c>3.
    assert U>=D and A>=D and 0<m<7*D
    bound=F(loss,D**3*steps)+q0+(q2+16*q1+64*q0)/3
    print("modes",modes,"center",center,"width",width,"independent +/-",epsilon,"steps/unit",steps)
    print("image I,W / 1e-10",*[int((-1)**n*(((-1)**n*x*10**10)//1)) for n,x in enumerate(output)])
    print("loss upper / 1e-6",int(-(-bound*10**6//1)))
    print("power and efficiency lower / 1e-8",*[int(x*10**8) for x in [v*L,v*L/(z*L+Z)]])
    assert L<output[0]<=output[1]<H and Y<output[2]<=output[3]<Z
    assert v*L>F('.02') and v*L/(z*L+Z)>F('.475') and bound<F('.2')
    budget=(v/F('.475')-z)*L-Z
    print("leak allowance lower / 1e-9",int(budget*10**9))
    assert budget>F(leak)
    print("PASS. Strict inclusion and strict local stability.")

if __name__=="__main__":
    currents('.006069','.006158','.000268','.000286','6.8854','.14975','.00025',40000,6,'.0000014')
    currents('.00608','.00647','.000050','.000115','6.86029','.13009','.00085',20000,8,'.00017')

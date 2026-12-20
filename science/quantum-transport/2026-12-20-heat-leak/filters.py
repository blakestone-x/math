"""Uniform four-site filter certificate. Integer quadrature and rational tails."""
from fractions import Fraction as F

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

def chain(w,r,rel):
    # y_i=(E-e_i)/w. Hoppings (a,b,a) and endpoint damping g, in units of w.
    # All eight or four copies may have different errors in all nine parameters.
    def box(s):
        a=F(s)
        return down(a*(1-rel)),ceil((a+F(1,10**17)).numerator*(1+rel).numerator*D,
                                     (a+F(1,10**17)).denominator*(1+rel).denominator)
    A,C=box('.86214804647447129')
    B,E=box('.68704051135756668')
    G,H=box('.97909303558240109')
    assert C<D and E<D and H<D and 100*r<w and G>0
    gl=4*G**2*A**4*B**2
    gh=4*H**2*C**4*E**2
    assert gh*100<105*D**8
    def bounds(a,e,m):
        # Real and imaginary reflection numerator in units of D^4.
        l=(a-m-r)*D//w
        h=ceil((e-m+r)*D,w)
        low=min(l*l,l*h,h*h)
        high=max(l*l,l*h,h*h)
        first,last=low-C*C,high-A*A
        f0=min(first*first,first*last,last*last)
        f1=max(first*first,first*last,last*last)
        j0,j1=low-E*E,high-B*B
        k0=f0-max(B*B*high,E*E*high)+min(G*G*j0,H*H*j0)
        k1=f1-min(B*B*low,E*E*low)+max(G*G*j1,H*H*j1)
        d0,d1=min(l*G,l*H),max(h*G,h*H)
        z=[d0*first,d0*last,d1*first,d1*last]
        im=max(z)-min(z)+E*E*(d1-d0)
        mn=0 if k0*k1<=0 else min(k0*k0,k1*k1)
        mx=max(k0*k0,k1*k1)+im*im
        return gl*D//(gl+mx),ceil(gh*D,gh+mn)
    return bounds

def currents(iL,iU,wL,wU,center,width,epsilon,steps,modes,leak,rel=None):
    # W=Q-6.9 I. Evaluate the entire moment map on the given box.
    L,H,Y,Z=map(F,(iL,iU,wL,wU))
    v,z=F('3.3'), F('6.9')
    assert 0<L<H<F('.0067') and -F('.001')<Y<Z<F('.001')
    A,B=number('1.99976'),number('2')
    U,V=number('1'),number('1.00013')
    # Heat equations point inward on the four temperature faces.
    assert F(200)*F('.00024')>z*H+Z+H**2/2+F(leak)
    assert F(200)*F('.00013')>(z-v)*H+Z+F(leak)
    assert z*L+Y>0 and (z-v)*L+Y-H**2/2>0
    i,j,b,m,w,r=map(number,(iL,iU,v,center,width,epsilon))
    start,stop=m-2*D,m+2*D
    assert D%steps==0 and start>b+j>0 and start>0 and w>r>0
    step=D//steps
    x0=number(z)
    p=q=k=l=loss=0
    if rel is not None:
        transmission=chain(w,r,F(rel))
    for a in range(start,stop,step):
        e=a+step
        if rel is not None:
            u1,u2=transmission(a,e,m)
            t,u=modes*u1,modes*u2
        else:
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
    if rel is not None:
        assert F(2*D,w)>10
        const=2*modes*F('1.05')*F(w,D)**8/F('.9')**2
    q0,q1,q2=[const/((7-a)*2**(7-a)) for a in range(3)]
    tail=q1+abs(F(m,D)-z)*q0
    output=[F(p,D**2*steps)-q0,F(q,D**2*steps)+q0,F(k,D**3*steps)-tail,F(l,D**3*steps)+tail]
    # |E-mu| <= t+8 in the tails, T>=1 and c>3.
    assert U>=D and A>=D and 0<m<7*D
    bound=F(loss,D**3*steps)+q0+(q2+16*q1+64*q0)/3
    print("modes",modes,"center",center,"width",width,"independent +/-",epsilon,"steps/unit",steps,"coupling tolerance",rel)
    print("image I,W / 1e-10",*[int((-1)**n*(((-1)**n*x*10**10)//1)) for n,x in enumerate(output)])
    print("loss upper / 1e-6",int(-(-bound*10**6//1)))
    print("power and conservative efficiency lower / 1e-8",*[int(x*10**8) for x in [v*L,v*L/(z*L+max(Z,0))]])
    assert L<output[0]<=output[1]<H and Y<output[2]<=output[3]<Z
    assert v*L>F('.02') and v*L/(z*L+max(Z,0))>F('.475') and bound<F('.2')
    budget=(v/F('.475')-z)*L-Z
    print("leak allowance lower / 1e-9",int(budget*10**9))
    assert budget>F(leak)
    print("PASS. Strict inclusion and strict local stability.")

if __name__=="__main__":
    currents('.006105','.00647','.000210','.000267','6.86572','.18487','.0008',12500,4,'.000022')
    currents('.00609','.00663','-.000425','-.000315','6.78930','.12759','.0009',12500,8,'.00060')
    currents('.006105','.00647','.000210','.000267','6.86572','.18487','.001',12500,4,'.000022','.005')
    currents('.00609','.00663','-.000425','-.000315','6.78930','.12759','.001',12500,8,'.00060','.005')

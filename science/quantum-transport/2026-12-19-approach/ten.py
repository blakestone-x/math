"""Independent finite-shortfall replay. These numerical checks do not bound the remainder."""
import mpmath as mp
mp.mp.dps=84
v=mp.findroot(lambda x:x*mp.tanh(x/2)-3,3)
def w(x):return 1/(4*mp.cosh(x/2)**2)
def c2(f,r):
    return 2*mp.sqrt(mp.mpf('1.5')*v*w(v)/f)*sum(m*u*u*2*mp.cosh((v+f/u)/2) for m,u in [(1,1+r),(1,r-1),(mp.sqrt(2),r)])
f,r=mp.findroot((lambda x,y:mp.diff(lambda a:c2(a,y),x),lambda x,y:mp.diff(lambda b:c2(x,b),y)),(1.55,-.29))
a=6*mp.sqrt(3)
b=mp.sqrt(8)*c2(f,r)
T=3*mp.root((c2(f,r)/4)**4,9)
X=4*T/a
Y=4*T/b
print("C2",mp.nstr(c2(f,r),34))
print("C3",mp.nstr(9*T,34))
G={n:list(zip(*mp.gauss_quadrature(n,"legendre"))) for n in (8,16)}
def demo(TH,t):
    # The fixed crossing pattern is the one in the manuscript. Unlike its current
    # controls, solve directly for widths, the second intercept, and heat equality.
    delta=t**9
    g=1-1/TH
    h=1/(TH-1)
    V=(TH-1)*v
    K=mp.mpf('1.125')*TH*(TH-1)**2*v**3*w(v)
    L=3*v/(2*h)
    eta=L*delta/(1-delta)
    J=w(v)*eta**2/2
    B=L*Y**2
    alpha=X**2
    l=L*(1+t)
    d=3*l/(2*alpha*B)
    F=f/h
    # Order H,1,2,C,A. Adjust seven real controls, including efficiency equality.
    slope=[h,h-B*(1+r)*t**4/F,h-B*(1-r)*t**4/F,h+1,h+1+alpha*t**4]
    def moments(u1,u2,u12,uA,b2,D,k,order=8,report=False):
        intercept=[0,B*t**4,b2*t**4,0,l*t**9]
        M=[mp.mpf(0)]*5
        Q=M.copy()
        entropy=mp.mpf(0)
        windows=[]
        cq=cm=mp.mpf(0)
        def edge(i,j,data,cross=False):
            nonlocal entropy,cq,cm
            gap=slope[j]-slope[i]
            Z=(intercept[i]-intercept[j])/gap
            if cross:
                width=eta*mp.sqrt(1+data*t-k*t*t)
            else:
                width=mp.sign(data/gap)*mp.sqrt(2*abs(data)*J/(w(v+intercept[i]+slope[i]*Z)*abs(gap)))
            windows.append(tuple(sorted((Z,Z+width))))
            for p,a0 in G[order]:
                y=(1+p)*width/2
                z=Z+y
                xi=v+intercept[i]+slope[i]*z
                xj=v+intercept[j]+slope[j]*z
                # Cancellation-free Fermi difference using the exact logit gap.
                d=gap*y
                density=mp.sinh(d/2)/(2*mp.cosh(xi/2)*mp.cosh(xj/2))
                dq=a0*abs(width)*density/(2*J)
                dm=z*dq
                Q[i]+=dq;Q[j]-=dq
                M[i]+=dm;M[j]-=dm
                entropy+=dq*d
                if cross:
                    cq+=dq
                    cm+=dm
        for i,z in enumerate((0,D,-D)):
            edge(i,3,z,True)
            edge(i,4,-z,True)
        for i,j,data in [(0,1,u1),(0,2,u2),(1,2,u12),(4,3,uA)]:edge(i,j,data)
        goal=(
                Q[1], Q[2], Q[4], M[1], M[2],
                (M[4]+cm/2-eta*cq/3)/t**5,
                (entropy*3/(2*eta)-cq)/t**2)
        if not report:return goal
        windows.sort()
        assert len(windows)==10 and all(x[1]<y[0] for x,y in zip(windows,windows[1:]))
        assert all(x>0 for x in slope)
        absres=max(abs(a) for i in (1,2,4) for a in (Q[i],M[i]))
        P=V*Q[0]*J/g
        hot=TH*v*Q[0]*J/g+M[0]*J/g**2
        eff=(1-P/hot/g)/delta
        loss=(6-P/(K*delta**2))/t**2
        assert absres<mp.mpf("1e-59") and abs(eff-1)<mp.mpf("1e-21")
        return [P/(K*delta**2),loss,absres,eff-1]
    initial=(2*(1+r),2*(1-r),2*r,3,-B,d,9*T/6)
    sol=mp.findroot(moments,initial,tol=mp.mpf("1e-66"),maxsteps=12)
    return moments(*sol,order=16,report=True)
if __name__=='__main__':
    print("Temperature ratio, gap, normalized power, scaled loss, largest scaled probe residual, relative gap error")
    for rT in ("1.25","2","4"):
        for t0 in ("1e-3","1e-5"):
            y=demo(mp.mpf(rT),mp.mpf(t0))
            print(rT,mp.nstr(mp.mpf(t0)**9,3),*[mp.nstr(x,14 if i<2 else 3) for i,x in enumerate(y)],flush=True)

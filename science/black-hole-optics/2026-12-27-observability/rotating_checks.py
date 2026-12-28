"""High precision falsification of factored BL Kerr constraint formula.
Not a proof of uniform spin threshold, no PDE evolution.
"""
import mpmath as mp
mp.mp.dps = 65
d=mp.mpf
pi=mp.pi

def smooth(x):
    if x<=0: return d(0)
    if x>=1: return d(1)
    u,v=mp.exp(-1/x),mp.exp(-1/(1-x))
    return u/(u+v)

def params(a):
    return 1+mp.sqrt(1-a*a),1-mp.sqrt(1-a*a)

def fields(a,r,t,cut=True):
    rp,rm=params(a)
    S=r*r+a*a*mp.cos(t)**2
    Delta=(r-rp)*(r-rm)
    A=(r*r+a*a)**2-a*a*Delta*mp.sin(t)**2
    CK=S/(r*(r-rm)); EK=S; GK=A/S*mp.sin(t)**2
    nt=mp.sqrt(S*r*(r-rm)/A)
    Ar=4*r*(r*r+a*a)-2*a*a*(r-1)*mp.sin(t)**2
    br=-2*a/A+2*a*r*Ar/(A*A)
    LK=GK*br/(2*nt)
    NK=GK*(-4*a**3*r*r*(r-rm)*mp.sin(t)*mp.cos(t)/(A*A))/(2*nt)
    chi=smooth(2*(r-1)) if cut else 1
    return (1+chi*(CK-1),r*r+chi*(EK-r*r),r*r*mp.sin(t)**2+chi*(GK-r*r*mp.sin(t)**2),chi*LK,chi*NK)

def coeff(a,r,t,cut=True):
    def vals(x,y): return fields(a,x,y,cut)
    C,E,G,L,N=vals(r,t)
    B=mp.sqrt(C); gam=mp.sqrt(E*G)
    def gam_at(x,y):
        _,E,G,_,_=vals(x,y);return mp.sqrt(E*G)
    def B_at(x,y):return mp.sqrt(vals(x,y)[0])
    def H_at(x,y):
        C,E,G,_,_=vals(x,y)
        return (mp.diff(lambda X: vals(X,y)[1],x)/E+mp.diff(lambda X: vals(X,y)[2],x)/G)/(2*mp.sqrt(C))
    l1=mp.diff(lambda x: vals(x,t)[1],r)/(2*B*E)
    l2=mp.diff(lambda x: vals(x,t)[2],r)/(2*B*G)
    H=l1+l2
    Rg=-mp.diff(lambda y: mp.diff(lambda Y: vals(r,Y)[2],y)/gam_at(r,y),t)/gam
    lapB=mp.diff(lambda y: gam_at(r,y)/vals(r,y)[1]*mp.diff(lambda Y:B_at(r,Y),y),t)/gam
    E0=Rg-2*lapB/B-2*L*L/(G*C)
    E1=-l1*l1-l2*l2-H*H-2*mp.diff(lambda x:H_at(x,t),r)/B-2*N*N/(E*G)
    E2=-H/B
    def Jr(x):
        C,E,G,L,N=vals(x,t)
        return mp.sqrt(E*G/C)*L
    def Jt(y):
        C,E,G,L,N=vals(r,y)
        return mp.sqrt(C*E*G)*N/E
    jhat_coeff=(mp.diff(Jr,r)+mp.diff(Jt,t))/(B*gam*mp.sqrt(G)*8*pi)
    return E0,E1,E2,jhat_coeff,H

def profile(a,delta):
    rh,_=params(a); m0=rh/2; R0=rh+delta;w=delta/12;a0=d('.5');b0=d('.75')
    p=R0-w
    vin=mp.quad(lambda x:smooth(x)*(a0+(b0-a0)*x)**2*(b0-a0),[0,d('.5'),1])
    vout=mp.quad(lambda x:(1-smooth(x))*(p+w*x)**2*w,[0,d('.5'),1])
    total=vin+(p**3-b0**3)/3+vout
    rho0=m0/(4*pi*total)
    def eval(r):
        if r>=p:
            x=(r-p)/w
            rho=rho0*(1-smooth(x))
            if x>=1:return 1-rh/r,rh/(r*r),d(0),d(0)
            # direct tail quadrature avoids subtraction of near-equal masses
            tail=4*pi*rho0*mp.quad(lambda y:(1-smooth(y))*(p+w*y)**2*w,[x,(1+x)/2,1])
        elif r>=b0:
            rho=rho0;tail=4*pi*rho0*((p**3-r**3)/3+vout)
        else:raise ValueError
        m=m0-tail;mprime=4*pi*r*r*rho
        F=1-2*m/r;Fp=-2*mprime/r+2*m/(r*r)
        return F,Fp,rho,tail
    return R0,w,eval

def fmt(x):return mp.nstr(x,9)

def direct_ricci(a,r,t,F,Fp,Fpp):
    # Independent full coordinate Ricci contraction for local quadratic F,
    # use pointwise Taylor data; arbitrary smooth F validates formula.
    def metric(x,y):
        C,E,G,_,_=fields(a,x,y,False)
        FF=F+Fp*(x-r)+Fpp*(x-r)**2/2
        return mp.diag([C/FF,E,G])
    def comp(x,y,i,j):return metric(x,y)[i,j]
    # derivatives in regular polar chart away from axis
    def deriv(fun,x,y,k):
        if k==0:return mp.diff(lambda X:fun(X,y),x)
        if k==1:return mp.diff(lambda Y:fun(x,Y),y)
        return d(0)
    def christ(x,y,i,j,k):
        g=metric(x,y);gi=g**-1
        return sum(gi[i,l]*(deriv(lambda X,Y: comp(X,Y,l,k),x,y,j)+deriv(lambda X,Y:comp(X,Y,l,j),x,y,k)-deriv(lambda X,Y:comp(X,Y,j,k),x,y,l))/2 for l in range(3))
    Gm=metric(r,t)**-1
    Rc=mp.matrix(3,3)
    gam=[[[christ(r,t,i,j,k) for k in range(3)] for j in range(3)] for i in range(3)]
    for i in range(3):
        for j in range(3):
            Rc[i,j]=sum(deriv(lambda X,Y:christ(X,Y,k,i,j),r,t,k)-deriv(lambda X,Y:christ(X,Y,k,i,k),r,t,j)+sum(gam[k][k][l]*gam[l][i][j]-gam[k][j][l]*gam[l][i][k] for l in range(3)) for k in range(3))
    return sum(Gm[i,j]*Rc[i,j] for i in range(3) for j in range(3))

def main():
    a=d('.04');rp,rm=params(a)
    for r in [d('1.6'),rp-d('.02'),rp,rp+d('.02'),d('3.1')]:
        for t in [d('.2'),pi/2]:
            E0,E1,E2,jc,H=coeff(a,r,t,False)
            FK=1-rp/r;FKp=rp/r**2
            assert abs(E0+E1*FK+E2*FKp)<d('1e-57')
            assert abs(jc)<d('1e-57')
    print('PASS vacuum Hamiltonian/momentum coefficient identities below, at and above horizon (10 samples)')

    # direct Ricci check at tiny F and arbitrary enormous Fpp
    r=rp+d('.001');t=d('.7');F=d('1e-7');Fp=d('.17');Fpp=d('1e5')
    E0,E1,E2,jc,H=coeff(a,r,t,False)
    C,E,G,L,N=fields(a,r,t,False)
    K2=2*(L*L/C+F*N*N/E)/G
    R=direct_ricci(a,r,t,F,Fp,Fpp)
    err=abs((R-K2)-(E0+F*E1+Fp*E2))
    assert err<d('1e-49')
    print('PASS direct coordinate Ricci vs finite-F affine formula; F=1e-7, Fpp=1e5, residual',fmt(err))

    for a in [d('.01'),d('.04')]:
        for delta in [d('.1'),d('1e-3'),d('1e-8')]:
            rh,_=params(a);R,w,p=profile(a,delta)
            mine=d('10');maxj=d(0);maxres=d(0)
            for r in [d('1.1'),d('1.25'),d('1.4'),d('1.6'),R-w,R-w*d('.5'),R-w*d('.05'),R-w*d('.01')]:
                F,Fp,rho,tail=p(r)
                assert F>0 and rho>0
                for t in [d('.03'),pi/2]:
                    E0,E1,E2,jc,H=coeff(a,r,t,True)
                    if r>=d('1.5'):
                        DF=2*tail/r;DFp=-8*pi*r*rho-2*tail/r**2
                        e=(E1*DF+E2*DFp)/(16*pi)
                    else:e=(E0+F*E1+Fp*E2)/(16*pi)
                    j=abs(jc)*mp.sqrt(F)
                    # Exact j=0 in collar; do not divide arbitrary roundoff by infinitely flat rho
                    if r>=d('1.5'):
                        assert abs(jc)<d('1e-56');j=d(0)
                    mine=min(mine,e/rho);maxj=max(maxj,j/rho)
                    assert H>0 and e>j
            print('a',fmt(a),'delta',fmt(delta),'min e/rho',fmt(mine),'max |j|/rho',fmt(maxj),'PASS (16 samples)')
    a=d('.04');rh,rm=params(a)
    def integrand(r):
        D=(r-rh)*(r-rm)
        return mp.sqrt((r*r+a*a)**2-a*a*D)/D
    for delta in [d('1e-2'),d('1e-5'),d('1e-9')]:
        R=rh+delta
        # logarithmic substitution gives robust near-singular integral
        L=mp.quad(lambda y:integrand(rh+mp.exp(y))*mp.exp(y),[mp.log(delta),mp.log(3-rh)])
        print('gate at r=3, a=.04 delta',fmt(delta),'L',fmt(L))
    print('PASS finite samples only; no global future/no event-horizon assertion')
if __name__=='__main__': main()

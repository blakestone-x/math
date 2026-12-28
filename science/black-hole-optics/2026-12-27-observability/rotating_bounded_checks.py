"""Reproducible checks of checkpoint96 finite-throat profile.
Run from research root or archive with prior rotating_checks.py in sibling
new95/ or seventyfourth27/. Symbolic local identities + sampled numerical
falsification; not a PDE solver or interval-certified positivity threshold.
"""
import pathlib,sys
here=pathlib.Path(__file__).resolve().parent
for sibling in [here,here.parent/"new95",here.parent/"seventyfourth27"]:
    if (sibling/"rotating_checks.py").exists():
        sys.path.insert(0,str(sibling));break
import mpmath as mp
import rotating_checks as rc
import sympy as sp
mp.mp.dps=70
d=mp.mpf; pi=mp.pi

# Exact mixed momentum divergence for added rank-one component, generic fields.
r,t,phi=sp.symbols('r t phi',real=True)
F=sp.Function('F')(r); B=sp.Function('B')(r,t)
E=sp.Function('E')(r,t); G=sp.Function('G')(r,t)
q=sp.Function('q')(r,t)
h=sp.diag(B**2/F,E,G); hi=h.inv()
K=sp.diag(B*q/F**sp.Rational(3,2),0,0)
coords=[r,t,phi]; mixed=hi*K; k=sp.trace(mixed)
T=mixed-k*sp.eye(3)
Gamma=[[[sum(hi[i,l]*(sp.diff(h[l,m],coords[j])+sp.diff(h[l,j],coords[m])-sp.diff(h[j,m],coords[l]))/2 for l in range(3)) for m in range(3)] for j in range(3)] for i in range(3)]
J=[sp.simplify(sum(sp.diff(T[i,j],coords[i])+sum(Gamma[i][i][l]*T[l,j]-Gamma[l][i][j]*T[i,l] for l in range(3)) for i in range(3))) for j in range(3)]
H0=(sp.diff(E,r)/E+sp.diff(G,r)/G)/(2*B)
expected=[q*H0/sp.sqrt(F), -sp.diff(q,t)/(sp.sqrt(F)*B),0]
assert all(sp.simplify(J[i]-expected[i])==0 for i in range(3))
assert sp.simplify(k**2-sp.trace(mixed*mixed))==0
print('PASS symbolic radial rank-one Hamiltonian cancellation and momentum divergence incl angular q')

def kfields(M,a,r,t):
    rp=M+mp.sqrt(M*M-a*a); rm=a*a/rp
    S=r*r+a*a*mp.cos(t)**2
    D=(r-rp)*(r-rm)
    A=(r*r+a*a)**2-a*a*D*mp.sin(t)**2
    C=S/(r*(r-rm)); G=A/S*mp.sin(t)**2
    nt=mp.sqrt(S*r*(r-rm)/A)
    Ar=4*r*(r*r+a*a)-2*a*a*(r-M)*mp.sin(t)**2
    br=-2*M*a/A+2*M*a*r*Ar/(A*A)
    L=G*br/(2*nt)
    N=G*(-4*M*a**3*r*r*(r-rm)*mp.sin(t)*mp.cos(t)/(A*A))/(2*nt)
    return C,S,G,L,N,mp.sqrt(A)

def fields_all(a,r,t,cut=True):
    rh,rm=rc.params(a); beta=a/rh
    r1=rh/5;r2=rh/3;eps=(rh-rm)/100
    if r>=rh-eps:return kfields(1,a,r,t)[:5]
    b=beta*rc.smooth((r-r1)/(r2-r1))
    C,E,G,L,N,P=kfields((1+b*b)/2,b,1,t)
    E*=r*r;G*=r*r;N*=r;P*=r*r
    if r<=rh-2*eps:return C,E,G,L,N
    Ck,Ek,Gk,Lk,Nk,Pk=kfields(1,a,r,t)
    chi=rc.smooth((r-(rh-2*eps))/eps)
    C=(1-chi)*C+chi*Ck; E=(1-chi)*E+chi*Ek
    L=(1-chi)*L+chi*Lk; N=(1-chi)*N+chi*Nk
    P=(1-chi)*P+chi*Pk; G=P*P*mp.sin(t)**2/E
    return C,E,G,L,N
rc.fields=fields_all

def p(x):
    return 2*rc.smooth((x+1)/2)-1

def sat(z,kappa):
    if z<=kappa/3:return z
    if z>=2*kappa/3:return kappa
    chi=rc.smooth(3*z/kappa-1)
    return (1-chi)*z+chi*kappa

def FD(s,s0,kappa):
    # return F, derivative wrt s, D by accurate tail evaluation
    if s>=s0:return s,d(1),d(0)
    if s<=-s0:
        F=sat(-s,kappa)
        return F,-mp.diff(lambda z:sat(z,kappa),-s),F-s
    x=s/s0
    D=s0*mp.quad(lambda y:1-p(y),[x,(1+x)/2,1])
    return s+D,p(x),D

for a in map(d,['0','.6','.9','.99','.999']):
    rh,rm=rc.params(a);eps=(rh-rm)/100;r1=rh/5;r2=rh/3
    # Small fixed profile floor. Not optimized, not a certified spin threshold.
    kap=d('1e-13')
    ratios=[]; mins=[]; cang=d(0)
    for rr in [r1,(r1+r2)/2,r2,(r2+rh)/2,rh-2*eps,rh-d('1.5')*eps,rh-eps]:
        for tt in [d('.04'),d('.6'),pi/2]:
            E0,E1,E2,jc,H=rc.coeff(a,rr,tt)
            e=(E0+kap*E1)/(16*pi); j=abs(jc)*mp.sqrt(kap)
            assert H>0 and e>j and e>0
            mins.append(e);ratios.append(j/e)
    # Use four decreasing deltas, several points in saturation and rounded cusp.
    for delta in [kap*d('.01'),kap*d('1e-4'),kap*d('1e-7'),kap*d('1e-10')]:
        s0=delta/(rh+delta)
        for s in [-kap,-kap/2,-kap/3,-2*s0,-s0,-s0/2,d(0),s0/2,s0*d('.98')]:
            F,Fs,D=FD(s,s0,kap)
            rr=rh/(1-s); sp_r=rh/(rr*rr);Dp=(Fs-1)*sp_r
            assert F>0
            for tt in [d('.04'),d('.6'),pi/2]:
                E0,E1,E2,jc,H=rc.coeff(a,rr,tt)
                e=(E1*D+E2*Dp)/(16*pi)
                assert H>0 and e>0 and abs(jc)<d('1e-60')
                mins.append(e)
                if -kap/3<=s<s0:
                    assert D/(-Dp) < 10*rh*F
                    Ader=mp.diff(lambda y:rc.coeff(a,rr,y)[1]*mp.sqrt(rc.fields(a,rr,y)[0])/rc.coeff(a,rr,y)[4],tt)
                    C,E,G,L,N=rc.fields(a,rr,tt)
                    # j_perp/(e sqrt F) with u=1: q_A=(D/2) Ader
                    cang=max(cang,abs(D*Ader)/(16*pi*mp.sqrt(C*E)*F*e))
        # actual radial coordinate length estimate restricted rounded outer collar, without B.
        ell=mp.quad(lambda s:(rh/(1-s)**2)/mp.sqrt(sat(-s,kap)),[-kap,-2*kap/3,-kap/3,-s0])
        # Scaled midpoint quadrature (not certified), with separately bounded rounded interval.
        c_p=mp.quad(lambda y:1-p(y),[0,d('.5'),1])
        ell+=2*mp.sqrt(s0/c_p)*rh/(1-s0)**2
        assert ell<10*rh*mp.sqrt(kap)
        print('a=',rc.fmt(a),'delta=',rc.fmt(delta),'near-collar radial length estimate (B omitted)=',rc.fmt(ell))
    print('  max path j/e=',rc.fmt(max(ratios)),'max sampled angular boost coefficient=',rc.fmt(cang),'all energy/positive F checks PASS')
print('PASS finite sampled near-horizon proper-length bounds and energy/boost identities; not a PDE/stability test.')
# Exact anisotropic support and Q lower bound for fully outgoing small-spin option.
x=sp.symbols('F',positive=True)
vmax=1-sp.Rational(3,16)*x
vmin=1-sp.Rational(5,16)*x
margin=sp.factor(1-(vmax**2+x/16))
assert sp.simplify(margin-x*(sp.Rational(80,256)-sp.Rational(9,256)*x))==0
assert sp.simplify(1-vmin**2-(sp.Rational(5,8)*x))==-sp.Rational(25,256)*x*x
print('PASS exact small-spin kernel: 1-|v|²≥71F/256>0 and F/(1-v_rad²)≥8/5')

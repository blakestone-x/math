"""Symbolic consistency checks for the boundary identity and the transport field."""
import sympy as s
J,K,z,Jr,Kr,zr=s.symbols('J K z Jr Kr zr')
def dr(f):
    return s.diff(f,J)*Jr + s.diff(f,K)*Kr + s.diff(f,z)*zr
V=z/(1-z)
u=J*(z-z**2/2)
assert s.cancel(Kr*(u-J*V)-K*V*dr(u)+dr(K*J*z*z/2)
                +(K*Jr+2*J*Kr)*z*z/(2*(1-z)))==0
assert s.cancel(s.diff(K*J*z,z)/s.diff(u,z)-K/(1-z))==0
r,w,L,A,mur,lr,lt=s.symbols('r w L A mur lr lt')
gamma=s.sqrt(1+w*w+L/r**2)
rdot=A*w/gamma
wdot=A*(L/(r**3*gamma)-mur*gamma)-lt*w
div=s.diff(rdot,r)+(mur-lr)*rdot+s.diff(wdot,w)
assert s.cancel(div+lt+lr*rdot)==0
assert s.cancel((K*Jr+2*J*Kr).subs({Jr:J*(1/r-2*lr),Kr:K*(mur+lr)})
                - K*J/r*(1+2*r*mur))==0
print('Exact field identity, boundary derivative, phase divergence and field coefficient passed.')

# Section 9. Recheck the defect flux for each ray direction and the
# Maxwell characteristic split with independent spatial jets.
mr,m0r,j,rho,rho0=s.symbols('mr m0r j rho rho0')
P,Q,Pr,Qr,Ar,k,B,phi=s.symbols('P Q Pr Qr Ar k B phi')
Ps=Ar*Q+A*Qr-k*B*phi/r**2
Qs=Ar*P+A*Pr
mur0,fr,fw=s.symbols('mur0 fr fw')
static_fr=-(L/(r**3*gamma)-mur0*gamma)*gamma*fw/w
assert s.cancel((rdot*fr+wdot*fw).subs(fr,static_fr)
                - (-A*(mur-mur0)*gamma-lt*w)*fw)==0
for eps in [+1,-1]:
    assert s.expand(Ps+eps*Qs-eps*(Ar*(P+eps*Q)+A*(Pr+eps*Qr))+k*B*phi/r**2)==0
    signed=-4*s.pi*r**2*A*j+eps*A*(mr-m0r)
    assert s.cancel(signed.subs({mr:4*s.pi*r**2*rho,m0r:4*s.pi*r**2*rho0})
                    -eps*4*s.pi*r**2*A*(rho-rho0-eps*j))==0
    assert s.cancel(2*(gamma-eps*w)-(gamma-w*w/gamma)-(gamma-eps*w)**2/gamma)==0
print('Deficit source, Maxwell characteristic split, signed null flux and momentum inequality passed.')

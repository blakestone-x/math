"""Independent symbolic Kerr horizon reflection and null-focusing margin checks.
Requires sympy + mpmath; no prior project files, no PDE integration.
"""
import sympy as S
import mpmath as mp

# Check factored Kerr E0 at r_h=1 (length normalization), b=a/r_h.
# Kerr mass=(1+b²)/2 and r_-=b²; convert by homogeneity to M=1 if desired.
b,z = S.symbols("b z", real=True)
P = 1+b*b
E = 1+b*b*z*z
A = P**2
Ar = 4*P-b*b*(1-b*b)*(1-z*z)
G = P**2*(1-z*z)/E
B2 = E/(1-b*b)
Bratio = S.diff(B2,z)/(2*B2)
n2 = E*(1-b*b)/A
shift_r = -P*b/A+P*b*Ar/A**2
Rgamma = -S.diff(G,z,2)/P**2
lap_B_over_B = S.diff((1-z*z)/E,z)*Bratio+(1-z*z)/E*(S.diff(Bratio,z)+Bratio**2)
Ksq2 = G*shift_r**2/(2*n2*B2)
E0=S.factor(Rgamma-2*lap_B_over_B-Ksq2)
assert S.factor(E0-Ar/(2*B2*A))==0
print('PASS all-spin symbolic E0=s\'H0/B at r_h=1')
print('E0 =', E0)

# Mirror: r_h=1 => r''(0)=-1/2; s'=1. Work with positive symbols H0,B.
H0,B,lam=S.symbols("H0 B lam",positive=True)
D=H0/2
E2=-H0/B
rho=S.factor((H0/B-E2)/(16*S.pi))
assert S.simplify(8*S.pi*B*rho-2*D)==0
theta_plus_x=-D
theta_minus_x=D
theta_plus_t=-8*S.pi*B*rho*(1+lam)-theta_plus_x
theta_minus_t=-8*S.pi*B*rho*(1+lam)+theta_minus_x
assert S.simplify(theta_plus_t+D*(1+2*lam))==0
assert S.simplify(theta_minus_t+D*(1+2*lam))==0
print('PASS mirrored density 8πBe=2D, and both future time derivatives =-D(1+2λ)')

# Check a constructive choice beta centered between 1/(1+2lambda) and 1.
beta=S.factor((1+1/(1+2*lam))/2)
epsilon=S.factor((1/beta-1)/2)
c=S.factor(1-(1+epsilon)*beta)
coef_plus=S.factor(1-beta*(1+2*lam))
coef_minus=S.factor(-1-beta*(1+2*lam))
assert S.simplify(coef_plus+lam)==0
assert S.simplify(coef_minus+2+lam)==0
assert S.simplify(c-lam/(2*(2*lam+1)))==0
print('PASS exact beta,epsilon choice: theta+/dD =',coef_plus,
      'theta-/dD =',coef_minus,'cone margin =',c)

# Sample smooth normalized isotropic bump with support |v|<1/4.
mp.mp.dps=40
R=mp.mpf('0.25')
def bump(r):
    return mp.exp(-1/(1-(r/R)**2)) if r<R else mp.mpf(0)
lval=mp.quad(lambda r:r**4*bump(r),[0,R/2,R])/(3*mp.quad(lambda r:r**2*bump(r),[0,R/2,R]))
bval=(1+1/(1+2*lval))/2
eps=(1/bval-1)/2
cv=1-(1+eps)*bval
assert lval>0 and 0<bval<1 and cv>0
print('smooth isotropic example λ=',mp.nstr(lval,14),'beta=',mp.nstr(bval,14),'cone margin=',mp.nstr(cv,14))
print('No pressure / zero λ => strict time-cone margin disappears, as claimed.')

# Verify pointwise positive sampled geometric slope at near-extremal spins.
for spin in ['0','.75','.99','.999','.999999']:
    a=mp.mpf(spin); rh=1+mp.sqrt(1-a*a); rm=1-mp.sqrt(1-a*a)
    dmin=mp.inf
    for theta in [0,mp.pi/7,mp.pi/2,6*mp.pi/7,mp.pi]:
        Sigma=rh*rh+a*a*mp.cos(theta)**2
        AA=(rh*rh+a*a)**2
        AR=4*rh*(rh*rh+a*a)-2*a*a*(rh-1)*mp.sin(theta)**2
        BB=mp.sqrt(Sigma/(rh*(rh-rm)))
        DD=AR/(4*rh*BB*AA)
        assert DD>0
        dmin=min(dmin,DD)
    print('a/M=',spin,'min sampled D=',mp.nstr(dmin,11))
print('PASS numerical slope samples; no certification near extremality or PDE evolution.')

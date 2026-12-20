"""Numerical diagnostics for two-poles.md, using NumPy, SciPy and mpmath.
No finite-device interval certificate is intended.
"""
import numpy as np
from scipy.integrate import solve_ivp
from scipy.optimize import root
from scipy.special import expit
import mpmath as mp


r = -4
c = np.pi**2/3
H = r*r+c
m, s = 1+c, 2*c-r*(1+c)
t1 = 7*np.pi**4/15+c-4*c*r+r*r*m
l0 = -(c*m+2*c*r)/H
ell = .45*l0
n = m+ell
theta = .4
sigma = np.sqrt(1+3*theta)
rho = (expit(-r)-expit(-sigma*r))/(expit(-sigma*r/2)-expit(-sigma*r))
mass = np.array([[H,0,0],[0,1,-r],[0,-r,H]])
mat0 = np.array([[-H-t1,s,t1],[s,-n,-s],[t1,-s,-t1]])
M0 = np.linalg.solve(mass, mat0)
_,a,b,d = np.poly(M0)
u,v = 1/H,(ell-l0)/c
K0 = max(np.roots([u*v,u*b+a*v,a*b-d]))
A = a+u*K0
w = np.sqrt(d/A)
driver = K0*np.linalg.solve(mass, [-1,0,1])
for K in (0,1,K0,1.01*K0):
    M = M0+np.outer(driver, [K/K0,0,0])
    assert np.allclose(np.poly(M),[1,a+u*K,b+v*K,d],atol=1e-9,rtol=1e-10)
M = M0+np.outer(driver, [1,0,0])
vals,V = np.linalg.eig(M)
i = vals.imag.argmax()
assert abs(vals[i]-1j*w) < 1e-9
q = V[:,i]/V[0,i]
left = np.linalg.inv(V)[i]*V[0,i]
projection = left@driver
r20 = np.linalg.solve(2j*w*np.eye(3)-M, driver)[0]
r11 = np.linalg.solve(-M, driver)[0]
cubic = projection*(.5+.5*r20+r11)


def P0(x):
    return ((x+a)*x+b)*x+d


z = 1j*w
analytic = P0(z)/(2*z*(A+z))*P0(2*z)/(-6*w*w*(A+2*z))
assert abs(cubic-analytic) < 1e-9
assert cubic.real < 0 and projection.real > 0
print(f"r={r} ell={ell:.9f} ell0={l0:.9f} rho={rho:.9f}")
print(f"K*={K0:.9f} omega={w:.9f} cubic={cubic:.9f}")
K = K0*1.01
amplitude = 2*np.sqrt(-.01*projection.real/cubic.real)
guess = np.r_[amplitude*q[1:].imag, 2*np.pi/w]


def field(y):
    return M0@y-driver*np.expm1(-y[0])*K/K0


def signal(state):
    y,x,z = state
    return rho*(r*field(state)[0]+n*x+s*(z-y)+r*y)-theta*r*y


def shoot(q):
    X,Z,T = q
    x0 = np.array([0.,X,Z])
    out = solve_ivp(lambda _,y: field(y), (0,T), x0, method='Radau',
                    atol=3e-12, rtol=3e-11)
    assert out.success
    return out.y[:,-1]-x0


cycle = root(shoot, guess, tol=1e-9)
assert cycle.success and np.max(abs(cycle.fun)) < 1e-7
X,Z,T = cycle.x


def variation(_, state):
    y = state[:3]
    linear = M0+np.outer(driver, [1.01*np.exp(-y[0]),0,0])
    return np.r_[field(y), (linear@state[3:].reshape(3,3)).ravel()]


out = solve_ivp(variation, (0,T), np.r_[0.,X,Z,np.eye(3).ravel()],
                method='Radau', t_eval=np.linspace(0,T,513),
                atol=1e-11, rtol=1e-10)
assert out.success
floquet = sorted(abs(np.linalg.eigvals(out.y[3:,-1].reshape(3,3))))
span = np.ptp([signal(x) for x in out.y[:3].T])
assert floquet[1] < .9999 and abs(floquet[2]-1) < 1e-6 and span > .0001
print(f"K={K:.9f} period={T:.7f} Floquet",
      *(f"{x:.7f}" for x in floquet), f"signal span={span:.7f}")


def spectral(Q):
    # Ports ordered A, B, H, C. The two lead potentials vanish.
    # Use Q of arbitrary exponent, splitting detunings before adding centers.
    mp.mp.dps = 70
    Q = mp.mpf(Q)
    h = mp.mpf('.01')
    z = Q**mp.mpf('.25')
    gamma = 1/z**2
    f = r-Q
    ell_m = mp.mpf(ell)
    t = -s*z/n
    L2 = 3*c/(2*sigma**2)
    qB = (s*t+t1*z+K)/L2
    pa,pb = theta+qB/Q,theta-qB/(gamma*Q)
    assert 0 < pa < 1 and 0 < pb < 1
    I = mp.eye(4)

    def star(weights,delta):
        vec = [sum(weights)/delta]+weights
        v = mp.matrix([mp.sqrt((1+delta)*x/2) for x in vec])
        return v*v.T

    g = mp.exp(r)/(1+mp.exp(r))**2
    R = star([ell_m/g,rho/h**2,(1-rho)/h**2],1/Q**2)
    F = star([K*mp.exp(-f)/Q**2,0,0],mp.mpf('.01'))
    rootlam = mp.pi*f**2/F[0,1]
    lam = rootlam**2
    B = mp.matrix(4)
    for i,j,v in [(0,1,-1),(0,2,mp.sqrt(pa)),(0,3,mp.sqrt(1-pa)),
                  (1,2,mp.sqrt(gamma*pb)),(1,3,mp.sqrt(gamma*(1-pb)))]:
        B[i,j] = B[j,i] = v
    C = (lam/(2*mp.pi*f))*F+(rootlam/2)*B

    def S(dr,df):
        M = C+lam/(2*mp.pi)*(R/dr+F/df)
        return (I-M*1j)*(I+M*1j)**-1

    central = mp.mpf(0)
    for x in (-6,-3,-1,0,1,3,6):
        response = S(x-r,x-f)
        for i in range(4):
            for j in range(i+1,4):
                target = (x+1)**2 if (i,j)==(0,1) else B[i,j]**2
                central = max(central,abs(abs(response[i,j])**2/lam-target))
    assert central*Q < 1000
    # Relative to the isolated peak, all intended star edges agree.
    errors = []
    for p,matrix in enumerate([R,F]):
        trace = sum(matrix[i,i] for i in range(4))
        width = lam*trace/(2*mp.pi)
        err = mp.mpf(0)
        for k in (-100,-1,1,100):
            detune = width*k
            response = S(detune,Q+detune) if p==0 else S(detune-Q,detune)
            assert mp.norm(response.H*response-I) < mp.mpf('1e-60')
            for i in range(1,4):
                peak = 4*(matrix[0,i]/trace)**2
                if peak:
                    err = max(err,abs(abs(response[0,i])**2*(1+k*k)/peak-1))
        assert err < mp.mpf('1e-55')
        errors.append(err)
    print(f"Q={float(Q):.0e} central error={float(central):.7g} "
          "pin and far relative errors <1e-55")


for power in (10,12,14):
    spectral(10**power)

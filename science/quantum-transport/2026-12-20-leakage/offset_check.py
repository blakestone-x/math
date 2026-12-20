"""High-precision companion to the NumPy real-axis test. Requires mpmath.
Computes the chain and the extra Lorentzian by independent pole sums.
"""
from mpmath import mp
mp.dps = 60
q = mp.mpf
pi = mp.pi
c = pi*pi/3
tau = 1j/(2*pi)
h = q(1)/4
B = 10*pi*h/7
D = 32*pi*h**3/7
z0 = q('.5')


def psi(x):
    return mp.digamma(x)


def transform(z, u, T):
    return psi(z0+tau*(u+z/T))+mp.log(T)


def profile(j, z):
    qp = 2*z*(z**4-4*z*z+16)+(z*z+1)*(4*z**3-8*z)
    return 4*((z+j)**2+1)/qp


chain = []
for j, u, T in ((-1, 4, 2), (1, -8, 1)):
    for root in [-mp.j, mp.sqrt(3)-mp.j, -mp.sqrt(3)-mp.j]:
        z, residue = h*root, h*profile(j, root)
        chain.append((z, residue, transform(z, u, T), -u*T))
m = z0+mp.fsum(2*mp.re(r*f) for _,r,f,_ in chain)/B
A = mp.fsum(2*mp.re(r*z*f) for z,r,f,_ in chain)
lead = transform(-mp.j, -8, 1)
NL = pi/2-mp.im(lead)
KL = mp.log(2*pi)+mp.re(lead)


def run(eta):
    b = (B*m+eta*NL)/(B+pi*eta)
    u0 = mp.log((1-b)/b)
    r0 = c+u0*u0
    U = z0+tau*u0
    k = mp.log(2*pi)+mp.re(psi(U))
    kp = mp.re(tau*mp.psi(1, U))
    H = (B+pi*eta)*b*(1-b)
    L = mp.exp(A/eta+KL-k)
    J = (D/eta-pi)*b*(1-b)-eta*kp**2/H
    W = eta*u0*u0/(H*r0*r0)
    poles = chain+[(-mp.j, eta*mp.j/2, lead, 8)]

    def flux(u, t):
        T = mp.exp(t)
        n, e = q(0), q(0)
        for z, r, fixed, potential in poles:
            f = fixed-transform(z, u, T)
            n += 2*mp.re(r*f)
            e += 2*mp.re(r*(potential+u*T+z*f))
        return n, e

    # Start at the uncorrected scale, without the proposed additive offsets.
    u, t = mp.findroot(flux, (u0, mp.log(L)), tol=q('1e-45'))
    assert max(abs(x) for x in flux(u, t)) < q('1e-43')
    T = mp.exp(t)
    G = mp.matrix([[-T, -u*T], [u*T*T, (c+u*u)*T*T]])
    P = mp.matrix(2)
    for z, r, _, _ in poles:
        g = tau*mp.psi(1, z0+tau*(u+z/T))
        for i, (Df, Dmu) in enumerate(((g, -T), (1-z*g/T, -u*T))):
            P[0, i] += 2*mp.re(r*Df)
            P[1, i] += 2*mp.re(r*(Dmu+z*Df))
    eigen = mp.eig(G**-1*P, left=False, right=False)
    assert all(abs(mp.im(e)) < q('1e-48') and mp.re(e) > 0 for e in eigen)
    gamma = min(mp.re(e) for e in eigen)
    Z = mp.sqrt(eta/(r0*gamma))
    e1, e2 = T-L-J, Z-L-(J+W)/2
    return eta, T, gamma, L, J, W, e1, e2, -2*L*e1/J**2, -8*L*e2/J**2


if __name__ == '__main__':
    print('eta  T  gamma  L  J  W  T-L-J  Z-L-(J+W)/2  normalized_T_error  normalized_Z_error')
    for v in ['.03', '.02', '.015', '.01', '.008', '.006', '.005', '.004', '.003']:
        print(' '.join(mp.nstr(x, 14) for x in run(q(v))))

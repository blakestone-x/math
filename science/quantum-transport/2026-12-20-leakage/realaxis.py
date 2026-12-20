"""Direct real-axis check of the width-1/4 chain. Requires Python 3 and NumPy.
All probe, lead and leakage moments are integrated as occupation differences.
No pole expansion or analytic Fermi integrals are used in the balance law.
"""
import numpy as np
from numpy.polynomial.legendre import leggauss

R = np.longdouble
c = np.arccos(R(-1))**2 / 3
h = R(1) / 4
np.seterr(under='ignore', divide='raise', invalid='raise', over='raise')


def logistic(a):
    q = np.exp(-abs(a))
    return np.where(a >= 0, q, 1) / (1 + q)


def grid(limit, panels, order):
    # Split at log x = 0 for the subtracted kernel k.
    t, w = (a.astype(R) for a in leggauss(order))
    # Refine the Gauss nodes and weights in the chosen working precision.
    for _ in range(4):
        u, v = np.ones_like(t), t
        for k in range(2, order + 1):
            u, v = v, ((2*k-1)*t*v-(k-1)*u) / k
        d = order*(u-t*v) / (1-t*t)
        t = t-v/d
    w = 2/((1-t*t)*d*d)
    a = np.arange(-limit*panels, limit*panels, dtype=R)
    z = ((a[:, None]+(t+1)/2)/panels).ravel()
    dz = np.tile(w/(2*panels), len(a))
    return np.exp(z), dz


def chain(x):
    y = x/h
    q = (y*y+1)*((y*y-2)**2+12)
    return 4*((y-1)**2+1)/q, 4*((y+1)**2+1)/q


def solve(A, b):
    (a, d), (e, f) = A
    r, s = b
    return np.array([r*f-d*s, a*s-e*r])/(a*f-d*e)


class Model:
    def __init__(self, limit, panels, order):
        x, dz = grid(limit, panels, order)
        dx = x*dz
        # For x<0 integrate holes, avoiding subtraction of nearly filled states.
        # f(tau-x) = 1 - F(-u + x/T).
        xm, xp = chain(x)
        p = xm+xp
        fL = logistic(x-8)
        hL = logistic(x+8)
        source_plus = xm*logistic(4+x/2)+xp*fL
        source_hole = xp*logistic(-4+x/2)+xm*hL
        self.x, self.dx = x, dx
        self.p, self.fp, self.fm = p, source_plus, source_hole
        self.L, self.H = fL, hL
        B = 2*np.sum(p*dx)
        D = 2*np.sum(x*x*p*dx)
        m = np.sum((source_plus+p-source_hole)*dx)/B
        A = np.sum(x*(source_plus+source_hole-p)*dx)
        alpha = np.log((1-m)/m)
        C = m*(1-m)*D
        kx = logistic(alpha+x)+logistic(-alpha+x)
        small = x < 1
        kx[small] = -np.sinh(x[small])/(np.cosh(x[small])+np.cosh(alpha))
        KL = np.sum(x*(fL+hL)*dx/(1+x*x))
        k = np.sum(kx*dz)
        self.m, self.alpha, self.C, self.A = m, alpha, C, A
        self.KL, self.k, self.r2 = KL, k, 1/(alpha*alpha+c)
        self.summary = B, D, m, alpha, A, C, KL, k

    def predict(self, eta, beta):
        def eq(t):
            return (self.A+self.C*np.exp(-t)
                    +eta*(self.KL-self.k-t)-beta*np.exp(2*t)/(2*self.r2))
        a, b = R(-4), R(32)
        assert eq(a) > 0 > eq(b)
        for _ in range(80):
            t = (a+b)/2
            if eq(t) > 0:
                a = t
            else:
                b = t
        M = np.exp(t)
        return M, self.r2/M**2*(self.C/M+eta)+beta

    def run(self, eta, beta):
        M, rate = self.predict(eta, beta)
        x, dx = self.x, self.dx
        leak = eta/(1+x*x)+beta
        reach = (self.p+leak)*dx

        def flux(z, derivative=False):
            u, t = z
            a = x*np.exp(-t)
            f, g = logistic(u+a), logistic(-u+a)
            plus = self.fp-self.p*f+leak*(self.L-f)
            minus = self.p*g-self.fm+leak*(g-self.H)
            I = np.array([np.sum(dx*(plus+minus)), np.sum(x*dx*(plus-minus))])
            if not derivative:
                return I
            P = reach*f*(1-f)
            Q = reach*g*(1-g)
            J = np.array([[np.sum(P+Q), np.sum(a*(Q-P))],
                          [np.sum(x*(P-Q)), -np.sum(x*a*(P+Q))]])
            return I, J

        # Use a common log-temperature bracket for every leakage setting.
        # The solver does not use the asymptotic prediction.
        def charge(t, guess):
            u = guess
            for _ in range(20):
                b, J = flux([u, t], True)
                if abs(b[0]) < R('3e-16')*max(1,J[0,0]):
                    return u, b[1]
                u -= b[0]/J[0, 0]
            raise ArithmeticError('particle solve')
        low, high = R(-2), R(30)
        assert charge(low, R(0))[1] > 0 > charge(high, R(0))[1]
        u = R(0)
        for _ in range(10):
            t = (low+high)/2
            u, y = charge(t, u)
            if y > 0:
                low = t
            else:
                high = t
        z = np.array([u, t])
        for _ in range(12):
            b, J = flux(z, True)
            dz = solve(J, b)
            z -= dz
            if np.max(abs(dz)) < R('1e-15'):
                break
        b, J = flux(z, True)
        assert np.max(abs(b)) < R('1e-13')
        u, t = z
        T = np.exp(t)

        def slow(D):
            # Inventory derivatives for (-uT, (u^2+c)T^2/2), row scaled.
            G = [[-1, -u], [u, u*u+c]]
            A = np.array([solve(G, column/[T, T*T]) for column in D.T]).T
            s = -A.trace()
            d = A[0, 0]*A[1, 1]-A[0, 1]*A[1, 0]
            assert s > 0 and d > 0 and s*s > 4*d
            return 2*d/(s+np.sqrt(s*s-4*d))
        gamma = slow(J)
        # Check the differentiated net flux against a centered stencil.
        e = R('0.0005')
        D = np.array([(flux(z-2*v)-8*flux(z-v)+8*flux(z+v)-flux(z+2*v))/(12*e)
                      for v in e*np.eye(2, dtype=R)]).T
        diff = abs(slow(D)/gamma-1)
        assert diff < R('2e-9')
        return np.array([eta, beta, M, T, T/M, rate, gamma, gamma/rate,
                         u, np.max(abs(b)), diff])

    def rows(self):
        for e in [R('.01'), R('.005')]:
            M0 = np.exp(self.A/e+self.KL-self.k)
            for eta, beta in [(e,0), (0,e), (e/2,e/2), (e,e),
                              (e,2*self.r2*e/M0**2)]:
                yield self.run(eta, beta)


if __name__ == '__main__':
    first = Model(44, 2, 12)
    second = Model(52, 3, 18)
    coarse, fine = np.array(list(first.rows())), np.array(list(second.rows()))
    diff = np.max(abs(coarse[:, 2:8]/fine[:, 2:8]-1))
    assert diff < 2e-10
    for k, v in zip(('B','D','m','alpha','A','C','K_L','k(alpha)'), second.summary):
        print('%-10s %.15g' % (k, v))
    print('eta          beta          M             T             T/M         '
          'rate_pred      rate          ratio       u')
    for row in fine:
        print('%-12.5g %-13.6g %-13.8g %-13.8g %-11.8g %-14.8g %-13.8g %-11.8g %.8g'
              % tuple(row[:9]))
    print('max relative shift between grids %.3g' % diff)
    print('max absolute balance residual %.3g' % np.max(fine[:, 9]))
    print('max relative rate shift using difference stencil %.3g' % np.max(fine[:, 10]))

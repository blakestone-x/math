"""Independent numerical diagnostic of the coefficients in eq:depthheights.

Not a proof. Tests only the inverse-branch analysis. The initial graph is
identically zero and the initial time chart is log(z/xi), so these have
the required limiting values and derivatives. The mean is not sent through
the incoming or outgoing bottleneck in this experiment.

Run with python3 check-depth.py (mpmath).
"""
import mpmath as mp


def run(digits, max_depth):
    last = 2*max_depth + 5
    mp.mp.dps = (2*last + 6)*(digits + 1) + 30
    m = mp.mpf(10)**digits
    xi = (-1 + 1j*mp.sqrt(3))/2
    def A(z):
        t = z/(1 + z)
        return (t + t**4)/2
    def derivative(z):
        t = z/(1 + z)
        return (1 + 4*t**3)/(2*(1 + z)**2)
    zeta = mp.findroot(lambda z: A(z) + 1/m, xi, df=derivative,
                        solver='newton', verify=False)
    slope = m*abs(derivative(zeta))*abs(2*zeta.imag)
    r = 2/(mp.sqrt(slope**2 + 4) + slope)
    def solve(j):
        # Solve the entire finite itinerary in a single tridiagonal system.
        n = 2*j+1
        z = [xi if i%2 == 0 else mp.conj(xi) for i in range(n)]
        for step in range(20):
            b, f = [], []
            for i in range(n):
                prev = z[i-1] if i else 0
                next_z = z[i+1] if i+1 < n else -1
                gap = z[i] - prev
                adv = m*A(z[i])
                residual = next_z-z[i]-adv*gap
                diag = 1+adv+m*derivative(z[i])*gap
                if i:
                    ratio = adv/b[-1]
                    diag -= ratio
                    residual += ratio*f[-1]
                b.append(diag)
                f.append(residual)
            delta = mp.mpc(0)
            largest = 0
            for i in range(n-1,-1,-1):
                delta = (f[i]+delta)/b[i]
                largest = max(largest, abs(delta))
                z[i] += delta
            if largest < 100*mp.eps:
                return mp.log(z[0]/xi)
        raise RuntimeError('Newton iteration did not converge')
    t_inf = solve(last)
    t = [solve(j) for j in range(max_depth+2)]
    slope0 = 1/(m*abs(derivative(xi)*xi**2))
    print('m = 10^%d, dps = %d' % (digits, mp.mp.dps))
    print('j      estimate           predicted          scaled discrepancy')
    for j in range(max_depth+1):
        pred = (7+10*j)/(3*mp.sqrt(3))
        val = mp.im(t[j]-t_inf-(t[j+1]-t_inf)/r**2)
        obs = val*m/(slope0*r**(4*j))
        print('%d      %-19s%-19s%s' % (j, mp.nstr(obs, 12),
                                          mp.nstr(pred, 12),
                                          mp.nstr(m*(obs-pred)/(j+1), 8)))


if __name__ == '__main__':
    for d in [3, 6, 9]:
        run(d, 5)

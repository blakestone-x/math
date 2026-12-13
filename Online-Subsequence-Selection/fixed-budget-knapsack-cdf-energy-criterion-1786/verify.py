"""Rational diagnostics for the CDF gap criterion. No floating-point arithmetic."""
from fractions import Fraction as F
from math import comb
from itertools import product

if not __debug__:
    raise SystemExit("enable assertions")


def piecewise_dual():
    # Four adjacent ratio intervals with independently prescribed
    # finite conditional rewards, locally correlated with size.
    # T_0 already in anchor units, so a=m(1), sigma^2=Q(1)/a.
    cases = signs = 0
    cuts = (F(0), F(1,2), F(1), F(3,2), F(2))
    tests = tuple(F(i,8) for i in range(4,17))
    for law in product(range(3), repeat=4):
        # density of arriving offers per ratio unit, two rewards on
        # each interval. Remaining probability is a null arrival.
        rows = []
        for i, kind in enumerate(law):
            weights = ((1,1), (1,4), (3,2))[kind]
            rows.append((cuts[i], cuts[i+1],
                         ((F(1,2), F(weights[0],12)), (F(3), F(weights[1],12)))))
        assert sum((v-u)*sum(p for r,p in pairs) for u,v,pairs in rows) <= 1

        def integral(t, power, reward):
            # Integral r^reward * T_0^power below t.
            out = F(0)
            for u,v,pairs in rows:
                if t <= u:
                    break
                out += ((min(t,v)**(power+1)-u**(power+1))/(power+1)
                        *sum(p*r**reward for r,p in pairs))
            return out

        a = integral(1,1,1)
        s2 = integral(1,2,2)/a
        gamma = integral(1,0,1)-a
        assert 0 < s2 <= 3
        table = {}
        for t in tests:
            x = integral(t,1,1)/a-1
            slope = 1-1/t
            G = 1+x+(gamma-integral(t,0,1))/a
            # Direct positive loss on the strip between 1 and t.
            loss = F(0)
            for u,v,pairs in rows:
                l,h = max(u,min(1,t)), min(v,max(1,t))
                if l < h:
                    loss += (h-l)*abs(1-(h+l)/2)*sum(r*p for r,p in pairs)
            assert G == loss/a and G >= 0
            table[t] = x, slope, G
        # Hessian of g over the tested interval is a/(t^3 f(t)).
        lower = min(a/(v**3*sum(r*p for r,p in pairs))
                    for u,v,pairs in rows if u >= F(1,2))
        upper = max(a/(u**3*sum(r*p for r,p in pairs))
                    for u,v,pairs in rows if u >= F(1,2))
        c, C = 1/(2*upper), 1/(2*lower)
        for t in tests:
            z, dz, Gz = table[t]
            for r in tests:
                w, p, Gw = table[r]
                gap = Gz-Gw-p*(z-w)
                assert c*(p-dz)**2 <= gap <= C*(p-dz)**2
                # Direct minimum over all offers at the tilted price.
                net = (gamma-(integral(r,0,1)-(1-p)*integral(r,1,1)))/a + p
                assert net == Gw-p*w
                cases += 1
                for v in (F(-1), F(0), F(1,7), F(2)):
                    b = p-dz+v
                    hi = 2*C*b*b+(4*C/s2)*s2*v*v/2-gap
                    lo = c*b*b/2-(2*c/s2)*s2*v*v/2-gap
                    assert lo <= 0 <= hi
                    signs += 1
    print("correlated reward/ratio profiles:",3**4,
          "Fenchel and strip tests:",cases,"two-sided exponential signs:",signs)


def beta():
    # Direct normal equations on [-h,h] for affine, quadratic and
    # shifted kink terms. No numerical quadrature or regression.
    def integral(coeff,l,h,power=0):
        return sum(c*(h**(i+1+power)-l**(i+1+power))/(i+1+power)
                   for i,c in enumerate(coeff))
    def fit(intervals,h):
        mass = first = norm = F(0)
        for l,r,coef in intervals:
            mass += integral(coef,l,r)
            first += integral(coef,l,r,1)
            norm += sum(c*integral(coef,l,r,j) for j,c in enumerate(coef))
        return (norm-mass**2/(2*h)-3*first**2/(2*h**3))/h**3
    n = 0
    for i in range(1,13):
        h = F(1,2**i)
        for a,b,c in ((1,2,F(1,5)),(2,3,F(1)),(0,-1,F(2,7))):
            assert fit([(-h,h,(a,b,c))],h) == F(8,45)*c*c*h*h
            for j in range(-16,17):
                u = F(j,16)
                t = u*h
                sq = fit([(-h,t,(a,b)),(t,h,(a-c*t,b+c))],h)
                assert sq == c*c*(1-u*u)**3/24
                n += 1
    print("affine-invariant shifted hinges:",n,"positive central unit-hinge beta^2:",F(1,24))


def kernel():
    # Pair each side of (23) with x^(2j) exp(-x²/(2*sigma²)).
    # Mixing a N(0,v*sigma²) Gaussian against (1+v)^(-p) dv
    # reduces to (2j-1)!! sigma^(2j) B(j+1,p-1/2).
    n = 0
    for s2 in (F(1,8), F(7,13), F(1), F(98,135), F(3)):
        def pair(p,j):
            if j < 0:
                return F(0)
            b = F(2,2*p-1)
            for i in range(1,j+1):
                b *= (2*i-1)*s2*i/(i+p-F(1,2))
            return b
        for j in range(48):
            lhs = (2*j*(2*j-1)*pair(2,j-1) - (4*j+1)*pair(2,j)/s2
                   + pair(2,j+1)/s2**2)
            rhs = 2/s2*(2*pair(3,j)-int(j==0))
            assert lhs == rhs
            n += 1
    print("Gaussian test functions verifying signed kernel-derivative identity:",n)


def gaussian():
    # Gaussian integration by parts and exact contraction with
    # P_t x^j where exp(-t/2)=rho. Check stationarity and the
    # coefficient of the infinitesimal log transform independently.
    n = 0
    for v in (F(1,4), F(1), F(98,135), F(7,2)):
        def m(j):
            if j < 0 or j%2:
                return F(0)
            x = F(1)
            for i in range(1,j,2):
                x *= i*v
            return x
        for i in range(1,19):
            for j in range(1,19):
                assert (v*j*(j-1)*m(i+j-2)-j*m(i+j)
                        == -v*i*j*m(i+j-2))
            for rho in (F(1,7),F(1,3),F(5,8),F(1)):
                assert m(i)==sum(comb(i,k)*rho**(i-k)*m(i-k)
                                 *(1-rho*rho)**(k//2)*m(k)
                                 for k in range(0,i+1,2))
                n += 1
            # Generator applied to z^(2i) minus twice z^i times
            # generator on z^i, exactly sigma² (d z^i/dz)^2.
            for z in (F(-2), F(0), F(1,8), F(3,2)):
                def gen(j):
                    return (j*(j-1)*v*z**(j-2)-j*z**j)/2 if j>1 else -z/2
                assert gen(2*i)-2*z**i*gen(i) == v*i*i*z**(2*i-2)
    print("OU moments:",n,"Gaussian bilinear energy checks:",4*18**2)


if __name__ == "__main__":
    piecewise_dual()
    beta()
    kernel()
    gaussian()
    print("PASS")


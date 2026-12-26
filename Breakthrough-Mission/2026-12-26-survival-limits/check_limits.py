"""Finite diagnostics for classification.md. Python 3.10+ and SymPy."""
from fractions import Fraction as Q
from math import comb
import sympy as sy


def convolution(p, q):
    z = [Q(0)] * (len(p) + len(q) - 1)
    for i, x in enumerate(p):
        for j, y in enumerate(q):
            z[i+j] += x*y
    return z


def check_discrete():
    # Direct ordinary-probability convolution, independent of the transform.
    count = 0
    for m in range(2, 6):
        a = m-1
        for support in ((1, 2, 7), (2, 8, 9), (1, 3, 5, 8)):
            raw = [Q(0)] * (1+max(support))
            for k in support:
                raw[k] = Q(k+1, m**k)
                raw[0] += (a*k-1)*(k+1)
            law = [p/sum(raw) for p in raw]
            for i in range(2):
                z = [Q(1)]
                for _ in range(m):
                    z = convolution(z, law)
                nxt = [z[0]+z[1]] + z[2:]
                f, out = [[v*m**k for k, v in enumerate(w)] for w in [law, nxt]]
                assert sum(nxt) == 1 and sum((a*k-1)*v for k,v in enumerate(out)) == 0
                for N, y in [(1,Q(9,10)),(4,Q(15,16)),(17,Q(32,33))]:
                    # e^(-s/N)=x, so centered derivatives are rational too
                    x = y**a
                    def defect(coeffs):
                        return sum((a*k-1)*v*(1-(1+k*(1-x))*x**k)
                                   for k,v in enumerate(coeffs))
                    d, after = defect(f), defect(out)
                    M = sum(v*x**k for k,v in enumerate(f))
                    W = sum((a*k-1)*v*x**k for k,v in enumerate(f))
                    ds = sum((1-a*k)*v*x**k for k,v in enumerate(f))/y
                    dss = sum((1-a*k)**2*v*x**k for k,v in enumerate(f))/(a*N*y)
                    assert y*((1+(1-x)/a)*ds-N*(1-x)*dss) == d
                    assert after == M**a/x*(d-(1-x)*W**2/M)
                    assert (2*x-1)*sum(f)**a*d <= after <= sum(f)**a*d/x
                    count += 1
                law = nxt
    print("Exact convolution and derivative tests:", count)


def check_continuum():
    t,s,h,d,b,q,r = sy.symbols("t s h d b q r", positive=True)
    dp = h*d+(d**2-s**2)/2
    hp = h**2/2-q
    assert sy.expand(dp+hp-s*(h+d-s)-(h+d-s)**2/2+q) == 0
    e = d/(s**2*b)
    assert sy.simplify((dp-h*d)/(s**2*b)+1/(2*b)-s**2*b*e**2/2) == 0
    vec = sy.Matrix([1,e-r])
    ham = b/2*sy.Matrix([[r*r,r],[r,1]])
    dv = s**2*sy.Matrix([[0,-1],[1,0]])*ham*vec
    assert sy.simplify(dv[1]-vec[1]*dv[0]-s**2*b*e**2/2) == 0
    for D,B,H,A,loss in [(s,1,0,1,0),(s*s*t/(2+s*t),3*t*t/4,2/t,s*s,4/t**2)]:
        J = sy.diff(D,s)-s*sy.diff(D,s,2)
        assert sy.simplify(sy.diff(D,t)-H*D-(D**2-s**2)/2) == 0
        assert sy.simplify(sy.diff(B,t)-H*B) == 0
        assert sy.simplify(H**2/2-sy.diff(H,t)-loss) == 0
        assert sy.simplify(sy.limit(J/B,t,0)-A) == 0
        assert sy.simplify(sy.limit(sy.diff(D/(s*s*B),s),t,0)
                           +sy.integrate(A,(s,0,s))/s**3) == 0
    print("Shift identity, canonical sign, and both endpoint responses: pass")


def isolated_site():
    # Changing two-point law. At j=K-r<K, survival means at least one
    # leaf has value K. The first two inclusion-exclusion terms bracket q_j.
    for m in (2,3,5):
        for K in (32,128,512):
            a = m-1
            p = Q(1,1+(a*K-1)*m**K)
            lower = upper = Q(0)
            for r in range(1, K.bit_length()+1):
                leaves = m**(K-r)
                upper += leaves*p
                lower += leaves*p-comb(leaves,2)*p*p
            print("m, K, lower and upper scaled sums (rounded)", m,K,
                  "%.8f %.8f" % (a*a*K*lower,a*a*K*upper))


if __name__ == "__main__":
    check_discrete()
    check_continuum()
    isolated_site()

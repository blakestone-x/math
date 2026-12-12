"""Independent check of equation (3) using polynomial arithmetic mod 2^13.
Python 3.9+. Only tests small integral exponents. Not needed by check.py.
"""
from math import comb, factorial
from fractions import Fraction


def residue(x, mod):
    return x.numerator * pow(x.denominator, -1, mod) % mod


def multiply(a, b, mod):
    out = [0]*(len(a)+len(b)-1)
    for i, x in enumerate(a):
        for j, y in enumerate(b):
            out[i+j] = (out[i+j]+x*y) % mod
    return out


def harmonic(a):
    # Antidifference of the geometric expansion of (1+2X)^(-a).
    # Terms i>=20 vanish mod 2^16 after antidifferencing, since
    # i-floor(log2(i+1)) >= 16 for i>=20.
    f = [Fraction(0) for j in range(21)]
    stirling = [1]
    falling = [[1]]
    for i in range(20):
        poly = falling[-1]
        falling.append([x-i*y for x,y in zip([0]+poly,poly+[0])])
        scale = (-2)**i * comb(a+i-1,i)
        for j,t in enumerate(stirling):
            for k,b in enumerate(falling[j+1]):
                f[k] += Fraction(scale*t*b, j+1)
        stirling = [x+j*y for j,(x,y) in
                    enumerate(zip([0]+stirling,stirling+[0]))]
    assert all(x.denominator % 2 for x in f)
    return f


def product_polynomial(n, r, H):
    # n divisible by 8. For all omitted log and exp terms i>=6,
    # order >= 3i-(i-1) >= 13. Three extra bits cover v_2(5!).
    mod = 2**16
    log = [residue(sum(-r*n**a*H[a][j]/a for a in H), mod)
           for j in range(21)]
    out = [1]+[0]*100
    power = [1]
    for i in range(1,6):
        power = multiply(power,log,mod)
        for j,x in enumerate(power):
            out[j] += residue(Fraction(x,factorial(i)), 2**13)
    return [x % 2**13 for x in out]


def rows(n,r):
    weights = [((-1)**k*comb(n-1,k))**r for k in range(n)]
    def moment(j):
        def test(k):
            return sum((-n)**b*comb(r,b)*(k+1)**(j-b)
                       for b in range(min(j,r)+1))-k**j
        value, remainder = divmod(sum(w*test(k) for k,w in enumerate(weights)),n**j)
        assert not remainder
        return value
    return weights,moment


def check(n,r,H):
    mod = 2**13
    m = n//2
    c = product_polynomial(n,r,H)
    w,D = rows(m,r)
    large,E = rows(n,r)
    def eval_c(x):
        return sum(a*x**h for h,a in enumerate(c)) % mod
    for k in range(n):
        assert (large[k]-w[k//2]*eval_c((k+1)//2)) % mod == 0
    # At integral r the shifted identity on page 2 gives D_j=0 for j>=r.
    assert D(r)==E(r)==0
    moments = [0]+[D(j)%mod for j in range(1,r)]
    sums = [sum(x*pow(k+1,h,mod) for k,x in enumerate(w)) % mod
            for h in range(len(c))]
    for j in range(1,r):
        first = sum(c[h]*m**h*moments[j+h] for h in range(1,r-j))
        middle = last = 0
        for ell in range(1,r-j+1):
            d = (-1)**(j+ell)*comb(r,j+ell)
            middle += d*m**ell*sum(c[h]*sums[h-ell] for h in range(ell,len(c)))
            last += d*n**ell*sum(x*eval_c(k)*pow(2*k+1,-ell,mod)
                                 for k,x in enumerate(w))
        assert (E(j)-D(j)-first+middle+last) % mod == 0
    return r-1


if __name__ == '__main__':
    if not __debug__:
        raise RuntimeError('Enable assertions.')
    H = {a:harmonic(a) for a in range(1,6)}
    total = sum(check(2**q,r,H) for q in range(3,7) for r in range(2,10))
    print(f'Equation (3) passed {total} tests modulo 2^13 at q=3..6, r=2..9, 1<=j<r.')

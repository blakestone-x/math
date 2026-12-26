"""Independent dyadic bounds for the original binary recursion, Python 3.10+.

Use only the finite triangle needed for the queried coefficient. All iterates
are rounded down in integer arithmetic. The exact unweighted l1 error after
j steps is at most (2**(j+1)-1)*(2*N+1)/D. Indeed restricting to the
needed triangle is exact before rounding. Convolving two subprobabilities
with themselves costs at most twice their l1 difference, and merging states
0 and 1 cannot increase that distance. The limiting columns are floats
for comparison only. The enclosure concerns the finite columns alone.
"""
from fractions import Fraction as Q
from math import sin, tan, sinh, tanh, sqrt, exp


def binary_step(v, bits):
    # Kronecker substitution. Each unscaled coefficient is at most D^2.
    width = (2*bits+8)//8
    as_int = int.from_bytes(b''.join(x.to_bytes(width, 'little') for x in v), 'little')
    w = (as_int*as_int).to_bytes((2*len(v)-1)*width, 'little')
    def coeff(i):
        return int.from_bytes(w[i*width:(i+1)*width], 'little')
    return [(coeff(0)+coeff(1)) >> bits] + [coeff(i) >> bits for i in range(2,len(v))]


def trial(N, sigma):
    # m=2, X0* = 2, pc=1/5, g0=8/5, J=24/5, L=5/16.
    p = (1+Q(sigma, N*N))/5
    bits = 2*N+105
    D = 1 << bits
    v = [int(D*(1-p)),0,int(D*p)] + [0]*(2*N-2)
    for _ in range(N):
        v = binary_step(v,bits)
        assert sum(v) <= D
    assert len(v)==N+1
    err = (2**(N+1)-1)*(2*N+1)
    def rounded_scaled(k):
        # Return common six-place value of both rational endpoints.
        mult = (N*N << k) * 10**6
        lo = (v[k]*mult+D//2)//D
        hi = ((v[k]+err)*mult+D//2)//D
        assert lo == hi
        return f"{lo//1000000}.{lo%1000000:06d}"
    r = sqrt(abs(sigma)*5/16)
    A,B = ((4,2) if not sigma else
           (4*r*r/sin(r)**2, 2*r/tan(r)) if sigma>0 else
           (4*r*r/sinh(r)**2, 2*r/tanh(r)))
    # k=1 uses the prediction at x=0 for comparison.
    print(sigma,N,rounded_scaled(1),f"{A:.6f}",rounded_scaled(N),f"{A*exp(-B):.6f}")


if __name__=="__main__":
    print("sigma N scaled_k1 limiting_x0 scaled_kN limiting_x1")
    for sigma in [-4,0,4,10]:
        for N in [32,64,128,256]:
            trial(N,sigma)

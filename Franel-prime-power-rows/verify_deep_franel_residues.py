"""Replay deep odd-prime Franel certificates using integer modular arithmetic."""
from math import comb


def anchor(a, p, e, t, modulus):
    r = e + (p - 1) * t
    return sum(pow(comb(a - 1, j), r, modulus) for j in range(a)) % modulus


def corrected(a, p, e, t, height):
    """Literal level-one row in the requested precision, with p-cancelled ratios."""
    modulus = p ** (height + 1)
    N, r = a * p, e + (p - 1) * t
    w = s = 1
    for k in range(1, N):
        common = p if k % p == 0 else 1  # a<p ensures both units after cancellation
        w = (w * ((k-N)//common) * pow(k//common, -1, modulus)) % modulus
        s = (s + pow(w, r, modulus)) % modulus
    assert s % p == 0
    return ((1 - N*r) * (s//p)) % p**height


def coeff3(vals, p):
    A = (vals[2] - 2*vals[1] + vals[0]) * pow(2,-1,p) % p
    return (A, (vals[1]-vals[0]-A)%p, vals[0]%p)


def check_double(p, a, e, J, d, t0, residue):
    ae = anchor(a,p,e,0,p*p)
    assert ae % p == 0
    Be = sum(pow(b,e,p) * ((pow(b,p-1,p*p)-1)//p)
             for b in (comb(a-1,j) for j in range(a))) % p
    cc = (e-pow(a,-1,p))%p
    assert Be and (ae//p + Be*cc)%p == 0
    tz = (pow(a,-1,p*p)-e)*pow(p-1,-1,p*p) % p**2
    beta0 = anchor(a,p,e,tz,p**3)
    assert beta0 % p**2 == 0
    eta0 = sum(pow(i,-2,p*p) for i in range(1,p)) % p**2
    assert eta0 % p == 0
    moment = sum(pow(comb(a-1,j),e,p) * (j-(a-1)*pow(2,-1,p))**2 for j in range(a))%p
    assert J == (a*Be%p, -a*(beta0//p**2)%p, (eta0//p)*moment%p)
    assert J[0] != 0 and (J[1]**2-4*J[0]*J[2])%p == 0
    assert (2*J[0]*d+J[1])%p == 0
    assert t0 == (tz+p*d*pow(p-1,-1,p*p))%p**2
    values = [corrected(a,p,e,(tz+p*z*pow(p-1,-1,p*p))%p**2,4) for z in range(3)]
    assert all(v%p**3==0 for v in values)
    assert coeff3([v//p**3 for v in values],p) == J
    assert corrected(a,p,e,t0,5) == residue*p**4


for data in [
    (31,27,2,(26,0,0),0,134,24),
    (47,21,32,(17,4,3),22,1762,37),
    (227,214,4,(81,0,0),0,13432,213),
]:
    check_double(*data)

for p,a,e,Q,roots in [
    (41,38,4,(28,9,8),[3,4,18]),
    (61,58,18,(27,40,48),[18,37,59]),
    (79,70,6,(39,59,52),[50]),
    (107,102,8,(57,80,89),[51]),
    (113,16,56,(59,80,110),[25,56,63]),
    (137,124,6,(57,13,16),[122]),
]:
    vals = [anchor(a,p,e,t,p**3) for t in range(3)]
    assert all(v%p**2==0 for v in vals)
    assert coeff3([v//p**2 for v in vals],p) == Q
    B,C,D = Q
    poly = lambda t: (1-a*e+a*t)*(B*t*t+C*t+D)%p
    assert [t for t in range(p) if not poly(t)] == roots
    for t in roots:
        derivative = (a*(B*t*t+C*t+D)+(1-a*e+a*t)*(2*B*t+C))%p
        assert derivative
print('Verified three second double residues and six non-Bernoulli irregular classes.')

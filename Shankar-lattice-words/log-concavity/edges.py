"""Check the upper limiting inequality and finite lower-band certificate."""
from math import factorial, comb
from fractions import Fraction as F
from sympy import Poly, symbols, cancel

if not __debug__:
    raise RuntimeError("Enable assertions")


def upper():
    n = symbols("n")
    lo = lambda x: 1-3/(4*(x+2))-9/(4*(x+2)*(x+3))-1/x**2
    hi = lambda x: 1-3/(4*(x+2))+1/x**2
    diff = (n+2)*(n-1)*(n+3)*lo(n)**2*(1-3/(4*n)) - n*(n+1)**2*hi(n-2)*hi(n+2)
    for p in cancel(diff).as_numer_denom():
        q = Poly(p, n).shift(32)
        assert min(q.all_coeffs()) >= 0 and q.eval(0) > 0
    a = [F(1, factorial(j//2)*factorial((j+1)//2)) for j in range(34)]
    b = [sum(a[i]*a[j-i] for i in range(j+1)) for j in range(34)]
    c = [sum(b[i]*F(2**(j-i),factorial(j-i)) for i in range(j+1))
         for j in range(34)]
    for j in range(2,32):
        assert (4*j-3)*(j//2)*c[j]**2 > 4*j*(j//2+1)*c[j-2]*c[j+2]
    print("Upper margins at offsets 2..31 direct, all larger offsets by polynomial bounds.")


def rows(limit):
    # Count prefixes with packed polynomial coefficients.
    # Every partial class has at most 3^(3*limit) words.
    bits = 5*limit+4
    mask = (1<<bits)-1
    first, restricted = [[1]], [[1]]
    for a in range(1,limit+1):
        previous = []
        first.append([0]*(a+1))
        restricted.append([0]*(a+1))
        for b in range(a+1):
            total = []
            for c in range(b+1):
                if b<a and (b or c):
                    old = restricted[b][c-1] if c else restricted[b-1][0]
                    first[b][c] += old << bits
                val = first[b][c]
                if c:
                    val += total[c-1]
                if b>c:
                    val += previous[c]
                    if c:
                        val += (previous[c-1]<<bits)-previous[c-1]
                total.append(val)
            previous = total
        for b in range(a+1):
            restricted[b][0] = first[b][0]+(restricted[b-1][0] if b else 0)
            for c in range(1,b+1):
                restricted[b][c] = first[b][c]+restricted[b][c-1]
        row = []
        t = total[-1]
        while t:
            row.append(t & mask)
            t >>= bits
        yield row


def lower():
    data = [None]+list(rows(164))
    for k,row in enumerate(data[1:],1):
        assert min(row)>0 and len(row)==3*k//2
        for j in range(1,len(row)-1):
            assert j*(3*k-3-2*j)*row[j]**2 > (j+1)*(3*k-1-2*j)*row[j-1]*row[j+1]
    print("Strict normalized inequalities through row 164.")
    for j in range(1,35):
        start = (2*j+6)//3
        degree = 4*j+3
        vals=[]
        for k in range(start,start+degree+1):
            row=data[k]
            vals.append(j*(3*k-3-2*j)*row[j]**2-(j+1)*(3*k-1-2*j)*row[j-1]*row[j+1])
        while vals:
            assert vals[0]>0, j
            vals=[b-a for a,b in zip(vals,vals[1:])]
    print("Strictly positive Newton coefficients in columns 1..34 for all admissible k.")


    for r in range(2,32):
        vals = []
        t = r//2
        for i in range(2*r+2):
            k = r+6+2*i
            j = (3*k-2-r)//2
            row = data[k]
            assert len(row)-1 == j+t
            vals.append(j*t*row[j]**2 - (j+1)*(t+1)*row[j-1]*row[j+1])
        while vals:
            assert vals[0] > 0, r
            vals = [b-a for a,b in zip(vals,vals[1:])]
    print("Strictly positive Newton coefficients at upper offsets 2..31 from k = r+6.")


if __name__ == "__main__":
    upper()
    lower()

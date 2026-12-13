"""Exact checks for the Shankar descending-word proof. Standard Python."""
from math import comb, gcd
from fractions import Fraction as F


def count(n, cut=None):
    """Distinct-ending-state automaton, rolling by total length."""
    bits = 5*n
    mask = (1 << bits)-1
    # Last 1, 2 or 3 without a 32 subsequence, last 2 or 3 with one.
    empty = (0,0,0,0,0)
    states = {(0,0): (1,0,0,0,0)}
    ans = [None]
    for m in range(1, 3*n+1):
        nextstates = {}
        for a in range((m+2)//3, min(n,m)+1):
            for b in range((m-a+1)//2, min(m-a,a)+1):
                c = m-a-b
                x = y = z = u = v = 0
                if a>b and (cut is None or a<n or b==cut):
                    old = states[a-1,b]
                    x = old[0]+((old[1]+old[2]) << bits)
                if b>c:
                    old = states[a,b-1]
                    inc = old[0]+old[1]+old[3]+((old[2]+old[4])<<bits)
                    if c: u = inc
                    else: y = inc
                if c:
                    old = states[a,b]
                    z = old[0]+old[1]+old[2]
                    v = old[3]+old[4]
                nextstates[a,b] = (x,y,z,u,v)
        states = nextstates
        if m%3==0:
            t = sum(states[m//3,m//3])
            q = []
            while t:
                q.append(t & mask)
                t >>= bits
            if cut is None:
                assert len(q) == m//2 and min(q)>0
            ans.append(q)
    return ans


def primitive(v):
    g = gcd(*v)
    return [x//g for x in v] if g else []


def sturm(v):
    polys = [v, [i*v[i] for i in range(1,len(v))]]
    while len(polys[-1])>1:
        a, b = polys[-2][:], polys[-1]
        while len(a)>=len(b):
            # Multiply by the positive absolute leading coefficient.
            c = a[-1] if b[-1]>0 else -a[-1]
            a = [v*abs(b[-1]) for v in a]
            for i,v in enumerate(reversed(b),1):
                a[-i] -= v*c
            while a and a[-1]==0: a.pop()
            a = primitive(a)
        assert a
        polys.append([-x for x in a])
    def variation(s):
        signs = [int((s**(len(a)-1))*a[-1]>0) for a in polys]
        return sum(x!=y for x,y in zip(signs, signs[1:]))
    return variation(-1), variation(1)


def coeffs(vals):
    # Nonrecursive inverse binomial transform for Newton coefficients.
    for i in range(len(vals)):
        z = sum((-1)**(i-j)*comb(i,j)*vals[j] for j in range(i+1))
        assert z>0
    return len(vals)


def main():
    rows = count(164)
    a = rows[11]
    b, c = [count(11, cut)[11] for cut in (1,5)]
    t = [1000*x+y for x,y in zip(b[9:12],c[9:12])]
    print("Q11 ascending:", *a)
    print("Cut 1 and cut 5, positions 9..11:", b[9:12], c[9:12])
    print("Weighted coefficients:", t, "deficit", t[0]*t[2]-t[1]**2)
    assert t[1]**2 < t[0]*t[2]
    u,v = sturm(a)
    assert u-v==13 and len(a)==16
    print("Squarefree, Sturm variations at minus and plus infinity:", u,v)
    def test(k,j):
        q = rows[k]
        return j*(3*k-3-2*j)*q[j]**2-(j+1)*(3*k-1-2*j)*q[j-1]*q[j+1]
    tally = 0
    for k,q in enumerate(rows[1:],1):
        for j in range(1, len(q)-1):
            assert test(k,j)>0
            tally += 1
    low = high = 0
    for j in range(1,35):
        start = next(k for k,row in enumerate(rows[1:],1) if j+1<len(row))
        low += coeffs([test(k,j) for k in range(start,start+4*j+4)])
    for r in range(2,32):
        vals = []
        for k in range(r+6,5*r+9,2):
            q = rows[k]
            t = r//2
            j = len(q)-1-t
            assert 3*k-2*j-2==r
            vals.append(j*t*q[j]**2-(j+1)*(t+1)*q[j+1]*q[j-1])
        assert len(vals)==2*r+2
        high += coeffs(vals)
    print("Interior signs through k=164:", tally)
    print("Lower and upper positive Newton coefficients:", low, high)
    assert 32*(6*10**40)**3 < 10**124
    assert F(10**10*1000*220,10**20)<F(1,1000)
    assert F(256,244)<F(21,20)
    assert F(2)+4+F(9,4)+12*F(21,20)<24
    print("Cutoff, integrated error and upper-band constants checked.")


if __name__ == '__main__':
    main()

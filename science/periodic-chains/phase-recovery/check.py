"""Independent arithmetic checks for the unmarked reconstruction proof.

Run with Python 3.9+ and assertions enabled. No third-party libraries.
"""
from math import gcd, isqrt
from itertools import combinations


def prime_field(n):
    """A prime p and primitive 2n-th root in its prime field, with slack."""
    p = 2*n*max(20, 300//n) + 1
    while any(p % d == 0 for d in range(2, isqrt(p)+1)):
        p += 2*n
    for k in range(2, p):
        h = pow(k, (p-1)//(2*n), p)
        if all(pow(h, d, p) != 1 for d in range(1, 2*n) if (2*n)%d == 0):
            return p, h
    raise ArithmeticError("root not found")


def det(matrix, p):
    rows = [list(row) for row in matrix]
    result = 1
    for j in range(len(rows)):
        i = next((i for i in range(j, len(rows)) if rows[i][j] % p), None)
        if i is None:
            return 0
        if i != j:
            rows[i], rows[j] = rows[j], rows[i]
            result = -result
        r = rows[j]
        result = result*r[j] % p
        inv = pow(r[j], -1, p)
        for row in rows[j+1:]:
            if not row[j]:
                continue
            m = row[j]*inv % p
            for k in range(j+1, len(rows)):
                row[k] = (row[k] - m*r[k]) % p
    return result % p


def check_kernel(n):
    """Both specializations in (1), including the cycle signs and (4).
    A split cyclotomic reduction uses t^-1 for the conjugate of t.
    """
    p,h = prime_field(n)
    z = h*h % p
    def c(t):
        return (t + pow(t, -1, p)) % p
    cycles = 0
    f = [(i**3+5*i+7)%p if i else 0 for i in range(n)]
    for b in range(1, n):
        beta = pow(h,b,p)
        alpha = pow(beta,-1,p)
        candidates = [d for d in range(n) if d not in (0,b)]
        def factors(tau):
            modes = [tau*alpha*pow(z,i,p)%p for i in range(n)]
            co = [c(t) for t in modes]
            def H(i,j):
                return (2+c(pow(z,i-j,p))-co[i]-co[j])%p
            def weight(i,j):
                return (H(i,j)-H(0,b))%p
            G = [weight(0,d)*weight(d,b)%p for d in range(n)]
            return co,weight,G
        for sign in (-1,1):
            X, weight, G = factors(sign)
            a = X[0]
            assert a == X[b]
            for d in candidates:
                assert G[d] == (2-a)*(X[d]-a)*(X[d]+a*a-2)%p
                if pow(-sign*alpha, n, p) != 1:
                    assert G[d] != 0
            if sign == -1:
                continue
            for d,e in combinations(candidates,2):
                I = [0,b,d,e]
                A = [[weight(i,j)*f[(i-j)%n]%p for j in I] for i in I]
                def pair(i,j):
                    return A[i][j]*A[j][i]
                base = pair(0,2)*pair(1,3)+pair(0,3)*pair(1,2)
                pd = f[d]*f[(b-d)%n]
                pe = f[e]*f[(b-e)%n]
                cd = f[-d]*f[(d-b)%n]
                ce = f[-e]*f[(e-b)%n]
                assert det(A,p) == (base-G[d]*G[e]*(pd*ce+pe*cd))%p
                cycles += 1
        for tau in range(2,p):
            co,weight,G = factors(tau)
            u,w = c(tau*tau*alpha),c(tau*tau*beta)
            if len(set(co)) < n or u == w or u in X or w in X:
                continue
            def kernel(d):
                den = -(co[d]-co[0])*(co[d]-co[b])
                return G[d]*pow(den,-1,p)%p
            rows = []
            for d in candidates:
                x = X[d]
                y = (kernel(d)+kernel((b-d)%n)) % p
                rows.append([1,pow(u-x,-1,p),pow(w-x,-1,p),y])
            basis = list({tuple(row) for row in rows})
            if len(basis) < 4:
                break
            b3 = basis[:3]
            if not all(det([row[:3] for row in b3],p) and
                       det([row[:i]+row[i+1:] for row in b3],p) for i in (1,2)):
                continue
            assert all(det(b3+[row],p)==0 for row in basis[3:])
            break
        else:
            raise AssertionError((n,b))
    return cycles


def check_arithmetic(n):
    units = {a for a in range(n) if gcd(a,n)==1}
    if n%2:
        assert len({(a+b)%n for a in units for b in units}) == n
        return
    assert {(a+b)%n for a in units for b in units} == set(range(0,n,2))
    assert {(2*a+b)%n for a in units for b in units} == set(range(1,n,2))
    if n%3==0:
        for l in range(3,n,6):
            assert {a%3 for a in units if (l-2*a)%n in units} == {1,2}
    D=gcd(6,n)
    for h in range(0,n,D):
        starts = {a for a in units if (a+h)%n in units}
        assert starts
        if n%4==0 and h%4==0:
            # Intermediaries can depend on both endpoints being compared.
            choices = {a:{i for i in range(0,n,D) if i%4==2 and (a+i)%n in units}
                       for a in starts}
            assert all(choices[a]&choices[b] for a in starts for b in starts)
        else:
            unseen=starts.copy()
            stack=[unseen.pop()]
            while stack:
                a=stack.pop()
                for b in list(unseen):
                    if (a+b+h)%n==0 or gcd(a+b+h,n)==2:
                        unseen.remove(b)
                        stack.append(b)
            assert not unseen
        for k in range(0,n,D):
            assert any((a+h+k)%n in units for a in starts)


def check_cubes(q):
    """Check the restricted invariants and a distinguishing quartic mod p."""
    n = q**3
    s,t = (2,4) if q>=11 else (1,2)
    A={j*q%n for j in range(-(q//2),q//2+1)}
    B={i for i in range(n) if i%(q*q) in (s,q-s)}
    p,h = prime_field(n)
    z = h*h%p
    def transform(sign):
        support = [i for i in range(n) if i in A or i in B or i%q==sign*t%q]
        pw = [pow(z,i,p) for i in range(n)]
        return [sum(pw[-j*i%n] for i in support)%p for j in range(n)]
    def invariants(f):
        yield f[0]
        for a in range(n):
            yield f[a]*f[-a]%p
            for b in range(n):
                for k in (1,2):
                    yield (f[a]**k*f[b]*f[(-k*a-b)%n]+f[-a]**k*f[-b]*f[(k*a+b)%n])%p
    def inner(f):
        def prod(d):
            return f[d]*f[1-d]
        def conjugate(d):
            return f[-d]*f[d-1]
        return (prod(q)*conjugate(q*q)+prod(q*q)*conjugate(q))%p
    f,g = transform(1),transform(-1)
    assert all(x==y for x,y in zip(invariants(f),invariants(g)))
    a,b = inner(f),inner(g)
    assert a!=b
    print(f'n={n:4d}, old invariants match mod {p}, unnormalized doubled inner products {a} and {b}')


def check_columns(L):
    """Check two antiperiodic spectral fingerprints by direct evaluation."""
    s = (1,1,1,1,1,-1,1,1)
    s += tuple(-x for x in s)
    assert not any(all(s[j]==s[(r-j)%16] for j in range(16)) for r in range(16))
    n = 16*L
    def word(sign):
        return tuple(int((i%L==0 and s[i//L]==1) or i%L==sign%L) for i in range(n))
    u,v = word(1),word(-1)
    for t in (u,u[::-1]):
        assert all(t[j:]+t[:j]!=v for j in range(n))
    p = 2**61-1
    def fingerprint(u,lam):
        A = [[0]*n for i in u]
        mass=1
        for i in range(n):
            m=13+24*u[i]
            mass=mass*m%p
            A[i][i]-=m
            for j,k in ((i+1,5+lam*(u[i]+u[(i+1)%n])),(i+2,24)):
                sign=-1 if j>=n else 1
                j%=n
                A[i][i]+=k
                A[j][j]+=k
                A[i][j]-=sign*k
                A[j][i]-=sign*k
        return det(A,p)*pow(mass,-1,p)%p
    a,b = fingerprint(u,0),fingerprint(v,0)
    c,d = fingerprint(u,26),fingerprint(v,26)
    assert a==b and c!=d
    print(f'n={n:4d}, uniform F(-2) {a}, affine F(-2) {c} and {d} mod {p}')


if __name__=='__main__':
    if not __debug__:
        raise RuntimeError("Run with assertions enabled.")
    print("Four-cycle expansions verified:",sum(check_kernel(n) for n in range(3,26)))
    print("Kernel specializations verified at n=3..25")
    for n in range(3,201):
        check_arithmetic(n)
    print("Arithmetic checks passed for n=3..200")
    for q in (5,7,11):
        check_cubes(q)
    for L in (3,4,5,8):
        check_columns(L)

"""Integer and finite-field checks of the unmarked inverse theorem. Stdlib only."""
from math import gcd
from itertools import product
import sys


def det(A, p):
    a = [row[:] for row in A]
    value = 1
    for j, row in enumerate(a):
        if not row[j]:
            i = next((i for i in range(j+1, len(a)) if a[i][j]), None)
            if i is None:
                return 0
            a[i], a[j] = row, a[i]
            row = a[j]
            value = -value
        value = value * row[j] % p
        inv = pow(row[j], -1, p)
        for i in range(j+1, len(a)):
            if a[i][j] == 0:
                continue
            t = a[i][j]*inv % p
            for k in range(j+1, len(a)):
                a[i][k] = (a[i][k] - t*row[k]) % p
    return value % p


def bracelet(u):
    return min(v[j:] + v[:j] for v in (u, u[::-1]) for j in range(len(u)))


def check_crt(n):
    units = {i for i in range(n) if gcd(i,n)==1}
    if not n % 2:
        assert any((3+2*t)%n in units and (3+2*t*t)%n in units for t in units)
    for l in range(n):
        tgt = 1 if n%2 or l%2 else (4 if n%4==0 and l%4==2 else 2)
        assert any(gcd(l-2*a, n)==tgt for a in units)
    if n%2:
        assert {(i+j)%n for i in units for j in units}==set(range(n))


def field(n):
    p = 2*n+1
    while any(p%i==0 for i in range(2, int(p**.5)+1)):
        p += 2*n
    g = next(k for k in range(2,p) if all(pow(k,j,p)!=1 for j in range(1,p-1)))
    return p, pow(g,(p-1)//(2*n),p)


def check_cycle(n):
    """Reduce the four-mode determinant in a split cyclotomic field.
    Check the exact residual with both diagonal-weighted four-cycle terms.
    """
    p,h = field(n)
    z = pow(h,2,p)
    u = [(j**3+5*j+1)%p for j in range(n)]
    f = [sum(u[i]*pow(z,-i*j,p) for i in range(n)) % p for j in range(n)]
    def pair(*js):
        y = 1
        for j in js:
            y = y*f[j%n]%p
        return y
    def real2(*js):
        return (pair(*js)+pair(*[-j for j in js])) % p
    cases = 0
    for a,b in product(range(n),repeat=2):
        s = a+b
        I = [0,a,s,a+s]
        if len(set(i%n for i in I))!=4:
            continue
        w = pow(h,-a-s,p)
        def c(i):
            t = w*pow(z,i,p)%p
            return (t+pow(t,-1,p))%p
        assert c(0)==c(a+s)!=c(a)==c(s)
        assert {i for i in range(n) if c(i) in (c(0),c(a))}=={i%n for i in I}
        def H(i,j):
            return (2+pow(z,i-j,p)+pow(z,j-i,p)-c(i)-c(j))%p
        assert H(0,a)==H(s,a+s)!=H(0,s)==H(a,a+s)
        for V in (0,1,7):
            def l(i,j):
                return (V+H(i,j))%p
            A = [[l(i,j)*f[(i-j)%n]%p if i!=j else 0 for j in I] for i in I]
            def edge(i,j):
                return A[i][j]*A[j][i]%p
            base = sum(edge(0,i)*edge(*[j for j in (1,2,3) if i!=j])
                       for i in (1,2,3)) - 2*edge(0,1)*edge(0,2)
            y = l(0,a)**2*real2(a,a,b,-a-s) + l(0,s)**2*real2(s,s,-b,-a-s)
            assert det(A,p)==(base-l(0,a+s)*l(a,s)*y)%p
        cases += 1
    return cases


def check_binary(n):
    """Check an independent single-setting determinant certificate.
    Distinct residues imply distinct rational normalized determinants.
    """
    p = 2**61-1
    seen = {}
    for u in product((0,1), repeat=n):
        if bracelet(u)!=u:
            continue
        A = [[0]*n for i in u]
        mass = 1
        for i in range(n):
            m = 13+24*u[i]
            mass = mass*m%p
            A[i][i] -= m
            for j,k in ((i+1,5+26*(u[i]+u[(i+1)%n])),(i+2,24)):
                sign = -1 if j>=n else 1
                j %= n
                A[i][i]+=k
                A[j][j]+=k
                A[i][j]-=sign*k
                A[j][i]-=sign*k
        key = det([[v%p for v in row] for row in A],p)*pow(mass,-1,p)%p
        assert key not in seen, (n,u,seen.get(key))
        seen[key] = u
    print(f'n={n:2d}   {len(seen):5d} bracelets, distinct F(-2) modulo {p}')


if __name__=='__main__':
    if not __debug__:
        raise RuntimeError('Do not disable assertions.')
    for n in range(3,251):
        check_crt(n)
    print('CRT choices OK for n=3..250')
    count = sum(check_cycle(n) for n in range(4,26))
    print(f'Passed {count} nondegenerate four-mode tests for n=4..25, three contrasts each')
    for n in range(3,(int(sys.argv[1]) if len(sys.argv)>1 else 15)+1):
        check_binary(n)


def check_obstruction(p=5):
    """Exhibit equal lower invariants but unequal spectral products.
    Numerical equality of T,Q is checked modulo a prime, with exact analytic
    equality proved separately. The determinant inequality is exact.
    """
    n = p**3
    A = {j*p%n for j in range(-(p//2),p//2+1)}
    s,t = (1,2) if p<11 else (2,4)
    B = {i for i in range(n) if i%(p*p) in (s,p-s)}
    def word(sign):
        return tuple(int(i in A or i in B or i%p==sign*t%p) for i in range(n))
    u,v = word(1),word(-1)
    assert bracelet(u)!=bracelet(v)
    prime, h = field(n)
    z = h*h%prime
    def invariants(u):
        f = [sum(u[i]*pow(z,-i*j,prime) for i in range(n)) % prime for j in range(n)]
        yield f[0]
        for a in range(n):
            yield f[a]*f[-a]%prime
            for b in range(n):
                for k in (1,2):
                    yield (f[a]**k*f[b]*f[(-k*a-b)%n]+f[-a]**k*f[-b]*f[(k*a+b)%n])%prime
    assert all(x==y for x,y in zip(invariants(u),invariants(v)))
    P=2**61-1
    def spectrum(u):
        L = [[0]*n for i in range(n)]
        mass=1
        for i in range(n):
            m=13+24*u[i]
            L[i][i]-=m
            mass=mass*m%P
            for j,k in ((i+1,5+26*(u[i]+u[(i+1)%n])),(i+2,24)):
                sign=-1 if j>=n else 1
                j%=n
                L[i][i]+=k
                L[j][j]+=k
                L[i][j]-=sign*k
                L[j][i]-=sign*k
        return det([[v%P for v in row] for row in L],P)*pow(mass,-1,P)%P
    a,b = spectrum(u),spectrum(v)
    assert a!=b
    print(f'p={p}, n={n}, matching T,Q and magnitudes mod {prime}, distinct F(-2) residues {a} and {b} modulo {P}')


if __name__=='__main__':
    check_obstruction()
    check_obstruction(7)
    check_obstruction(11)

"""Exact modular certificate for the four-/five-entry ordinary Franel results."""
from functools import lru_cache
from math import comb, isqrt


def interp(b, p, e, r, h):
    # Choose an integer simultaneous lift of exponent r mod p^(h-1)
    # and exponent e mod p-1; p^(h-1)=1 mod p-1.
    return pow(b, r + p**(h-1)*((e-r) % (p-1)), p**h)


def signed_row(a, p, q, h):
    N, m = a*p**q, p**h
    u = 1
    yield u
    for j in range(1, N):
        s, k = 0, j
        while k % p == 0:
            s, k = s+1, k//p
        u = u*(1-a*p**(q-s)*pow(k,-1,m)) % m
        yield u
    assert u == (-1)**(N-1) % m


def L(p, a, e, q, r, h):
    P, m = p**q, p**h
    S = sum(interp(b,p,e,r,h+q) for b in signed_row(a,p,q,h+q)) % (P*m)
    assert S % P == 0
    return (1-a*P*r)*(S//P) % m


def A(p, a, e, q, r, h):
    d = 3*q
    z = (L(p,a,e,q,r,h+d)-L(p,a,e,q-1,r,h+d)) % p**(h+d)
    assert z % p**d == 0
    return z//p**d


def moments(p, a, e, r, h):
    m = p**h
    inv = lambda n: pow(n,-1,m)
    w = [interp(comb(a-1,j),p,e,r,h) for j in range(a)]
    S = sum(w) % m
    M = sum((j-(a-1)*inv(2))**2*z for j,z in enumerate(w)) % m
    K = (M-(a*a-1)*inv(24)*S) % m
    # Use the prebalanced formula from the short-anchor theorem, not its factorization.
    c2 = -r*(r-1)*(r+1)*inv(12)
    V = (r*inv(2)*(3-a*r)*M+
         (r*inv(8)*(1-a*a)*(1-a*r)+c2*a*a*(1-3*a*r*inv(2)))*S)*inv(a**3) % m
    return S,K,V


@lru_cache(None)
def harmonic_pair(p):
    m = p*p
    H2 = H4 = 0
    for i in range(1,p):
        t = pow(i,-1,m)**2 % m
        H2 += t
        H4 += t*t
    H2 %= m
    H4 %= m
    assert H2%p == H4%p == 0
    return H2//p,H4//p


def qdigit(b, p, w):
    # b=(numerator,denominator); certify w exactly and return the digit.
    u,v = b
    m = p**(w+1)
    z = (pow(u,p-1,m)*pow(v,1-p,m)-1) % m
    assert z%p**w == 0 and z != 0
    return z//p**w


def slope(p):
    q4 = (pow(4,p-1,p*p)-1)//p
    q6 = (pow(6,p-1,p*p)-1)//p
    return (8*q4-6*q6)%p,6*q6%p


def structural():
    n = 0
    for p in (7,11,13,17,19,23,37,73,149,229):
        for a in (4,5):
            for e in range(0,p-1,2):
                m = p**3
                ai = pow(a,-1,m)
                S,K,V = moments(p,a,e,ai,3)
                assert a**4*V%m == K
                balanced = (3*pow(3,e,p)-13)%p == 0 if a==4 else pow(6,e,p)==6
                assert (K%p==0) == balanced
                if balanced:
                    b = (13**4,3**5) if a==4 else (6,1)
                    x = (pow(b[0],p-1,m)*pow(b[1],1-p,m)-1)%m
                    for w in (1,2):
                        if x%p**w==0 and x%p**(w+1)!=0:
                            Q = qdigit(b,p,w)
                            expected = -13*Q*pow(16,-1,p) if a==4 else -24*Q*pow(5,-1,p)
                            assert K%p**w==0 and K//p**w%p==expected%p
                if a==5 and balanced and S%p==0:
                    gamma,kappa = slope(p)
                    for r in (0,1,2,3,ai):
                        S2,K2,V2 = moments(p,a,e,r,2)
                        x = a*r
                        bracket = (3-x)*kappa*pow(2,-1,p)+gamma*pow(24,-1,p)*(x-1)*(x-2)*(3*x+7)
                        assert S2%p==K2%p==V2%p==0
                        assert S2//p%p == gamma*(r-1)%p and K2//p%p == kappa*(r-1)%p
                        assert a**4*V2//p%p == x*(r-1)*bracket%p
                        n+=1
                n+=1
    assert all(pow(13*pow(3,-1,p),(p-1)//2,p)==p-1 for p in (11,229))
    assert all(pow(6,(p-1)//2,p)==p-1 for p in (7,11,13))
    return n+5


def lift(p,a,e,q,r,d,delta,h):
    r %= p
    for j in range(1,h):
        y = L(p,a,e,q,r,j+1+delta)
        assert y % p**(j+delta) == 0
        r = (r-p**j*(y//p**(j+delta))*pow(d,-1,p)) % p**(j+1)
    assert L(p,a,e,q,r,h+delta)==0
    return r


def short_rows():
    n = 0
    for p,a,e,delta,sigma,digit in (
        (7,4,2,0,6,2),(19,4,16,0,17,12),(19,5,10,0,16,14),(149,5,38,1,128,117),
    ):
        ai = pow(a,-1,p**6)
        h = 5-delta
        roots = [lift(p,a,e,q,ai,-a*sigma,delta,h) for q in (0,1)]
        assert (roots[1]-roots[0])%p**h == p**(h-1)*digit
        assert roots[0]==ai%p**h
        n+=2
    p,a,e = 19,4,16
    d = (moments(p,a,e,p,3)[2]-moments(p,a,e,-p,3)[2])%p**3
    assert d%p==0 and d//p*pow(2,-1,p*p)%(p*p)==13*p
    v = (moments(p,a,e,p,3)[2]+moments(p,a,e,-p,3)[2])%p**3
    assert v==2*p*p*10%p**3
    for q in (1,2):
        for j in (0,1,2,12,18):
            assert A(p,a,e,q,p*j,3)==p*p*(a**4*10*(13*j+10*j*j)%p)
            n+=1
    return n+2


def collapsed_bottom():
    p,a,e = 149,5,38
    m = p**3
    H = sum(pow(j,-2,p**5) for j in range(1,p*p) if j%p) % p**5
    assert H%p**2==0
    eta = H//p**2
    eta4 = harmonic_pair(p)[1]
    assert eta%p==91 and eta4==86
    assert slope(p)==(138,57)
    assert [j for j in range(0,p-1,2) if pow(6,j,p)==6 and pow(4,j,p)==p-4]==[38,112]
    bracket_values = []
    for x in range(p):
        g = (3-x)*57*pow(2,-1,p)+138*pow(24,-1,p)*(x-1)*(x-2)*(3*x+7)
        bracket_values.append(g%p)
    assert all(bracket_values) and (bracket_values[0],bracket_values[5])==(17,120)
    n = 4+p
    for r in (*range(7),pow(a,-1,m)):
        V = moments(p,a,e,r,3)[2]
        v = (a**4*eta*V+p*p*eta4*30*r*(5-5*r))%m
        assert A(p,a,e,1,r,3)==v
        assert A(p,a,112,1,r,3)==v
        n+=2
    for j in range(5):
        # At r=1 an entry contributes exactly its signed ordinary value
        a_w = pow(comb(4,j),e-1,p)
        assert a_w == (-1)**j%p
        n+=1
    assert L(p,a,e,1,1,6)==0
    return n+1


def named():
    p,a,e = 3152573,5,788144
    m = p**3
    assert all(p%d for d in range(2,isqrt(p)+1))
    assert pow(6,e,p)==6 and pow(4,e,p)==p-4
    assert qdigit((6,1),p,2)==100680
    assert qdigit((4,1),p,1)==1123821
    assert slope(p)==(2685422,0)
    ai = pow(a,-1,m)
    S,K,V = moments(p,a,e,ai,3)
    assert S%p==0 and S//p%p==1634750
    assert K%p**2==0 and K//p**2==2669309
    assert K==a**4*V%m and K//p**2==-24*100680*pow(5,-1,p)%p
    assert len({0,1,2,5,-7*pow(3,-1,p)%p})==5
    H,H4 = harmonic_pair(p)
    assert (H,H4)==(1668947,104179)
    d = pow(a*(S//p),-1,p)
    assert H*(K//p**2)*d%p==2766882
    assert (H*(K//p**2)+24*H4)*d%p==1764345
    return 13


def main():
    a,b,c,d = structural(),short_rows(),collapsed_bottom(),named()
    print(f"{a} structural, {b} direct row/splitting, {c} collapsed bottom/cubic, {d} named-prime checks passed.")


if __name__ == "__main__":
    main()

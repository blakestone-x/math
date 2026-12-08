"""Bounded exact checks for the all-q 5-adic corrected Franel separation."""
from functools import lru_cache
from math import comb

P = 5
MAX_Q = 8
MAX_N = P**MAX_Q


def strip(n):
    assert n > 0
    s = 0
    while n % P == 0:
        n //= P
        s += 1
    return s, n


def divmod_p(x, n, modulus):
    """Divide by n, given x modulo P^v_P(n)*modulus and divisible by P^v_P(n)."""
    s, u = strip(n)
    assert x % P**s == 0
    return (x//P**s)*pow(u,-1,modulus)%modulus


def ipower(i, j, mod):
    return pow(i,-j,mod)


def H(K,j,mod):
    return sum(ipower(i,j,mod) for i in range(1,K) if i%P)%mod


def harmonic_checks():
    count = 0
    assert H(5,2,125)==70
    assert H(5,3,25)==20
    assert H(25,2,625)==475
    for s in range(1,5):
        mod = P**(2*s+2)
        for u in range(1,12):
            if u%P==0:
                continue
            K = P**s*u
            a,b,c,d = [H(K,j,mod) for j in range(1,5)]
            assert (2*c+3*K*d)%P**(2*s)==0
            assert (4*a+2*K*b-K**3*d)%mod==0
            assert divmod_p(b,K,25)==((19-5*u*u) if s==1 else 19)%25
            count += 3
    return count+3


@lru_cache(None)
def preweights(q, mod):
    N = P**q
    assert N <= MAX_N
    unit = 1
    ans = [None, unit]
    for k in range(1,N):
        s,u = strip(k)
        step = P**(q-s)*pow(u,-1,mod)
        unit = unit*pow(1-step,-1,mod)%mod
        ans.append(unit)
    assert ans[-1]==1
    return ans


def h_kernel(q,s,u,digits):
    mod = P**digits
    d = q-s
    z = pow(u,-1,mod)
    acc = 0
    for j in range(2,2*digits):
        t,den = strip(j+1)
        power = d*j-t
        if power < digits:
            acc += (1-j)*pow(2*den,-1,mod)*P**power*pow(z,j,mod)
    return acc%mod


def exact_ingredients(q):
    N = P**q
    M = N//P
    mod_h = P**(q+1)
    mod_def = P**(3*q+2)
    w = preweights(q,25)
    w_coarse = preweights(q-1,25)
    c2 = -pow(6,-1,25)%25
    H2 = H4 = 0
    ratio = 1
    OmitS = W3 = retained_h2 = exceptional_top = exceptional_bottom = 0
    retained_original = 0
    checks = 0
    for k in range(1,N):
        if k%5:
            H2 = (H2+ipower(k,2,mod_h))%mod_h
            H4 = (H4+ipower(k,4,5))%5
            Sterm = H2*w[k+1]*ipower(k,1,25)%25
            W3term = w[k]*ipower(k,3,25)%25
            OmitS += Sterm
            W3 += W3term
            ratio = ratio*pow(1-N*pow(k,-1,mod_def),-1,mod_def)%mod_def
        else:
            s,u = strip(k)
            h2avg = divmod_p(H2,k,25)
            orig = (ratio-1)*h_kernel(q,s,u,3*q+2)%mod_def
            assert orig%N**3==0
            orig = orig//N**3*w_coarse[k//5]%25
            retained_original += orig
            LHS = (orig-c2*h2avg*w[k+1])%25
            top = 15*pow(4,-1,25)*ipower(u,2,25)*h2avg if s==q-1 else 0
            bottom = -k*H4*pow(24,-1,25)
            RHS = w[k]*(pow(4,-1,25)*h2avg+top+bottom)%25
            assert LHS==RHS, (q,k,s,u,LHS,RHS)
            retained_h2 += w[k]*h2avg
            exceptional_top += w[k]*top
            exceptional_bottom += w[k]*bottom
            checks += 2
    A = (sum(w[k] for k in range(5,N+1,5)))%25
    assert A%5==0
    assert W3%25==0
    assert OmitS%25==19*A%25
    assert exceptional_top%25==exceptional_bottom%25==0
    assert retained_h2%25==19*(A-1)%25
    assert divmod_p(H(N,2,5**(q+2)),N,25)==19
    return checks+7


def corrected(q,r,h,literal=False):
    N = P**q
    assert N <= MAX_N
    mod = N*P**h
    if literal:
        assert q <= 5
        S = sum(pow((-1)**k*comb(N-1,k),r,mod) for k in range(N))%mod
    else:
        S = sum(pow(pow(x,-1,mod),r,mod) for x in preweights(q,mod)[1:])%mod
    assert S%N==0
    return (1-r*N)*(S//N)%P**h


def defect(q,r,h,literal=False):
    m = 3*q
    z = (corrected(q,r,m+h,literal)-corrected(q-1,r,m+h,literal))%P**(m+h)
    assert z%P**m==0
    return z//P**m


def endpoint_checks():
    count = 0
    for q in range(2,MAX_Q+1):
        assert defect(q,24,4) == 15*25
        assert defect(q,9,3) == 0  # therefore Q_q(9) == 0 mod 25
        count += 2
        if q<=5:
            assert defect(q,24,4,literal=True)==15*25
            assert defect(q,9,3,literal=True)==0
            count += 2
        print(f"q={q}: derivative digit 15 mod 25; exceptional root 9 mod 25")
    return count


def main():
    count = harmonic_checks()+sum(exact_ingredients(q) for q in range(2,6))+endpoint_checks()
    print(f"{count} bounded exact arithmetic checks passed (N <= {MAX_N}).")


if __name__ == "__main__":
    main()

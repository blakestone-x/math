#!/usr/bin/env python3
"""Exact no-network A376466 diagnostics, no rational modular cancellation."""
from math import comb


def val(n, p):
    assert n > 0
    e = 0
    while n % p == 0:
        n //= p
        e += 1
    return e


def rows(N, K, mod):
    """Return positive row; verify independent signed convolution."""
    v = [1]
    term = 1
    for j in range(1, K+1):
        term = term*(N+j-1)//j
        v.append(term % mod)
    a = [comb(N-1,j) % mod for j in range(min(K+1,N))]
    ap = [x*x % mod for x in a]
    asp = [x*(-1)**(j%2) % mod for j,x in enumerate(a)]
    vp = [x*x % mod for x in v]
    r = [sum(ap[j]*v[k-j] for j in range(min(k+1,N))) % mod
         for k in range(K+1)]
    assert r == [sum(asp[j]*vp[k-j] for j in range(min(k+1,N))) % mod
                 for k in range(K+1)]
    return r


def W(N, k, t, mod):
    c = (-1)**((N+k)%2)*comb(N,k)*pow(comb(N+k,k),2,mod)
    return c*t % mod


def main():
    boxes = {
        5: ((1,1),(1,2),(1,7),(2,1),(2,2),(2,6),(3,1),(3,2),(4,1)),
        7: ((1,1),(1,3),(1,9),(2,1),(2,3),(3,1)),
        11:((1,1),(1,2),(1,8),(2,1)),
        13:((1,1),(1,2),(2,1)),
        17:((1,1),(1,4)),
    }
    high = outside = digit = scaled = unit = totals = 0
    print("p | cases  stronger  k>N  v(k)>e  digit  scaled  unit  totals")
    for p, pairs in boxes.items():
        local = [0]*7
        for e,m in pairs:
            assert m%p
            N = m*p**e
            M = N//p
            modulus = p**(3*e)
            K = N+max(2*p+2, N//5)
            rn = rows(N,K,modulus)
            rm = rows(M,K//p,modulus)
            h = 0
            for k in range(K+1):
                if k%p:
                    h = (h+pow(k,-1,modulus))%modulus
                err = rn[k]-(1-N*h)*rm[k//p]
                assert err % p**(2*e) == 0
                local[3] += 1
                if k and k%p==0:
                    f = val(k,p)
                    assert err % p**(2*e+min(e,f)) == 0, (p,e,m,k)
                    local[0] += 1
                    local[1] += k>N
                    local[2] += f>e
            su = st = sm = 0
            for k in range(N+1):
                w = W(N,k,rn[k],modulus)
                if k%p:
                    su += w
                else:
                    assert w == W(M,k//p,rm[k//p],modulus), (p,e,m,k)
                    local[4] += 1
                    sm += w
                st += w
            assert su % modulus == 0
            assert (st-sum(W(M,j,rm[j],modulus) for j in range(M+1))) % modulus==0
            assert (st-sm) % modulus==0
            local[5] += 1
            local[6] += 1
        print(f"{p:2} | {len(pairs):5} " + " ".join(f"{x:7}" for x in local))
        a,b,c,d,f,g,h=local
        outside+=b; high+=c; digit+=d; scaled+=f; unit+=g; totals+=h
    print("aggregate tests: outside, higher depth, digit, scaled, unit, totals:",
          outside, high, digit, scaled, unit, totals)
    p,N,k = 3,6,3
    mod = 27
    modH = sum(pow(j,-1,mod) for j in (1,2))
    assert (rows(N,k,mod)[k]-(1-N*modH)*rows(N//p,k//p,mod)[k//p])%mod==9
    print("p=3 stronger-row counterexample: N=6,k=3,error=9 mod 27")
    values = (1,3,127,9435,866751,89591753,9988439203,1173951006987,
              143456999185855,18063466831218981,2329136571942011877,
              306174745758226208537)
    mod=10**30
    for n in range(1,len(values)):
        row=rows(n,n,mod)
        assert sum(W(n,k,row[k],mod) for k in range(n+1))%mod == values[n]
    print("published terms n=1..11 reproduced; shifted difference n=9 vs.1 is 3 mod 5")


if __name__ == "__main__":
    main()

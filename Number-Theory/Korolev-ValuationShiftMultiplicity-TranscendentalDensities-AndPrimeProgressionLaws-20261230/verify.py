#!/usr/bin/env python3
"""Exact finite diagnostic for the laminar valuation-shift identities.
Run: python3 verify.py (standard library only). Not a proof of transcendence.
"""
from collections import Counter

def valuation(n,q):
    if n == 0:
        return float("inf")
    n = abs(n)
    r = 0
    while n % q == 0:
        n //= q
        r += 1
    return r

def depth(r,q):
    # Only q**t <= r-t can occur.
    t,p,k=0,1,1
    while t < r and p <= r-t:
        k += valuation(r-t,q) == t
        t += 1
        p *= q
    return k

def main():
    shift_tests = child_tests = residue_tests = mult_tests = 0
    for q in range(2,13):
        for N in range(1,14):
            n=q**N
            if (q-1)*n > 100000:
                break
            for r in range((q-1)*n):
                assert depth(r+n,q) == depth(r,q)+(r==N), (q,N,r)
                shift_tests += 1
        for r in range(20):
            assert depth(r+q**r,q) == depth(r,q)+1, (q,r)
            child_tests += 1
        for J in range(1,5):
            Q=q**J
            if Q > 2000:
                break
            for r in range(5*Q):
                assert depth(r,q) >= depth(r%Q,q)
                residue_tests += 1
        X=5000
        # Generate enough n for every minus target <= X.
        # For r>=0 with q**r-r<=X, r<=ceil(log_q(2X))+2.
        R=0
        while q**R-R<=X:
            R+=1
        minus=Counter(); plus=Counter()
        for n in range(1,X+R+1):
            r=valuation(n,q)
            minus[n-r]+=1
            plus[n+r]+=1
        for a in range(1,X+1):
            F=[]; G=[]
            for r in range(R):
                if valuation(a+r,q)==r: F.append(r)
                if valuation(a-r,q)==r: G.append(r)
            assert len(F)==minus[a] and len(G)==plus[a]
            assert [depth(r,q) for r in F]==list(range(1,1+minus[a]))
            assert [depth(r,q) for r in G]==list(range(1,1+plus[a]))
            assert depth(a,q)==1+plus[a]
            mult_tests += 1
    print("PASS exact finite diagnostic")
    print("isolated-shift:",shift_tests,"greedy-child:",child_tests,
          "residue-bound:",residue_tests,"plus/minus multiplicity:",mult_tests)

if __name__ == "__main__": main()


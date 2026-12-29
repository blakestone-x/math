#!/usr/bin/env python3
"""Exact construction and independent cycle/conditional-potential replay."""
from argparse import ArgumentParser
from math import factorial, prod

def build(n):
    if n < 2:
        raise ValueError("n must be >=2")
    L = (n-1).bit_length() + 2
    D = factorial(L)
    A = sum(D // factorial(j) for j in range(L+1))
    F = [list(range(n)) for _ in range(n)]
    G = [list(range(n)) for _ in range(n)]
    weights = [D**n] * n
    unused = set(range(n))
    p = []
    for x in range(n):
        bucket = [0]*n
        for k in range(n):
            bucket[G[k][(x-k)%n]] += weights[k]
        y = min(unused, key=lambda i:(bucket[i],i))
        unused.remove(y)
        p.append(y)
        for k in range(n):
            u = (x-k)%n
            h,t = G[k][u],F[k][y]
            if h == y:
                assert weights[k] % D == 0
                weights[k] = (weights[k]//D)*A
            else:
                F[k][h],G[k][t] = t,h
    return p,A,D,weights

def count_cycles(p,k):
    n=len(p)
    seen=[False]*n
    count=0
    for i in range(n):
        if not seen[i]:
            count += 1
            v=i
            while not seen[v]:
                seen[v]=True
                v=p[(v+k)%n]
    return count

def verify(n):
    p,A,D,W=build(n)
    assert sorted(p)==list(range(n))
    counts=[count_cycles(p,k) for k in range(n)]
    assert W == [A**a * D**(n-a) for a in counts]
    assert sum(W)*factorial(n) <= n*prod(A+j*D for j in range(n))
    return max(counts)

if __name__ == "__main__":
    ap=ArgumentParser()
    ap.add_argument("--max-n",type=int,default=150)
    args=ap.parse_args()
    for n in range(2,args.max_n+1):
        m=verify(n)
        if n <= 20 or n%25==0:
            print(f"n={n}, max cycles={m}")
    print(f"PASS {args.max_n-1} exact constructions with independent replay")

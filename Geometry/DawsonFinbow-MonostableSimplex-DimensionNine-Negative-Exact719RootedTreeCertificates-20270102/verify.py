#!/usr/bin/env python3
"""Exact nine-dimensional monostability exclusion certificate.
Uses Python standard library only. No SDP solver, floating arithmetic or network.
Run: python3 verify.py certificate.json
"""
from fractions import Fraction
from functools import lru_cache
import json, sys
@lru_cache(None)
def add_leaf(t):
    # A rooted unordered tree is a canonical sorted tuple of child trees.
    ans = {tuple(sorted(t + ((),)))}
    for i, c in enumerate(t):
        for d in add_leaf(c):
            ans.add(tuple(sorted(t[:i] + (d,) + t[i+1:])))
    return frozenset(ans)
def encode(t):
    return "(" + "".join(sorted(encode(c) for c in t)) + ")"
trees = {()}
counts = [1]
for n in range(2, 11):
    trees = {t2 for t in trees for t2 in add_leaf(t)}
    counts.append(len(trees))
assert counts == [1,1,2,4,9,20,48,115,286,719]
codes = sorted(encode(t) for t in trees)
assert len(codes) == len(set(codes)) == 719
def parents(code):
    par=[]; stack=[]
    for c in code:
        if c=="(":
            par.append(stack[-1] if stack else -1)
            stack.append(len(par)-1)
        else:
            assert c==")" and stack
            stack.pop()
    assert not stack and len(par)==10 and par[0]==-1
    assert all(0<=par[i]<i for i in range(1,10))
    return par
def matrix(par,w):
    # y_i=x_i (i>=1), x_0=-sum_i y_i.
    # y^T C y=2 sum_i w_i(x_i^2-x_i x_parent(i)).
    C=[[0 for j in range(9)] for i in range(9)]
    assert len(w)==9 and all(type(z) is int and z>=0 for z in w)
    for i in range(1,10):
        z=w[i-1]; p=par[i]
        C[i-1][i-1]+=2*z
        if p==0:
            for j in range(9):
                C[i-1][j]+=z
                C[j][i-1]+=z
        else:
            C[i-1][p-1]-=z
            C[p-1][i-1]-=z
    return C
def exact_pd(C):
    # Exact Schur-complement elimination. Every positive pivot proves PD.
    A=[[Fraction(x) for x in row] for row in C]
    det=Fraction(1)
    for k in range(9):
        q=A[k][k]
        assert q>0
        det*=q
        for i in range(k+1,9):
            for j in range(k+1,9):
                A[i][j]-=A[i][k]*A[k][j]/q
    assert det.denominator==1
    return det.numerator
def verify(weights):
    assert type(weights) is list and len(weights)==719
    dets=[]
    for code,w in zip(codes,weights):
        dets.append(exact_pd(matrix(parents(code),w)))
    assert max(max(w) for w in weights)==113
    assert min(dets)==4
    print("PASS tree counts",counts)
    print("PASS 719 exact positive-definite dual certificates; min determinant",min(dets),"; max integer weight",max(max(w) for w in weights))
if __name__ == "__main__":
    with open(sys.argv[1] if len(sys.argv)>1 else "certificate.json") as f:
        verify(json.load(f))

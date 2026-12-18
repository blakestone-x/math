#!/usr/bin/env python3
"""Verify depth summaries, basis cardinalities, and known exact counting formulas."""
from collections import Counter
from math import comb
from pathlib import Path
import sys

def C(n,k):
    return comb(n,k) if 0<=k<=n else 0

F=[0,1]
for _ in range(36): F.append(F[-1]+F[-2])
def A(n): return sum(C(2*j,j)*2**(n-j) for j in range(n+1))
def R(n): return (3**(n+1)-1)//2 if n>=0 else 0
def S(n): return sum(F[2*j+2] for j in range(n+1))
def U0(n): return C(n+1,6)+sum((j+1)*2**j*C(n-j-1,3) for j in range(n-3))
def count(kind,n):
    if kind=="C0": return A(n)-A(n-1)-4*R(n-1)+2*S(n-1)-U0(n)
    return A(n)-2*A(n-1)+A(n-2)-(2*3**(n-1)-2**n+F[2*n]+C(n,4) if n else 0)

def check(kind,path):
    rows=[]; basis=[]
    for line in path.read_text().splitlines():
        if line.startswith("basis "): basis.append(tuple(map(int,line[6:].split(","))))
        else: rows.append(tuple(map(int,line.split())))
    bound, want = (16,{4:1,5:2,6:3,7:25,8:4}) if kind=="C0" else (15,{5:10,6:22,7:4})
    if len(rows)!=bound+1: raise ValueError(f"{kind}: incomplete run")
    actual=Counter(map(len,basis))
    assert actual==want and len(set(basis))==len(basis), (actual,want)
    for word in basis:
        assert sorted(word)==list(range(1,len(word)+1)), word
    prev=0
    for i,(n,g,t,m) in enumerate(rows):
        assert n==i and t==n*prev and m==actual[n] and g==count(kind,n), (kind,n,g,t,m)
        prev=g
    print(kind, len(basis), "patterns;", rows[-1][2], "tested at depth", bound)
    return sorted(basis,key=lambda word:(len(word),word))

if __name__=="__main__":
    for kind,p in (("C0",sys.argv[1]),("C1",sys.argv[2])): check(kind,Path(p))


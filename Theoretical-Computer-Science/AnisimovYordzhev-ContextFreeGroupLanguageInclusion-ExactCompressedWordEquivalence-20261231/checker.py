#!/usr/bin/env python3
"""Exact finite-group diagnostic for Anisimov/Yordzhev reduction.
Checks productive trimming, local representative equalities and actual
context-test-set evaluations against independent semantic set saturation."""
from itertools import permutations, product
from collections import deque
import random
G=list(permutations(range(3)))
I=(0,1,2)
# Composition order: right action convention; only associativity matters.
def mul(a,b):return tuple(b[a[i]] for i in range(3))
def value(seq):
    x=I
    for a in seq:x=mul(x,a)
    return x
terms={"a":(1,0,2),"b":(1,2,0),"B":(2,0,1),"e":I}
V=("S","A","Bv","Cv")

def semantic(P):
    # Independent exact fixed point of all terminal-yield group images.
    M={a:set() for a in V}
    while True:
        old=sum(map(len,M.values()))
        for a in V:
            for rhs in P[a]:
                options=[tuple(M[x]) if x in M else (terms[x],) for x in rhs]
                for t in product(*options):M[a].add(value(t))
        if sum(map(len,M.values()))==old:return M

def local_and_tests(P):
    # Compute one representative in order of productivity.
    rep={}
    while True:
        old=len(rep)
        for a in V:
            if a in rep:continue
            for rhs in P[a]:
                if all(x in terms or x in rep for x in rhs):
                    rep[a]=value(rep[x] if x in rep else terms[x] for x in rhs)
                    break
        if old==len(rep):break
    if "S" not in rep:return True,True,0
    rules={a:[r for r in P[a] if all(x in rep or x in terms for x in r)]
           for a in rep}
    R=lambda seq:value(rep[x] if x in rep else terms[x] for x in seq)
    # Select one productive terminal context for each reachable variable.
    context={"S":(I,I)};todo=deque(["S"])
    while todo:
        a=todo.popleft();u,v=context[a]
        for rhs in rules[a]:
            for i,b in enumerate(rhs):
                if b in rep and b not in context:
                    context[b]=(mul(u,R(rhs[:i])),mul(R(rhs[i+1:]),v))
                    todo.append(b)
    local=(rep["S"]==I and all(rep[a]==R(r)
                              for a in context for r in rules[a]))
    tests=[rep["S"]]
    for a,(u,v) in context.items():
        tests.append(value((u,rep[a],v)))
        tests.extend(value((u,R(r),v)) for r in rules[a])
    return local,all(x==I for x in tests),len(tests)

rng=random.Random(20261231)
counts={"yes":0,"no":0,"empty":0};max_tests=0
for _ in range(1200):
    P={a:[tuple(rng.choice(V+tuple(terms)) for _ in range(rng.randrange(4)))
          for _ in range(rng.randrange(5))] for a in V}
    sem=semantic(P);expected=sem["S"]<={I}
    actual,actual_test,nt=local_and_tests(P)
    assert expected==actual==actual_test,(P,sem,actual,actual_test)
    counts["yes" if expected else "no"]+=1
    counts["empty"]+=not sem["S"]
    max_tests=max(max_tests,nt)
    assert nt<=1+len(V)+sum(map(len,P.values()))
print("PASS 1200 exact S3-grammar checks:",counts,"max compressed context tests",max_tests)

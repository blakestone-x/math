"""Exact finite diagnostic for the 68-to-45 carry mechanism (not full DFA construction)."""
from itertools import product
import random
G=[0,0,11,11,12,12,20,20,21,21,26,26,27,27,29,29,30,30,
38,38,39,39,41,41,42,42,53,53,54,54,62,62,63,63,77,77,
78,78,89,89,90,90,104,104,105,105,107,107,108,108,122,122,123,123,
128,128,129,129,131,131,132,132,143,143,144,144,149,149,150]
T=[0,2,2,4,5,7,8,10,11,13,14,16,17,19,20,22,23,25,
26,28,29,31,32,34,35,37,38,40,41,43,44,46,47,49,50,52,
53,55,56,58,59,61,62,64,65,67,68,70,71,73,74,76,77,79,
80,82,83,85,86,88,89,90,90,90,90,90,90,90,90]
A=[0,1,2,5,8,11,14,15,16,17,20,23,26,29,30]
assert len(G)==len(T)==69
def H(a,r): return G[r]+15*min(T[r],3*a)
def sig(a,r): return H(a,r+1)-H(a,r)
for a in A:
    assert H(a,68)==150+45*a
    assert set(sig(a,r) for r in range(68))<=set(A)
word=[30]
for _ in range(2): word=[sig(a,r) for a in word for r in range(68)]
pref=[0]
for a in word: pref.append(pref[-1]+a)
def digits(n,b,k):
    ds=[]
    for _ in range(k): ds.append(n%b); n//=b
    assert n==0
    return ds[::-1]
def carry_value(v):
    r=k=0; syms=[30]*3; ds=[]
    for a,b,c in zip(*(digits(x,68,3) for x in v)):
        D=150*r+H(syms[0],a)-2*H(syms[1],b)+H(syms[2],c)
        k=45*k+D; ds.append(D)
        r=68*r+a-2*b+c
        syms=[sig(syms[0],a),sig(syms[1],b),sig(syms[2],c)]
        assert abs(r)<=1 and abs(D)<=3150
    assert syms==[word[x] for x in v]
    assert k==pref[v[0]]-2*pref[v[1]]+pref[v[2]]
    # LSD signed-to-ordinary conversion, arbitrary leading padding.
    ds=[0]*4+ds
    md=digits(abs(k),45,len(ds)); sign=-1 if k<0 else 1
    C=0
    for D,e in zip(ds[::-1],md[::-1]):
        assert (C+D-sign*e)%45==0
        C=(C+D-sign*e)//45
        assert abs(C)<=73
    assert C==0
    # Alternative direct exact-target machine.
    B=max(abs(k),72); q=0
    for D in ds:
        q=45*q+D; assert abs(q)<=B
    assert q==k
rng=random.Random(146745)
n=0
for a,b,d in product(range(150),range(150),[-1,0,1]):
    c=2*b-a+d
    if 0<=c<len(word):
        carry_value((a,b,c)); n+=1
for _ in range(50000):
    a,b=rng.randrange(len(word)),rng.randrange(len(word));d=rng.randint(-1,1)
    c=2*b-a+d
    if 0<=c<len(word):
        carry_value((a,b,c)); n+=1
def circ(v): return [[v[(i-j)%4] for j in range(4)] for i in range(4)]
def mv(A,v): return [sum(a*b for a,b in zip(row,v)) for row in A]
v=mv(circ([22,34,31,27]),mv(circ([7,11,4,5]),[-1,0,1,0]))
assert v==[69,33,-69,-33]
print("source auxiliary substitution: all 15 images and 69 prefixes checked")
print("exact sampled three-cut recurrences and signed-digit conversions:",n)
print("repair column product:",v)
print("PASS (finite recurrence and arithmetic diagnostic only)")

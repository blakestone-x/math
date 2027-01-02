#!/usr/bin/env python3
"""Exact integer/rational diagnostics for the symmetric-Hadamard extension.
The analytic proof is independent of this script. All NumPy matrix products
use bounded int64 arithmetic (order at most 512).
"""
from fractions import Fraction as F
from math import isqrt
import numpy as np

def eye(n): return np.eye(n,dtype=np.int64)
def ones(n): return np.ones((n,n),dtype=np.int64)
def check_h(H, symmetric=False):
    n=len(H); I=eye(n)
    assert n<=512 and H.dtype==np.int64
    assert np.all(np.abs(H)==1)
    assert np.array_equal(H@H.T,n*I)
    if symmetric: assert np.array_equal(H,H.T)

def sym_double(H): return np.block([[H,H],[H,-H]])

def paley_prime(q):
    # These finite diagnostics use primes; the proof covers prime powers.
    assert all(q%p for p in range(2,isqrt(q)+1))
    residues={a*a%q for a in range(1,q)}
    C=np.array([[0 if x==y else 1 if (y-x)%q in residues else -1
                 for y in range(q)] for x in range(q)],dtype=np.int64)
    col=np.ones((q,1),dtype=np.int64)
    if q%4==3:
        assert np.array_equal(C@C,ones(q)-q*eye(q))
        S=np.block([[np.zeros((1,1),dtype=np.int64),col.T],[-col,C]])
        H=eye(q+1)+S
        check_h(H);return H
    assert q%4==1
    assert np.array_equal(C@C,q*eye(q)-ones(q))
    B=np.block([[np.zeros((1,1),dtype=np.int64),col.T],[col,C]])
    I=eye(q+1)
    H=np.block([[B+I,B-I],[B-I,-B-I]])
    check_h(H,True);return H

def check_ray(d):
    # Formal coefficient vectors for affine polynomials in t².
    # s²=a-2b+(d+1)t², 2st=b-(d+1)t², u²=b-t².
    for j in range(65):
        b=F(j,64*d);a=1-(d-1)*b
        assert a>=b>=0 and a+(d-1)*b==1
        lo=max(F(0),(2*b-a)/(d+1));hi=b/(d+1)
        assert lo<=hi
        assert lo*(a-2*b+(d+1)*lo)==0
        assert (d+1)*lo<=b==(d+1)*hi
        assert hi*(a-2*b+(d+1)*hi)>=0
        ss=np.array([a-2*b,F(d+1)],dtype=object)
        st=np.array([b,F(-(d+1))],dtype=object)
        uu=np.array([b,F(-1)],dtype=object)
        tt=np.array([F(0),F(1)],dtype=object)
        assert list(uu+tt)==[b,F(0)]
        assert list(uu+ss+st+tt)==[a,F(0)]
        assert list((d+1)*uu+ss)==[F(1),F(0)]
        assert list(uu+ss+d*st+d*d*tt)==[F(1),F(0)]

def check_family(H,G,name):
    check_h(H,True);check_h(G)
    d=len(H)-1;m=len(G)
    assert d==2*m-1 and d>=3
    if H[0,0]==-1:H=-H
    diag=H[0,:]; H=diag[:,None]*H*diag[None,:]
    K=H[1:,1:]
    assert np.array_equal(K@K,(d+1)*eye(d)-ones(d))
    assert np.all(K.sum(axis=1)==-1)
    check_ray(d)
    all_edges=set()
    for x in range(d):
        edges={tuple(sorted(((x+s)%d,(x-s)%d))) for s in range(1,m)}
        vertices=[v for e in edges for v in e]
        assert len(edges)==m-1 and len(set(vertices))==d-1 and x not in vertices
        assert not (all_edges&edges)
        all_edges.update(edges)
    assert len(all_edges)==d*(d-1)//2
    assert 1+(d-1)*F(1,d+1)==F(d,m)
    assert 2*F(d,d+1)==F(d,m)
    assert np.array_equal(G.T@G,m*eye(m))
    print(f"PASS {name}: d={d}, basis size={d*m}, ray grid 65, matching edges={len(all_edges)}")

for q in [5,13,17,29,37,41,53,61]:
    G=paley_prime(q);H=sym_double(G)
    check_family(H,G,"Paley-II")
for h,H in [(2,np.array([[1,1],[1,-1]],dtype=np.int64)),
            (4,np.kron(np.array([[1,1],[1,-1]],dtype=np.int64),
                       np.array([[1,1],[1,-1]],dtype=np.int64))),
            (12,paley_prime(11))]:
    B=np.einsum('il,kj->ijkl',H,H).reshape(h*h,h*h)
    check_h(B,True)
    check_family(sym_double(B),np.kron(H,H),"square")
assert 247==13*19 and 248==8*31
assert 43807==71*617 and 43808==32*37**2
assert 21903==3*7**2*149 and 10951==47*233
assert 5475==3*5**2*73 and 2737==7*17*23
print("PASS explicit composite arithmetic")

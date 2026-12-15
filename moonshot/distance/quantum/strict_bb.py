#!/usr/bin/env python3
"""Independent, exact GF(2) checks for a three-term BB family. No dependencies.

All vectors are packed as Python integers. Rows HX, HZ are generated directly
from monomial shifts. Neither the ranks nor the tests of logical nontriviality
use the decomposition over F4 from the proof.
"""
from collections import Counter
from dataclasses import dataclass
from time import perf_counter

def bits(mask):
    while mask:
        t=mask & -mask
        yield t.bit_length()-1
        mask ^= t

def reduce_by(rows,vector):
    while vector and (p:=vector.bit_length()-1) in rows:
        vector ^= rows[p]
    return vector

def eliminate(matrix):
    rows={}
    for row in matrix:
        r=reduce_by(rows,row)
        if r:
            rows[r.bit_length()-1]=r
    return rows

def support(*positions):
    z=0
    for pos in positions:
        z ^= 1<<pos
    return z

@dataclass
class Graph:
    L:int
    M:int
    neighbors:list

def code(N,M,cover):
    L=(21 if cover else 3)*N
    size=L*M
    A=((0,0),(1,0),(0,1))
    B=((0,0),(7*N+1,0),(14*N,1))
    def pos(block,i,j):
        return block*size + (i%L)*M + (j%M)
    def row(i,j,choice):
        # HX = (A, B), HZ = (B^T, A^T), with x,y positive
        # shifts in the column-vector convention.
        s=1 if choice else -1
        return support(*(pos(b,i+s*d,j+s*e) for b,f in enumerate((B,A) if choice else (A,B)) for d,e in f))
    HX,HZ=([row(i,j,c) for i in range(L) for j in range(M)] for c in (False,True))
    adj=[set() for _ in range(4*size)] # L,R,X,Z
    for k,r in enumerate(HX+HZ,2*size):
        for b in bits(r):
            adj[b].add(k)
            adj[k].add(b)
    assert all(len(a)==6 for a in adj)
    reached={0}
    todo=[0]
    while todo:
        x=todo.pop()
        new=adj[x]-reached
        reached.update(new)
        todo.extend(new)
    assert len(reached)==len(adj)
    for z in HZ:
        parity=set()
        for b in bits(z):
            parity.symmetric_difference_update(x for x in adj[b] if 2*size<=x<3*size)
        assert not parity, 'HX HZ^T != 0'
    # The cover witness is (1+z+z^2, 1+z+z^2).
    # The base witness uses the z^k shifts to realize (omega, omega^2).
    if cover:
        witness=support(*(pos(b,7*N*r,0) for b in (0,1) for r in range(3)))
    else:
        witness=support(*(pos(b,i+N*((b+1-i)%3),0) for b in (0,1) for i in range(N)))
    dual=support(*(pos(1-b,-i,-j) for v in bits(witness)
                   for b,s in [divmod(v,size)] for i,j in [divmod(s,M)]))
    for H,bar in ((HX,witness),(HZ,dual)):
        assert not any((h&bar).bit_count()%2 for h in H)
    Zbasis=eliminate(HZ)
    assert reduce_by(Zbasis,witness)!=0
    rankZ=len(Zbasis)
    del Zbasis
    Xbasis=eliminate(HX)
    assert reduce_by(Xbasis,dual)!=0
    rankX=len(Xbasis)
    k=2*size-rankX-rankZ
    assert rankX==rankZ
    assert k == (4+12*min(N,M&-M) if cover else 4)
    assert witness.bit_count()==dual.bit_count()==(6 if cover else 2*N)
    print(f'  lattice {L} x {M}, physical {2*size}, rankX={rankX}, rankZ={rankZ}, k={k}, witness weights {witness.bit_count()}/{dual.bit_count()}, connected {len(reached)} vertices',flush=True)
    return Graph(L,M,adj)

def verify(j,M):
    N=4**j
    assert j>=1 and M>=N and M%21==0
    clock=perf_counter()
    base=code(N,M,False)
    top=code(N,M,True)
    def project(v):
        b,s=divmod(v,top.L*M)
        return b*base.L*M+s%(base.L*M)
    assert Counter(map(project,range(len(top.neighbors))))==dict.fromkeys(range(len(base.neighbors)),7)
    for v,adj in enumerate(top.neighbors):
        projected=[project(w) for w in adj]
        assert len(projected)==len(set(projected))
        assert set(projected)==base.neighbors[project(v)]
    print(f'  7-cover verified at every vertex ({perf_counter()-clock:.3f}s)',flush=True)

if __name__=='__main__':
    for j,M in ((1,21),(2,21),(1,42),(1,84)):
        verify(j,M)

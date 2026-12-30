#!/usr/bin/env python3
"""Exact finite certificates for the S6/A6 and S7/A7 pair-action lattices."""
from itertools import permutations
from math import prod
import numpy as np
from sympy import Matrix
from sympy.matrices.normalforms import hermite_normal_form
from sympy.polys.matrices import DomainMatrix

def projected(n, expected):
    perms = np.array(list(permutations(range(n))), dtype=np.int16)
    pairs = list(permutations(range(n), 2))
    pivots = {}
    rows = []
    for a,b in pairs:
        for u,v in pairs:
            R = ((perms[:,a] == u) & (perms[:,b] == v)).astype(np.int32)
            x = int.from_bytes(np.packbits(R,bitorder='little').tobytes(),'little')
            while x:
                j = x.bit_length()-1
                if j in pivots:
                    x ^= pivots[j]
                else:
                    pivots[j] = x
                    rows.append(R)
                    break
    assert len(rows) == expected
    parity = np.zeros(len(perms),dtype=np.int32)
    for i in range(n):
        for j in range(i+1,n):
            parity ^= (perms[:,i] > perms[:,j])
    A = np.array(rows,dtype=np.int32)
    return A,A[:,parity==0]

def independent_columns(A,q):
    B = A.copy() % q
    cols=[]; r=0
    for j in range(B.shape[1]):
        nz=np.nonzero(B[r:,j])[0]
        if not len(nz):
            continue
        h=int(nz[0])+r
        B[[r,h]]=B[[h,r]]
        B[r,:]=B[r,:]*pow(int(B[r,j]),-1,q)%q
        B[r+1:,:]=(B[r+1:,:]-B[r+1:,j,None]*B[r,:])%q
        cols.append(j);r+=1
        if r==B.shape[0]:break
    return cols

def main():
    A,E=projected(6,207)
    print('S6 selected rows:',A.shape[0],flush=True)
    cols=independent_columns(E,5)
    assert len(cols)==207
    D=abs(int(DomainMatrix.from_Matrix(Matrix(E[:,cols].tolist())).det()))
    assert D==2**17*3**19
    print('A6 full minor determinant:',D,flush=True)
    # Independent mod-4 minor: 206 odd pivots, final entry 2.
    cols2=independent_columns(E,2)
    assert len(cols2)==206
    B=E.copy()%4
    r=0
    for j in cols2:
        h=int(np.nonzero(B[r:,j]%2)[0][0])+r
        B[[r,h]]=B[[h,r]]
        B[r,:]=B[r,:]*pow(int(B[r,j]),-1,4)%4
        B[r+1:,:]=(B[r+1:,:]-B[r+1:,j,None]*B[r,:])%4
        r+=1
    extra=next(j for j in range(E.shape[1]) if j not in set(cols2) and B[-1,j]==2)
    assert extra==198
    print('A6 minor determinant = 2 mod 4; extra column:',extra,flush=True)
    # The two minor tests suffice: index divides 2*3^19.
    # Optional exact HNF sharpens the local projected index.
    H=hermite_normal_form(Matrix(E.tolist()),D=D)
    assert H.shape==(207,207)
    assert H.is_upper
    index=abs(prod(int(H[i,i]) for i in range(207)))
    assert index==2*3**18
    print('A6 projected index in Z^207:',index,flush=True)
    A,E=projected(7,458)
    print('S7 selected rows:',A.shape[0],flush=True)
    r=len(independent_columns(E,3))
    assert r==458
    print('A7 projected rank modulo 3:',r,flush=True)
    print('ALL EXACT LOCAL CERTIFICATES PASS',flush=True)

if __name__=='__main__': main()

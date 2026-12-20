"""Exact modular witnesses for seven and eight anchors, with free position changes."""
from itertools import combinations
import numpy as np
from gravity_check import kernel,eta
from erasure_check import modular_rank

V=np.array([[0,0,0,0],[8,-3,4,7],[19,5,-8,-6],[31,4,-3,13],
            [38,-9,-13,2],[47,7,-2,11],[64,-10,-8,-1],[71,3,-4,6],
            [77,-3,8,12],[87,1,-6,11],[99,-7,-4,-9],[113,-4,10,-2],
            [117,5,6,3],[136,5,-6,13],[141,3,7,-14],[152,-6,13,0]],dtype=np.int64)
for anchor in range(7):
    X=np.delete(V[:7],anchor,axis=0)-V[anchor]
    squares=np.array([np.outer(x,x)[np.triu_indices(4)] for x in X])
    assert modular_rank(squares)==6
for a in (7,8):
    rows=[]
    K=kernel(V,clock=True)
    for i,j in combinations(range(len(V)),2):
        if i>=a:
            continue
        v=np.zeros_like(V)
        v[i]=2*eta@(V[j]-V[i])
        v[j]=-v[i]
        rows.append(np.r_[v.ravel(),K[i,j]])
    M=np.array(rows)
    r=modular_rank(M[:,:-20])
    s=modular_rank(M)
    print('Anchor count',a,'pairs',len(M),'position rank',r,'extra rank',s-r)
    assert r==4*len(V)-10
    assert s-r==19+(a==8)
print('Witness checks only. The upper bound at seven anchors uses the five-dimensional argument.')

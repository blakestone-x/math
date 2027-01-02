#!/usr/bin/env python3
import json
from itertools import product
from collections import Counter

def prune(P):
    out=[];least=None
    for a,b in sorted(set(P)):
        if least is None or b<least:
            out.append((a,b));least=b
    return tuple(out)

def mul(A,B):
    return prune((a+c,b+d) for a,b in A for c,d in B)

def power(A,n):
    R=((0,0),)
    for i in range(n):R=mul(A,R)
    return R

def killed(pt,B):
    return any(a<=pt[0] and b<=pt[1] for a,b in B)

counter=Counter()
for r in range(2,19):
    for L in range(r,r+9):
        A=(L*r,0);B=(L+1,r-1);C=(0,r)
        I=prune((A,B,C));Q=tuple((L*(r-j),j) for j in reversed(range(r+1)))
        assert len(I)==3 and len(Q)==r+1
        assert min(a+b for a,b in I)==r
        assert B==(Q[1][0]+1,Q[1][1])
        assert mul(Q,Q)==mul(I,Q)
        counter['sharp_parameters']+=1
        for d in range(1,r+3):
            P=power(I,d);M=mul(P,((0,1),(1,0)))
            assert len(power(Q,d))==1+d*r
            for aa in range(d+1):
                for bb in range(d-aa+1):
                    cc=d-aa-bb
                    pt=(aa*A[0]+bb*B[0],bb*B[1]+cc*C[1])
                    assert killed(pt,M)==(bb>=r)
                    counter['exact_monomial_survival']+=1
            for j in range(1,min(d,r)+1):
                choices=[a for a in range(j+1) if j<=r*a and L*r*a<=(L+1)*j]
                assert bool(choices)==(j>=r)
                counter['interval_integer_comparisons']+=1
print(json.dumps(counter,indent=2,sort_keys=True))

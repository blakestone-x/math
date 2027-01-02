#!/usr/bin/env python3
"""Exact supplementary binary-linear-algebra checks; not a proof."""
from functools import lru_cache

@lru_cache(None)
def P(k, r):
    # Hollmann--Tolhuizen Definition 2.5
    if k == r:
        return tuple(tuple(int(i == j) for j in range(r)) for i in range(k))
    if r < k:
        return P(r, r) + P(k-r, r)
    return tuple(x+y for x,y in zip(P(k,k),P(k,r-k)))

def rank(rows):
    pivots = {}
    for w in rows:
        while w:
            i = w.bit_length()-1
            if i in pivots:
                w ^= pivots[i]
            else:
                pivots[i] = w
                break
    return len(pivots)

def shift(w,j,n):
    return ((w<<j)|(w>>(n-j))) & ((1<<n)-1)

def test(p):
    assert pow(2,p-1,p)==1 and all(pow(2,j,p)!=1 for j in range(1,p-1))
    d=p-1
    patterns=shifts=0
    for a in range(1,d-1):
        b=d-a
        Q=P(b,p-b)
        E=[(1<<i) | sum(v<<(b+j) for j,v in enumerate(row))
           for i,row in enumerate(Q)]
        odd=next((w for w in E if w.bit_count()%2),None)
        W=E[:b-1] if odd is None else [
            w^odd if w.bit_count()%2 else w for w in E if w != odd]
        U=[(1<<i)|1 for i in range(1,a+1)]
        assert rank(U)==a and rank(W)==b-1
        Hs=[]
        for j in range(p):
            H=U+[shift(w,j,p) for w in W]
            assert rank(H)==d-1
            Hs.extend(H)
            shifts+=1
        assert rank(Hs)==d
        patterns+=1
    return patterns,shifts

if __name__=="__main__":
    total=[0,0]
    for p in [5,11,13,19,29,37,53,59,61]:
        counts=test(p)
        print(p,*counts)
        total=[a+b for a,b in zip(total,counts)]
    print("TOTAL",*total)
    assert total==[260,12036]

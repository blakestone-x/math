#!/usr/bin/env python3
"""Exact finite diagnostic, separate from the all-parameter proof."""
from itertools import combinations, permutations
from math import comb

def descendants(k):
    # Build the literal Mycielski graph, retaining ancestry labels.
    v=[('u',0),('v',0)]
    e={frozenset(v)}
    for j in range(k):
        oldv=v
        v=[(a,m | (s<<j)) for a,m in oldv for s in (0,1)]
        e2=set()
        for x,y in map(tuple,e):
            for b,c in ((0,0),(0,1),(1,0)):
                e2.add(frozenset(((x[0],x[1]|(b<<j)),(y[0],y[1]|(c<<j)))))
        z=(f'apex{j}',0)
        for a,m in oldv:
            e2.add(frozenset((z,(a,m|(1<<j)))))
        v.append(z);e=e2
    base=[x for x in v if x[0] in ('u','v')]
    assert len(base)==2**(k+1)
    count=0
    for x,y in combinations(base,2):
        intended=x[0]!=y[0] and not (x[1]&y[1])
        assert (frozenset((x,y)) in e)==intended
        count+=1
    return count

def markers(n):
    # Independent explicit construction: all ordered pairs of binary positions.
    # A marker records the two bits of the color at those positions.
    l=(n-1).bit_length()
    return [sum(1 << (4*(i*l+j)+2*((c>>i)&1)+((c>>j)&1))
                for i in range(l) for j in range(l)) for c in range(n)]

def gray_filter(n,r):
    # Independent Gray enumeration; doesn't use the manuscript's recursion.
    return [g for i in range(1<<n) if (g:=i^(i>>1)).bit_count()==r]

def check_family(n,r,M):
    A=gray_filter(n,r)
    N=comb(n,r)
    assert len(A)==len(set(A))==N
    assert all((a^b).bit_count()==2 for a,b in zip(A,A[1:]+A[:1]))
    colors=[sum(i+1 for i in range(n) if a>>i&1)%n for a in A]
    T=[a|(M[c]<<n) for a,c in zip(A,colors)]
    assert len(T)==len(set(T))==N
    num_right=N if N>=3 else N-1
    full=(1<<(n+max(M).bit_length()))-1
    R=[full^(T[i]|T[(i+1)%N]) for i in range(num_right)]
    assert len(R)==len(set(R))
    for i,w in enumerate(R):
        assert {j for j,t in enumerate(T) if not t&w}=={i,(i+1)%N}
    return N,num_right

def main():
    pairs=sum(descendants(k) for k in range(9))
    triples=cases=left=right=0
    for n in range(2,13):
        M=markers(n)
        assert max(M).bit_length()<=16*(n-1).bit_length()
        for a,d,c in permutations(range(n),3):
            assert M[c]&~(M[a]|M[d])
            triples+=1
        for r in range(1,n):
            N,R=check_family(n,r,M)
            cases+=1;left+=N;right+=R
    assert 8*7**16<8**16
    for k in range(256,100000):
        n=k-16*(k-1).bit_length()
        assert n>=3 and n+16*(n-1).bit_length()<=k
    print(f"PASS descendant_pairs={pairs} marker_triples={triples} layer_cases={cases} left_vertices={left} right_vertices={right} parameter_values={100000-256}")
if __name__=='__main__': main()

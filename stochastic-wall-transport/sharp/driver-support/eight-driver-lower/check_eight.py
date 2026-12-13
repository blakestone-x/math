"""Exact finite lattice checks for Eight.tex. Python 3.9+, standard library."""
from itertools import product, combinations
from collections import Counter
from math import isqrt

def shell(t):
    n = isqrt(t)
    return {(i,j,k) for i,j,k in product(range(-n,n+1),repeat=3)
            if i*i+j*j+k*k == t}

def add(x,y):
    return tuple(a+b for a,b in zip(x,y))

def sub(x,y):
    return tuple(a-b for a,b in zip(x,y))

def typ(x):
    return tuple(sorted(map(abs,x)))

def differences(S):
    return {sub(x,y) for x,y in product(S, repeat=2) if x != y}

def endpoints(x,H):
    return {y for y in H if sub(add(x,x),y) in H}

def midpoints(L,H):
    return {x for x in L if endpoints(x,H)}

def collision_set(x,H,L):
    return {(y,d) for y in H if y!=x for d in L if sub(add(x,d),y) in L}

def counts(S):
    return dict(sorted(Counter(map(typ,S)).items()))

def main():
    P,D,A,Q,B = map(shell, (32,33,441,2466,2467))
    sizes = list(map(len,(P,D,A,Q,B)))
    assert sizes == [12,48,270,720,168]
    print('shell sizes',sizes)
    U,V = midpoints(A,Q), midpoints(A,B)
    assert counts(U) == {(0,0,21):6,(7,14,14):24}
    assert counts(V) == {(0,0,21):6,(6,9,18):48}
    assert not differences(U|V) & differences(P)
    print('441 midpoints of 2466, 2467',counts(U),counts(V))
    print('no nonzero difference shared by their union and shell 32')
    assert not midpoints(D,A) and not midpoints(D,B)
    F = set().union(*(endpoints(d,Q) for d in D))
    assert counts(F) == {(9,9,48):24,(13,19,44):48,(21,27,36):48,(28,29,29):24}
    assert not any(collision_set(x,Q,P) for x in F)
    print('33 midpoints absent for 441 and 2467')
    print('2466 endpoints over 33',counts(F),'no cross collision with 32')
    assert not midpoints(P,B)
    print('32 midpoints absent for 2467')
    E = midpoints(Q,B)
    assert counts(E) == {(0,21,45):24}
    assert all(len(endpoints(x,B)) == 2 for x in E)
    print('2466 midpoints of 2467',counts(E),'one unordered chord each')
    e = (1,0,0)
    H = endpoints(e,B)
    assert H == {add(x,e) for x in E if x[0]==0}
    assert len(H)==8
    assert not any(collision_set(x,B,P) for x in H)
    print('2467 endpoints over e',len(H),'no cross collision with 32')
    mixed = 0
    for x,y in combinations(H,2):
        if add(x,y)==add(e,e):
            continue
        assert {z for z in B if sub(add(x,y),z) in B} == {x,y}
        mixed += 1
    assert mixed==24
    print('mixed sums unique up to order',mixed)
    for x in H:
        pairs = collision_set(x,B,D)
        assert len(pairs)==6
        assert sum(y==sub(x,add(e,e)) for y,d in pairs)==4
        assert all((y==sub(x,add(e,e)) and d[0]==-1) or (y[0]==9 and d[0]==4)
                   for y,d in pairs)
    print('per endpoint, 33 cross collisions: 4 with x-2e and d1=-1, 2 with y1=9 and d1=4')
    print('PASS')

if __name__ == '__main__':
    if not __debug__:
        raise RuntimeError('run without -O')
    main()

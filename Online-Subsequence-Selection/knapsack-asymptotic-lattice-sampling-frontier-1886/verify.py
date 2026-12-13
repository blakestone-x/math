#!/usr/bin/env python3
"""Rational finite analogues only. No continuum or statistical inference."""
from fractions import Fraction as F
from random import Random

rng = Random(1886)

def solve(mat, rhs):
    aug = [list(row)+[b] for row,b in zip(mat,rhs)]
    for i in range(len(aug)):
        # I-1_S G is nonsingular; use pivoting nevertheless.
        j = next(j for j in range(i,len(aug)) if aug[j][i])
        aug[i],aug[j] = aug[j],aug[i]
        aug[i] = [x/aug[i][i] for x in aug[i]]
        for j in range(len(aug)):
            if i != j:
                k = aug[j][i]
                aug[j] = [x-k*y for x,y in zip(aug[j],aug[i])]
    return [row[-1] for row in aug]

def inner(v,w):
    return sum(a*b for a,b in zip(v,w))

def conv(v,w):
    n = len(v)
    return [sum(v[i-j]*w[j] for j in range(n)) for i in range(n)]

def lap(v):
    return [v[i-1]-2*v[i]+v[(i+1)%len(v)] for i in range(len(v))]

def prob(v):
    m = sum(v)
    return [F(x,m) for x in v]

def trial(h, mode):
    n = 2*h
    ran = range(n)
    dist = [min(i,n-i) for i in ran]
    if mode == 0:
        g = prob([(h+1-d)**2 for d in dist])
    elif mode == 1:
        g = prob([1 for d in dist])
    else:
        raw = [rng.randrange(1,32) for _ in range(h+1)]
        g = prob([raw[d] for d in dist])
    # K has discrete Laplacian g-delta with arbitrary high offset.
    K = [F(n), F(n)+(g[0]-1)/2]
    for i in range(1,n-1):
        K.append(2*K[i]-K[i-1]+g[i])
    assert lap(K) == [g[i]-int(i==0) for i in ran]
    assert K == [K[-i] for i in ran]
    assert min(K)>0 and all(K[i]>K[i+1] for i in range(h))
    mean = sum(K)/n
    # Unit mass problem, endpoints and all interior integer holes.
    pairs = [(mean,mean)]
    sl = []
    for a in range(1,h):
        S = [i for i in ran if dist[i]>=a]
        mat = [[int(i==j)-(g[i-j] if i in S else F(0)) for j in ran] for i in ran]
        m = prob(solve(mat,[F(int(dist[i]==a),2) for i in ran]))
        v = solve(mat,[F(int(i==0)) for i in ran])
        assert all((m[i]>0)==(i in S) and m[i]>=0 for i in ran)
        assert all((v[i]>0)==(i in S or i==0) and v[i]>=0 for i in ran)
        assert v[0]==1
        u = conv(K,m)
        w = conv(K,v)
        assert min(u)==u[0] and all(u[i]==max(u) for i in S)
        # The discrete dual plateau includes its adjacent lattice sites.
        assert all(w[i]==min(w) for i in S)
        V = sum(v)-1
        assert V>0 and inner(m,w)==inner(u,v)==min(w)==u[0]+V*max(u)
        pairs.append((u[0],max(u)))
        sl.append((min(w),V))
    pairs.append((K[h],K[0]))
    for (q,z),(r,y) in zip(pairs,pairs[1:]):
        assert q>r and z<y
    assert all(A>B for (_,A),(_,B) in zip(sl,sl[1:]))
    tests=0
    for q,z in pairs:
        for D,V in sl:
            assert q+V*z>=D
            tests+=1
    for _ in range(8):
        m = prob([rng.randrange(1,100) for _ in ran])
        w = conv(K,m)
        for D,V in sl:
            assert w[0]+V*max(w)>=D
            tests+=1
        t = [F(rng.randrange(-9,10)) for _ in ran]
        w = conv(K,t)
        assert 0<=inner(w,w)<=sum(K)*inner(w,t)
        assert inner(w,t)>0 or all(x==0 for x in t)
    return h-1,tests,8

def main():
    out = [trial(h,j) for h in range(2,11) for j in range(3)]
    print("rational cyclic models:",len(out))
    print("primal/dual pairs, supporting inequalities, energy tests:",
          *(sum(t[i] for t in out) for i in range(3)))
    print("PASS finite analogues only; no continuum error claims.")

if __name__ == "__main__":
    main()

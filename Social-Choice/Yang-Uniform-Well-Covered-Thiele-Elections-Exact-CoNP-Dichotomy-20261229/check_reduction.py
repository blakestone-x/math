"""Supplemental exhaustive sanity check of the signed quadratic reduction.
Proof of the general theorem is symbolic and does not depend on this script.
"""
from itertools import combinations
def check(n, edges, h):
    b, B = n+1, n+2
    T, z = b+B, n
    a = [-1]*n + [1-2*h*h] + [0]*B
    w = [[0]*T for _ in range(T)]
    for i,j in combinations(range(n),2):
        w[i][j] = w[j][i] = -4-2*((i,j) in edges)
    for i in range(n):
        w[i][z] = w[z][i] = 4*h-1
    M0 = 1+max(abs(a[i])+sum(abs(w[i][j]) for j in range(b)) for i in range(b))
    R = 2*M0+1
    mass = sum(map(abs,a)) + sum(abs(w[i][j]) for i,j in combinations(range(b),2))
    mass += B*R*sum(range(1,b+1))
    H = 2*mass+1
    for i in range(b):
        for x in range(b,T):
            w[i][x] = w[x][i] = -H+R*(i+1)
    D = T*T+1
    # Build every exact score incrementally by removing the lowest set bit.
    scores = [0]*(1<<T)
    best = [None]*(T+1)
    best[0] = 0
    for mask in range(1,1<<T):
        bit = mask & -mask
        i = bit.bit_length()-1
        rest = mask ^ bit
        value = a[i]*D+i+1
        while rest:
            other = rest & -rest
            j = other.bit_length()-1
            value += D*w[i][j]
            rest ^= other
        scores[mask] = scores[mask^bit]+value
        q = mask.bit_count()
        if best[q] is None or scores[mask]>best[q]:
            best[q]=scores[mask]
    mask=0
    bad=[]
    for q in range(1,T+1):
        choices=sorted(((scores[mask|1<<i],i) for i in range(T) if not (mask>>i&1)),reverse=True)
        assert len(choices)==1 or choices[0][0]>choices[1][0], (n,edges,h,q,"tie")
        mask |= 1<<choices[0][1]
        if scores[mask] < best[q]:
            bad.append(q)
    yes=any(all(e not in edges for e in combinations(S,2)) for S in combinations(range(n),h))
    assert bad==([h+1] if yes else []),(n,edges,h,bad)
    return yes

tests=yes=0
for n in (2,3,4):
    pairs=list(combinations(range(n),2))
    for edge_mask in range(1<<len(pairs)):
        edges={e for i,e in enumerate(pairs) if edge_mask>>i&1}
        for h in range(2,n+1):
            yes += check(n,edges,h)
            tests += 1
print(f"PASS: {tests} graph/target pairs; independent-set yes={yes}, no={tests-yes}.")
print("All greedy rounds unique; failing sizes exactly {h+1} for yes, empty for no.")

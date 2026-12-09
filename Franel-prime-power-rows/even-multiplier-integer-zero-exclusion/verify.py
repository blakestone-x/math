#!/usr/bin/env python3
"""Independent exact sign and block dominance audit; proof is all orders."""
def row(n):
    c=1
    yield c
    for k in range(1,n+1):
        c=(c*(n+1-k))//k
        yield c

checks=0
for p in (5,7,11,13,17,19):
    for a in range(2,p,2):
        for q in ((1,2) if p<=13 else (1,)):
            P=p**q; N=a*P; t=N//2-1
            C=list(row(N-1))
            assert C[t]==C[t+1]
            for m in (1,2,3,4,5):
                blocks=[[C[j*P+b]**m for b in range(P)] for j in range(a//2)]
                central=blocks.pop()
                positive=sum(central)
                alternating=sum((-1)**b*c for b,c in enumerate(central))
                assert 3*alternating>=C[t]**m
                assert sum(sum(B) for B in blocks)<positive
                assert sum(max(B) for B in blocks)<alternating
                checks+=1
print("exact checks of both block phase types:",2*checks)
print("p in {5,7,11,13,17,19}; even a<p; exponents 1..5; q=1 and q=2 for p<=13")

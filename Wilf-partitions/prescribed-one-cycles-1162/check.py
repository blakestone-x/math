"""Finite integer checks for the prescribed-one-cycle construction."""
from itertools import combinations,permutations
from collections import Counter
from math import prod,factorial

nt=0
for k in range(1,17):
    for f in range(k%2,k+1,2):
        A=f*(f*f-1)//6
        for S in combinations(range(1,k+1),f):
            z=[i-(k-f)//2-j for j,i in enumerate(S,1)]
            cost2=sum((2*i-k-1)**2 for i in S)
            assert cost2>=2*A+4*sum(t*t for t in z)
            if not any(z): assert cost2==2*A
            nt+=1
print('PASS: centered one-cycle cost on',nt,'fixed subsets')

nt=0
for q,L in ((2,2),(3,2),(4,2),(2,4),(3,3)):
    counts=Counter()
    for p in permutations(range(q*L)):
        row=[0]*(q*q)
        for i,j in enumerate(p): row[(i//L)*q+j//L]+=1
        counts[tuple(row)]+=1
    for table,v in counts.items():
        assert v*prod(map(factorial,table))==factorial(L)**(2*q)
        nt+=1
print('PASS: bipartite allocation count on',nt,'tables')

ncase=nflip=0
for s2 in range(1,7):
    for p in permutations(range(s2)):
        for f in range(10):
            for d in (1,3,5):
                k=d+1+2*s2+f
                left=list(range(d+1,d+s2+1))
                middle=list(range(d+s2+1,d+s2+f+1))
                right=list(range(k-1,k-1-s2,-1))
                assert sum((2*i-k)**2 for i in middle)==f*(f*f-1)//3+f*d*d
                assert all(left[i]+right[p[i]]-(k+d)==i-p[i] for i in range(s2))
                for parity in range(1+(f>0)):
                    n=10*k**3+parity
                    F=middle.copy()
                    R=right.copy()
                    if sum(F)%2!=parity:
                        F[-1],R[-1]=R[-1],F[-1]
                        nflip+=1
                    pairs=[(a,a+1) for a in range(2,d,2)]+[(a,R[p[i]]) for i,a in enumerate(left)]
                    W=1+sum(j*j for j in F)+2*sum(a*b for a,b in pairs)
                    assert (n-W+1)%2==0
                    v=(n-W+1)//2
                    assert v>k and W+2*v-1==n
                    pairs.append((1,v))
                    assert set(F+[x for ab in pairs for x in ab])==set(range(1,k))|{v}
                    assert len(F)==f and 2*len(pairs)+len(F)==k
                    ncase+=1
print('PASS: exact fillers on',ncase,'constructions, including',nflip,'parity exchanges')

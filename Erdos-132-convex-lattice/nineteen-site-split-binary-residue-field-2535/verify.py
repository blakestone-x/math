"""Exact checks of the two-radius combinatorics and ALL ordered split boards."""
from itertools import product, combinations
from math import comb

def det(M):
    (a,b,c),(d,e,f),(g,h,i)=M
    return a*(e*i-f*h)-b*(d*i-f*g)+c*(d*h-e*g)
assert abs(det([(1,-1,-1),(-1,1,-1),(-1,-1,1)])) == 4

# A positive-weight constant-sum collection of subsets is an antichain.
masks=range(16)
ants=[]
for s in combinations(masks,5):
    if all((x&y) not in (x,y) for x,y in combinations(s,2)):
        assert all(x.bit_count()==2 for x in s)
        # Equal sums for these 5 pairs force equality of all four weights:
        # two indices are equal if joining both to a third gives two pairs.
        reached={0}
        for _ in range(4):
            reached|={a for a,b,c in product(range(4),repeat=3)
                       if b in reached and len({a,b,c})==3
                       and ((1<<a)|(1<<c)) in s and ((1<<b)|(1<<c)) in s}
        assert len(reached)==4
        ants.append(s)
assert len(ants)==6
print("five-member antichains:",len(ants))

def feasible(x,y):
    u,v=sorted((x,y))
    if u<=1: return True
    if u==2: return v<=8
    if u==3: return v<=6
    return u==4 and v<=5

def sym(a,b,c,d):
    return {(a,b,c,d),(d,c,b,a),(b,a,d,c),(c,d,a,b),
            (a,c,b,d),(d,b,c,a),(b,d,a,c),(c,a,d,b)}

def boards(n):
    for a,b,c in product(range(n+1),repeat=3):
        d=n-a-b-c
        if d>=0: yield a,b,c,d

B=list(boards(19))
assert len(B)==comb(22,3)
C=[p for p in B if max(p[0]+p[1],p[0]+p[2],p[1]+p[3],p[2]+p[3])<=13]
G=[(a,b,c,d) for a,b,c,d in C if feasible(a,d) and feasible(b,c)]
U={(a,b,c,d) for a,b,c,d in G if a*d+b*c>=21}
assert U==sym(8,5,4,2)
assert all(a*d+b*c==36 for a,b,c,d in U)
assert all(8 in (a,d) and 2 in (a,d) or 8 in (b,c) and 2 in (b,c)
           for a,b,c,d in U)
print("ordered boards / row cap / cross caps / root >=21:",len(B),len(C),len(G),len(U))
print("surviving orbit:",sorted(U))
print("two rich labels: 36 < 40; including D: K(8,2) impossible")

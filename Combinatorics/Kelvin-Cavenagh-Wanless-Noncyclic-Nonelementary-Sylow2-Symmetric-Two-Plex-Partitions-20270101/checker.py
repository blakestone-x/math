# Exact finite witnesses; no solver dependency.
from itertools import product,permutations
from collections import Counter
H=list(product(range(2),range(4)))
def add(a,b):
    return H.index(((H[a][0]+H[b][0])%2,(H[a][1]+H[b][1])%4))
def neg(a):
    return H.index(((-H[a][0])%2,(-H[a][1])%4))
def translate(d,h):
    return tuple(add(d[add(x,neg(h))],h) for x in range(8))
SEEDS = {(0, 0): [((0, 6, 2, 7, 5, 4, 1, 3), (4, 1, 7, 3, 0, 6, 5, 2)), ((1, 0, 4, 6, 2, 5, 3, 7), (7, 2, 1, 5, 4, 3, 6, 0)), ((2, 5, 0, 4, 3, 1, 7, 6), (5, 3, 6, 1, 7, 0, 2, 4)), ((3, 7, 5, 0, 4, 2, 6, 1), (6, 4, 3, 2, 1, 5, 0, 7)), ((4, 3, 7, 1, 0, 6, 5, 2), (2, 5, 0, 4, 3, 1, 7, 6)), ((5, 1, 6, 3, 7, 0, 2, 4), (0, 6, 2, 7, 5, 4, 1, 3)), ((6, 4, 3, 2, 1, 7, 0, 5), (3, 7, 5, 0, 6, 2, 4, 1)), ((7, 2, 1, 5, 6, 3, 4, 0), (1, 0, 4, 6, 2, 7, 3, 5))], (1, 0): [((0, 5, 3, 2, 7, 1, 6, 4), (0, 5, 3, 2, 7, 1, 6, 4)), ((1, 0, 6, 4, 3, 7, 2, 5), (1, 0, 5, 7, 6, 2, 4, 3)), ((2, 4, 0, 7, 1, 6, 5, 3), (4, 2, 1, 6, 0, 7, 3, 5)), ((3, 7, 5, 0, 6, 2, 4, 1), (2, 4, 0, 5, 1, 3, 7, 6)), ((4, 6, 7, 3, 0, 5, 1, 2), (5, 1, 6, 4, 3, 0, 2, 7)), ((5, 3, 4, 1, 2, 0, 7, 6), (7, 3, 4, 1, 2, 6, 5, 0)), ((6, 1, 2, 5, 4, 3, 0, 7), (3, 6, 7, 0, 5, 4, 1, 2)), ((7, 2, 1, 6, 5, 4, 3, 0), (6, 7, 2, 3, 4, 5, 0, 1))], (0, 1): [((0, 4, 2, 7, 1, 6, 5, 3), (1, 0, 5, 7, 4, 2, 6, 3)), ((1, 0, 6, 4, 3, 5, 2, 7), (5, 1, 6, 3, 7, 0, 2, 4)), ((2, 7, 0, 6, 5, 4, 3, 1), (3, 5, 7, 0, 6, 1, 4, 2)), ((3, 5, 7, 0, 6, 1, 4, 2), (7, 3, 4, 1, 2, 6, 5, 0)), ((4, 6, 3, 2, 0, 7, 1, 5), (2, 4, 0, 5, 1, 3, 7, 6)), ((5, 1, 4, 3, 2, 0, 7, 6), (6, 2, 1, 4, 3, 5, 0, 7)), ((6, 3, 5, 1, 7, 2, 0, 4), (4, 6, 3, 2, 0, 7, 1, 5)), ((7, 2, 1, 5, 4, 3, 6, 0), (0, 7, 2, 6, 5, 4, 3, 1))], (1, 1): [((0, 6, 2, 5, 7, 3, 1, 4), (0, 4, 2, 5, 1, 3, 7, 6)), ((1, 0, 6, 4, 3, 7, 2, 5), (6, 3, 7, 1, 5, 4, 0, 2)), ((2, 4, 0, 7, 1, 6, 5, 3), (3, 7, 5, 0, 6, 2, 4, 1)), ((3, 7, 5, 0, 6, 2, 4, 1), (1, 0, 6, 4, 3, 7, 2, 5)), ((4, 2, 1, 6, 0, 5, 3, 7), (4, 6, 3, 2, 0, 5, 1, 7)), ((5, 3, 4, 1, 2, 0, 7, 6), (2, 5, 0, 6, 7, 1, 3, 4)), ((6, 1, 7, 3, 5, 4, 0, 2), (7, 1, 4, 3, 2, 6, 5, 0)), ((7, 5, 3, 2, 4, 1, 6, 0), (5, 2, 1, 7, 4, 0, 6, 3))]}
def check_pair(A,B,c):
    for d in (A,B):
        assert sorted(d)==list(range(8))
        assert all(d[d[x]]==x for x in range(8))
    mu=Counter(add(x,A[x]) for x in range(8))
    nu=Counter(add(add(x,B[x]),c) for x in range(8))
    assert all(mu[s]+nu[s]==2 for s in range(8))

def check_partition(ds):
    assert len(ds)==8
    for x in range(8):
        assert sorted(d[x] for d in ds)==list(range(8))

# A complete mapping exists by Hall-Paige; exhibit one on the seed.
f=next(t for t in permutations(range(8)) if len({add(x,t[x]) for x in range(8)})==8)
trans=[tuple(add(f[x],j) for x in range(8)) for j in range(8)]
check_partition(trans)
assert all(len({add(x,d[x]) for x in range(8)})==8 for d in trans)
print("seed complete mapping",f)
count=0
for c in range(8):
    a,b=H[c]
    c0=H.index((a,b%2))
    h=H.index((0,(b-b%2)//2))
    assert add(c0,add(h,h))==c
    pairs=[(d,translate(e,neg(h))) for d,e in SEEDS[H[c0]]]
    check_partition([d for d,e in pairs]);check_partition([e for d,e in pairs])
    for d,e in pairs:check_pair(d,e,c)
    count+=len(pairs)
    # Verify full lifted 2-plex partition on each central extension.
    G=list(product(range(2),range(8)))
    def gadd(x,y):
        a,h=G[x];b,j=G[y]
        return G.index(((a+b)%2,add(add(h,j),c if a+b==2 else 0)))
    ps=[]
    for (d,e),t in zip(pairs,trans):
        D={(x,d[x]) for x in range(8)}|{(8+x,8+e[x]) for x in range(8)}
        E={(x,8+t[x]) for x in range(8)}|{(8+t[x],x) for x in range(8)}
        P=D|E
        for dia,side in [(D,0),(E,1)]:
            assert len(dia)==16 and all((y,x) in dia for x,y in dia)
            assert all(sum(x==i for x,y in dia)==1 and sum(y==i for x,y in dia)==1 for i in range(16))
            mu=Counter(gadd(x,y) for x,y in dia)
            assert all(mu[s]==(2 if G[s][0]==side else 0) for s in range(16))
        assert len(P)==32 and len(D&E)==0
        ps.append(P)
    assert len(set.union(*ps))==256 and sum(map(len,ps))==256
    print("shift",H[c],"8 complementary diagonal pairs; 8 full lifted plexes; balanced profiles PASS")
print("exact seed pair checks",count,"lifted plex checks",count)
print("PASS")

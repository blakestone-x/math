"""Exact finite diagnostics, not a replay of the imported classifications."""
from itertools import combinations, combinations_with_replacement
from collections import Counter
from math import comb

assert __debug__


def count(P):
    def sq(u,v):
        return u*u+u*v+v*v
    return dict(sorted(Counter(sq(x-y,p-q) for (x,p),(y,q) in combinations(P,2)).items()))


# Check the signs and ledger inequalities at all indicated integer sizes.
rows = 0
for a in range(3, 51):
    for i in range(a):
        for j in range(i+1, a+1):
            L = a if j == a else 2*a-j+i
            generic = 3*a+min(a*i,a+i)+L
            assert generic <= min(6*a-1+i,7*a-3)
            if a == 4:
                for e in range(5+i-j, 5):
                    x = 4-e+8+min(a*i,a+i)+L
                    if i>=2 and e==4:   # square branch
                        x = 8+4+i+2
                    assert x <= 19
            rows += 1
print("integer (a,i,j) ledger rows:", rows)

for n in range(5,19):
    assert (comb(n,2)-2)//(n+1)==(n-3)//2
T1={(0,0),(1,0),(0,1),(-1,1),(-1,0),(0,-1),(1,-1),(1,1),(-1,2)}
T2={(0,0),(1,0),(0,1),(-1,1),(1,-1),(1,1),(-1,0),(2,-1),(0,2)}
assert list(count(T1).values()) == [16,9,7,4]
assert list(count(T2).values()) == [15,9,6,6]
# Elements of Z[sqrt(3)] represented as integer pairs.
def add(x,y):return (x[0]+y[0],x[1]+y[1])
def mul(x,y):return (x[0]*y[0]+3*x[1]*y[1],x[1]*y[0]+x[0]*y[1])
def sq(x):return mul(x,x)
radii=[(1,0),(1,1),(-2,-1)]
T3=Counter()
for x in radii: T3[mul((3,0),sq(x))]+=3
for x,y in combinations(radii,2):
    T3[sq(add(x,mul((-1,0),y)))]+=3
    T3[add(add(sq(x),sq(y)),mul(x,y))]+=6
assert T3=={(3,0):6,(6,3):18,(12,6):6,(21,12):6}
print("nine-point examples:", count(T1), count(T2), dict(sorted(T3.items())))

U={(x,y) for x in range(5) for y in range(5-x)}-{(0,0),(0,4),(4,0)}
H={(x,y) for x in range(-3,4) for y in range(-3,4) if x*x+x*y+y*y in (0,1,3)}
assert len(U)==12 and len(H)==13
assert list(count(U).values()) == [24,15,12,12,3]
assert list(count(H).values()) == [24,18,15,12,6,3]
vals=[list(count(U-{p}).values()) for p in [(0,1),(0,2),(1,1)]]
assert vals == [[21,13,10,9,2],[20,12,10,10,3],[18,12,10,12,3]]
print("eleven-site deletions:", vals)
print("lattice parents n=12,13:",count(U),count(H))

E1=H|{(-2,0),(-2,2),(0,-2)}
E2=H|{(-2,0),(0,2),(2,-2)}
F=H-{(-1,-1),(-2,1)}|{(2,0),(0,2),(-2,2),(2,1)}
squares=[1,3,4,7,9,12,13]
for P,n in [(E1,16),(E2,16),(F,15)]:
    assert len(P)==n and list(count(P))==squares
    assert all(count(P)[k]<=v for k,v in [(9,9),(12,6),(13,6)])
    print("lattice parent:",count(P))
    for m in range(14,n+1):
        assert all(list(count(L))==squares for L in combinations(P,m))
triples=list(combinations_with_replacement(squares,3))
ok=[(x,y,z) for x,y,z in triples if x*y*z==13*(2*x*y+2*y*z+2*x*z-x*x-y*y-z*z)]
assert len(triples)==84 and ok==[(3,4,13)]
print("circumradius test:",len(triples),"possible:",ok)
print("PASS")

"""Elementary exact checks for the two signed atom constructions."""
from fractions import Fraction
from itertools import product,combinations

def signs(n):
    return list(product((-1,1), repeat=n))

def dot(x,y):
    return sum(a*b for a,b in zip(x,y))

def rank(matrix):
    a=[list(map(Fraction,r)) for r in matrix]
    n=0
    for i in range(len(a[0])):
        p=next((j for j in range(n,len(a)) if a[j][i]),None)
        if p is None:
            continue
        a[n],a[p]=a[p],a[n]
        for j in range(n+1,len(a)):
            z=a[j][i]/a[n][i]
            a[j]=[x-z*y for x,y in zip(a[j], a[n])]
        n+=1
    return n

def sign(x):
    return (x>0)-(x<0)

core=[(1,1,1,1,0),(-1,-1,-1,-1,-2),(-1,-1,-1,-1,2)]
extra=[tuple(int(j==i)-int(j==k) for j in range(5)) for i,k in combinations(range(4),2)]
cols=core+extra
cost=lambda s: sum(abs(dot(s,c)) for c in cols)
assert all(cost(s)==12 for s in signs(5))
assert all(cost(tuple(2*int(i!=j) for i in range(5)))==24 for j in range(5))
assert all(rank([s for s in signs(5) if not dot(s,c)])==4 for c in cols)
assert all(rank([a,b])==2 for a,b in combinations(cols,2))
d=[Fraction(sum(c[j]*s[j]*sign(dot(s,c)) for s in signs(5) for c in cols),12*32) for j in range(5)]
assert sum(d)==1 and min(d)>0
print('Five rows, all sign and midpoint tests passed. Weights:',*d)
rows=[tuple(int(i==j)-int(i==k) for i in range(3))+(a,b) for j,k in [(0,1),(1,2),(2,0)] for a,b in signs(2)]
S=[s for s in signs(5) if abs(sum(s[:3]))==1]
assert rank(S)==5
assert all(sum(abs(dot(r,s))for r in rows)==(20 if s in S else 12) for s in signs(5))
assert all(rank([a,b])==2 for a,b in combinations(rows,2))
for r in rows:
    D=list(zip(*[s for s in S if not dot(r,s)]))
    assert len(D)==5 and all(rank([a,b])==2 for a,b in combinations(D,2))
print('Twelve rows, all sign and zero-set tests passed.')

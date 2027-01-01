from random import Random
from math import comb

def mul(a,b):
    n=len(a);return [[sum(a[i][k]*b[k][j] for k in range(n)) for j in range(n)] for i in range(n)]

def charpoly(a):
    n=len(a);p=[[int(i==j) for j in range(n)] for i in range(n)]
    tr=[0];c=[1]
    for k in range(1,n+1):
        p=mul(p,a);tr.append(sum(p[i][i] for i in range(n)))
        v=-sum(c[k-j]*tr[j] for j in range(1,k+1))
        q,r=divmod(v,k);assert r==0;c.append(q)
    return c

def fromroots(roots):
    c=[1]
    for x in roots:
        d=[0]*(len(c)+1)
        for i,a in enumerate(c):d[i]+=a;d[i+1]-=x*a
        c=d
    return c

def make(sizes, nilpotent, rng):
    n=sum(sizes);a=[[0]*n for _ in range(n)]
    offsets=[0]
    for s in sizes:offsets.append(offsets[-1]+s)
    for i,g in enumerate(sizes):
        for j,h in enumerate(sizes):
            if i==j:
                if nilpotent and g==2:
                    q=rng.choice([-1,1]);b=[[q,-q],[q,-q]]
                elif nilpotent and g==1:b=[[1]]
                else:b=[[1-2*(r==c) for c in range(h)] for r in range(g)]
            elif i<j:
                row=[rng.choice([-1,1]) for _ in range(h)];b=[row]*g
            else:
                assert h%2==0
                b=[]
                for r in range(g):
                    row=[1]*(h//2)+[-1]*(h//2);rng.shuffle(row);b.append(row)
            for r in range(g):
                for c in range(h):a[offsets[i]+r][offsets[j]+c]=b[r][c]
    assert all(x in (-1,1) for row in a for x in row);return a

rng=Random(9305)
tests=0
for n in range(2,15):
    sizes=[2]*(n//2)+([1] if n%2 else [])
    roots=[0]*(n-n%2)+([1] if n%2 else [])
    for _ in range(12):
        assert charpoly(make(sizes,True,rng))==fromroots(roots)
        tests+=1
for sizes in ([4,4],[4,5],[4,4,7],[6,6],[6,7],[6,8,5]):
    roots=[s-2 for s in sizes]+[-2]*(sum(sizes)-len(sizes))
    for _ in range(12):
        assert charpoly(make(sizes,False,rng))==fromroots(roots)
        tests+=1
print(f"PASS {tests} exact integer characteristic-polynomial checks")

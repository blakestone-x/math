"""Independent tie and quotient checks over the Eisenstein lattice.
Coordinates refer to unit vectors at 60 degrees.
"""
from itertools import combinations,permutations,product
from collections import Counter
from math import isqrt

def add(a,b):return tuple(i+j for i,j in zip(a,b))
def neg(a):return tuple(-i for i in a)
def sub(a,b):return add(a,neg(b))
def sq(x):
    a,b=x
    return a*a+a*b+b*b
def rot(i,x):
    a,b=x
    for _ in range(i%6):
        a,b=-b,a+b
    return a,b
def evalg(g,x):
    return add(rot(g[0],x),g[1])
def prod(g,h):
    return (g[0]+h[0])%6,evalg(g,h[1])
def inv(g):
    return -g[0]%6,neg(rot(-g[0],g[1]))
def disk():
    center=(0,0)
    ring=[rot(i,(1,0)) for i in range(6)]
    Z=[center]+ring
    mult=tests=ties=0
    for r in range(2,8):
        for W in combinations(Z,r):
            radius={w:min(sq(sub(w,q)) for q in W if q!=w) for w in W}
            for p in product(range(-2,3),repeat=2):
                z=sum(sq(sub(p,w))<=radius[w] for w in W)
                assert z<=7
                mult=max(z,mult)
            for s in range(1,len(Z)):
                misses=0
                for w in W:
                    # Choose a maximally adversarial tie break at w.
                    eligible=sum(sq(sub(p,w))<=radius[w] for p in Z if p!=w)
                    if eligible>s:
                        misses+=1
                        ties+=int(sum(sq(sub(p,w))<radius[w] for p in Z if p!=w)<s)
                assert misses*s<=7*len(Z)
                tests+=1
    assert mult==7 and ties>0
    print("closed disk max, tests, tie-only omissions:",mult,tests,ties)

def test(X,Y,G):
    n=max(len(X),len(Y))
    m=min(sum(evalg(g,x) in Y for x in X) for g in G)
    assert m>=2 and len(set(G))==len(G)
    labels=Counter()
    classes={}
    for g,h in permutations(G,2):
        R,L=prod(h,inv(g)),prod(inv(h),g)
        assert prod(prod(g,L),inv(g))==inv(R)
        labels[R,L]+=1
        classes.setdefault((R,L),set()).add(g)
    for k,cluster in classes.items():
        assert len(cluster)==labels[k]
        if not k[1][0]:
            assert len({g[0] for g in cluster})==1
        else:
            # Solve fixed points, scaled by determinant of I-U.
            def point(G):
                a,b=sub((1,0),rot(G[0],(1,0)))
                c,d=sub((0,1),rot(G[0],(0,1)))
                x,y=G[1]
                return (x*d-c*y,a*y-b*x),a*d-b*c
            (q,d),(p,f)=map(point,k)
            assert d==f
            assert len({g[0] for g in cluster})==len(cluster)
            assert all(add(rot(g[0],p),tuple(d*k for k in g[1]))==q for g in cluster)
            def radii(P,X):
                return Counter(sq(sub(tuple(d*k for k in x),P)) for x in X)
            A,B=radii(p,X),radii(q,Y)
            size=max([min(A[z],B[z]) for z in A if z]+[0])
            assert 2*n*size>=(m-1)*len(cluster)
    return m,max(labels.values()),len(labels)

def quotient():
    X={p for p in product(range(-5,6),repeat=2) if sq(p)<=9}
    q=(5,9); Y={add(p,q) for p in X}
    sets=[
        [(j,q) for j in range(6)],
        [(0,add(q,rot(i,(1,0)))) for i in range(6)],
        [(j,q) for j in range(6)]+[(j,add(q,(1,0))) for j in (0,1,3)]]
    count=0
    for G in sets:
        print("full family (m,B,labels):",test(X,Y,G))
        for s in range(2,len(G)+1):
            for H in combinations(G,s):
                test(X,Y,H)
                count+=1
    print("quotient families:",count)
if __name__=='__main__':
    disk();quotient()

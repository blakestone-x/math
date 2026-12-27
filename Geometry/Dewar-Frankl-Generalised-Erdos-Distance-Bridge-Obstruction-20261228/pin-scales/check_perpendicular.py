"""Check the determinant and counting identities with integer arithmetic."""
from itertools import product, combinations
from math import gcd
from collections import Counter


def det(v,w):
    return v[0]*w[1]-v[1]*w[0]


def run(m,n,a,b,c):
    d = a*c-b*b
    assert d>0 and gcd(a,b,c)==1
    N = m*n
    # h_scaled=sqrt(N)*h, H_scaled=N*H.
    H = max(a*m*m, abs(b)*N, c*n*n)
    h = lambda x: max(n*abs(x[0]),m*abs(x[1]))
    A = lambda x: (-b*x[0]-c*x[1],a*x[0]+b*x[1])
    norm = lambda x: a*x[0]**2+2*b*x[0]*x[1]+c*x[1]**2
    dirs = []
    total = 0
    for i,j in product(range(-2*m+2,2*m-1),range(-2*n+2,2*n-1)):
        if gcd(i,j)!=1 or (i,j)<(0,0):
            continue
        v = (i,j)
        g = gcd(*A(v))
        assert d%g==0
        w = tuple(t//g for t in A(v))
        assert A(w) == tuple(-d//g*t for t in v)
        k = min((2*s-2)//abs(t) for t,s in zip(v,(m,n)) if t)
        l = min((2*s-2)//abs(t) for t,s in zip(w,(m,n)) if t)
        if not (k and l):
            continue
        total += 4*k*l
        dirs.append((v,w,g,h(v),h(w)))
    checks = same = 0
    for (v,w,g,x,y),(V,W,G,X,Y) in combinations(dirs,2):
        if det(v,W):
            assert H*N <= 8*x*y*X*Y
            checks += 1
        if g==G:
            assert abs(det(v,V))>=g and abs(det(w,W))>=d//g
            assert H<=y*X+Y*x
            same += 1
    assert sum(16*x*x*y*y<H*N for v,w,g,x,y in dirs)<=2
    arms = [(u,v) for u in range(1-m,m) for v in range(1-n,n) if u or v]
    radii = Counter(map(norm,arms))
    nontrivial = sum(t*(t-2) for t in radii.values())
    assert 0<=nontrivial<=total
    return len(dirs),checks,same,nontrivial


def external(forms):
    checks = 0
    for a,b,c in forms:
        D = a*c-b*b
        M = 1
        l = 0
        for p in range(2,D+1):
            if p*p>D:
                break
            k=0
            while D%p==0:
                D //= p
                k+=1
            if k:
                M *= p**((k+1)//2)
                l += 1
        if D>1:
            M *= D
            l += 1
        for x0,y0 in ((0,0),(-7,12),(2,3)):
            groups = {}
            for x,y in product(range(7),range(8)):
                i,j = x-x0,y-y0
                t = a*i*i+2*b*i*j+c*j*j
                groups.setdefault(t,[]).append((i,j))
            for u,v in ((1,0),(1,1),(2,-1)):
                r,s = a*u+b*v,b*u+c*v
                for group in groups.values():
                    residues = {(r*i+s*j)%M for i,j in group}
                    assert len(residues)<=2**l
                    assert len(group)*M<=2**(1+l)*(M+7*abs(r)+8*abs(s))
                    checks += 1
    return checks


if __name__=="__main__":
    forms = [(a,b,c) for a,b,c in product(range(1,9),range(-6,7),range(1,9))
             if a*c>b*b and gcd(a,b,c)==1]
    forms += [(1,0,101),(103,102,102),(1234,1233,1233),(991,1,9991)]
    trials = [run(m,n,*F) for F in forms for m,n in ((3,4),(5,5),(11,2),(4,9))]
    print("Primitive forms",len(forms),"rectangles",len(trials))
    print("Directions, distinct pairs, same index, nontrivial ordered collisions")
    print(*map(sum,zip(*trials)))
    for p in (7,13,23,43):
        print("Square parameter p =",p,"counts",run(p,p,1,0,p))
    print("External and internal radius congruence tests",external(forms))
    print("PASS")


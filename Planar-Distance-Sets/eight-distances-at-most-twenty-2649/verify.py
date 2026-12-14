#!/usr/bin/env python3
"""Exact checks for the lower construction and 14-point extensions; Python 3.10+."""
if not __debug__:
    raise RuntimeError("Run without -O/-OO")
from collections import Counter,defaultdict
from itertools import combinations,product
from math import gcd,isqrt
BASE=(1,3,4,7,9,12,13)
levels=Counter()
hexagon=None
labels_count=Counter()


def lower():
    # (i,j) -> (i+j/2, sqrt(3)*j/2).
    A=[(i,j) for i in range(-2,3) for j in range(-2,3) if abs(i+j)<=2]
    global hexagon
    hexagon=normalized([(2*i+j,j) for i,j in A])
    L={(i-u)**2+(i-u)*(j-v)+(j-v)**2 for (i,j),(u,v) in combinations(A,2)}
    assert len(A)==19 and L==set(BASE)|{16}
    print("hexagon",len(A),sorted(L))


def normalized(points):
    """Quotient the triangular lattice by translation and its twelve symmetries."""
    assert all((x-y) % 2 == 0 for x, y in points)
    keys = []
    for _ in range(6):
        for sign in (1, -1):
            A = [(x, sign*y) for x, y in points]
            a, b = min(A)
            keys.append(tuple(sorted((x-a, y-b) for x, y in A)))
        points = [((x-3*y)//2, (x+y)//2) for x, y in points]
    return min(keys)


def norm(P, Q, d=3):
    """Four times the squared distance."""
    return (P[0]-Q[0])**2 + d*(P[1]-Q[1])**2


def boards(L):
    line = {(0, 0), (2, 0)}
    candidates = defaultdict(set)
    for a, b in product(L, repeat=2):
        x = 1+a-b
        h = 4*a-x*x
        if h < 0:
            continue
        if h == 0:
            line.add((x, 0))
            continue
        y = max(v for v in range(1, isqrt(h)+1) if h % (v*v) == 0)
        d = h//(y*y)
        candidates[d].update(((x, y), (x, -y)))
    assert len(line) < 14
    for d, points in sorted(candidates.items()):
        yield d, [(0, 0), (2, 0)] + sorted(points | (line-{(0, 0), (2, 0)}))


def cliques(B, L):
    allowed = {4*a for a in L}
    later = [sum(1 << j for j in range(i+1, len(B)) if norm(P, B[j]) in allowed)
             for i, P in enumerate(B)]
    assert (later[0] == (1 << len(B))-2 and later[1] == (1 << len(B))-4)

    def dfs(mask, chosen):
        if len(chosen) == 14:
            yield tuple(B[i] for i in chosen)
            return
        while mask and len(chosen)+mask.bit_count() >= 14:
            low = mask & -mask
            mask ^= low
            i = low.bit_length()-1
            yield from dfs(mask & later[i], chosen+(i,))

    yield from dfs(later[1], (0, 1))



def trial(T,a,b,c):
    """Three squared radii give a candidate in doubled triangular coordinates.
    Zero/zero/zero here only asks for the circumcenter. Each candidate
    is filtered by recomputing all its distances later.
    """
    U,V,W=T
    x,y=U
    f,g=2*(V[0]-x),6*(V[1]-y)
    j,k=2*(W[0]-x),6*(W[1]-y)
    L=V[0]**2+3*V[1]**2-x*x-3*y*y+4*(a-b)
    M=W[0]**2+3*W[1]**2-x*x-3*y*y+4*(a-c)
    d=f*k-g*j
    if d:
        A,B=k*L-g*M,f*M-j*L
        h=gcd(abs(d),gcd(abs(A),abs(B)))
        if d<0:h=-h
        return A//h,B//h,d//h

def extra(A,B):
    """Labels beyond the seven; reduced numerator/positive denominator."""
    x,y,d=A
    u,v,h=B
    num=(h*x-d*u)**2+3*(h*y-d*v)**2
    den=4*d*d*h*h
    if num%den==0 and num//den in BASE:return set()
    q=gcd(num,den)
    return {(num//q,den//q)}

def extend(S):
    fixed={(x,y,1) for x,y in S}
    tests=set()
    for T in combinations(S,3):
        tests.add(trial(T,0,0,0))
    unused=list(S)
    for _ in range(3):
        T=next(t for t in combinations(unused,3) if trial(t,0,0,0))
        for v in T:unused.remove(v)
        for a,b,c in product(BASE,repeat=3):
            tests.add(trial(T,a,b,c))
    candidates={}
    for V in tests-fixed-{None}:
        labels=set()
        for U in fixed:
            labels|=extra(U,V)
            if len(labels)>1:break
        else:candidates[V]=labels
    points=tuple(sorted(candidates))
    D={(U,V):extra(U,V) for U,V in combinations(points,2)}
    def grow(A,z,J):
        levels[len(A)]+=1
        if len(A)>=2:labels_count[len(A),tuple(z)]+=1
        if len(A)==5:
            assert all(h==1 for u,v,h in A)
            assert normalized(list(S)+[(u,v) for u,v,h in A])==hexagon
        if len(A)==6:raise ValueError("twenty")
        for i in range(J,len(points)):
            U=points[i]
            y=z|candidates[U]
            for V in A:y|=D[V,U]
            if len(y)<=1:grow(A+(U,),y,i+1)
    grow((),set(),0)
    return len(candidates)

def lattice():
    L=[(d,B) for d,B in boards(BASE) if len(B)>=14]
    assert [(d,len(B)) for d,B in L]==[(3,46)]
    styles={normalized(S) for d,B in L for S in cliques(B,BASE)}
    assert len(styles)==81
    assert all({norm(P,Q) for P,Q in combinations(S,2)}=={4*s for s in BASE}
               for S in styles)
    counts=Counter(extend(S) for S in sorted(styles))
    assert counts=={5:31,6:24,7:8,8:2,9:13,10:2,12:1}
    assert levels==dict(enumerate((81,520,982,860,410,78)))
    assert labels_count=={(2,()):97,(2,((16,1),)):785,(2,((19,1),)):90,
                          (2,((21,1),)):10,(3,((16,1),)):860,
                          (4,((16,1),)):410,(5,((16,1),)):78}
    print("lattice board",[(d,len(B)) for d,B in L],"pieces",len(styles))
    print("counts by number of candidates",sorted(counts.items()))
    print("rooted extensions by number added",sorted(levels.items()))
    print("rooted extensions with >=2 added, by extra label",sorted(labels_count.items()))


p=2730001


def det(m):
    (a,b,c),(d,e,f),(g,h,i)=m
    return (a*(e*i-f*h)-b*(d*i-f*g)+c*(d*h-e*g))%p


def circles():
    assert p>2 and all(p%i for i in range(2,isqrt(p)+1))
    for m,w in ((13,2242308),(14,28383),(15,1284398)):
        T=[pow(w,k,p) for k in range(m)]
        assert pow(w,m,p)==1 and len(set(T))==m
        A=T[:14]
        roots={(t,pow(t,-1,p)) for t in T}
        L={(2-t-pow(t,-1,p))%p for t in T[1:]}
        if m==13:
            L.add(1)
        assert len(L)==7 and 0 not in L
        if m!=13:
            assert 1 not in L
        assert {(2-t*pow(u,-1,p)-u*pow(t,-1,p))%p
                for t,u in combinations(A,2)} | ({1} if m==13 else set()) == L
        found=set()
        count=0
        for U in combinations(A[:5],3):
            G=[(1,-pow(t,-1,p),-t) for t in U]
            W=pow(det(G),-1,p)
            for r in product(L,repeat=3):
                count+=1
                z,u,v=[det([tuple(y if k!=j else x-1 for k,y in enumerate(row))
                            for row,x in zip(G,r)])*W%p for j in range(3)]
                if z!=u*v%p:
                    continue
                labels={(z+1-pow(t,-1,p)*u-v*t)%p for t in A}
                if m==13:
                    labels.add(z)
                if len(labels-L)<=1:
                    found.add((u,v))
        assert count==3430
        assert found==(roots|({(0,0)} if m==13 else set()))
        print("circle",m,"assignments",count,"distinct residual pairs",len(found))


if __name__=="__main__":
    lower()
    circles()
    lattice()

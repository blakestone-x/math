#!/usr/bin/env python3
"""Exact controls for the common rational-angle core; standard library only.

Coordinates are a+b*sqrt(2) + i*(c+d*sqrt(2)) with integer coefficients.
A common scaling clears denominators in the two-axis examples.
"""
from collections import Counter, defaultdict
from itertools import combinations, product
from math import isqrt

O=(0,0,0,0)
I=(0,0,1,0)

def add(x,y):
    return tuple(a+b for a,b in zip(x,y))
def sub(x,y):
    return tuple(a-b for a,b in zip(x,y))
def scale(a,x):
    return tuple(a*u for u in x)
def mul(x,y):
    a,b,c,d=x
    A,B,C,D=y
    return (a*A+2*b*B-c*C-2*d*D, a*B+b*A-c*D-d*C,
            a*C+2*b*D+c*A+2*d*B, a*D+b*C+c*B+d*A)
def conj(x):
    a,b,c,d=x
    return (a,b,-c,-d)
def norm(x):
    a,b,c,d=mul(x,conj(x))
    assert c==d==0
    return (a,b)
def clear(z,d):
    # z / d, times a nonzero rational factor
    return mul(z,(d[0],-d[1],0,0))
def ratio(x,y):
    return clear(mul(x,conj(y)),norm(y))
def field(z,j):
    # membership in K_1=Q(i) or K_2=Q(i sqrt(2))
    return z[1]==0 and z[3 if j==1 else 2]==0
def classes(objects,test):
    groups=[]
    for x in objects:
        for Q in groups:
            if test(x,Q[0]):
                Q.append(x)
                break
        else:
            groups.append([x])
    return groups
def dependent(x,y):
    return x[0]*y[1]==x[1]*y[0]
def rk(L):
    return 0 if not L else 1+int(any(not dependent(L[0],y) for y in L))
def label(e):
    return norm(sub(e[1],e[0]))
def energy(e):
    return sum(k*k for k in Counter(map(label,e)).values())


def cosine(v,w):
    assert norm(v)==norm(w)
    return ratio(v,w)[1]==0

def det(X,Y):
    return X[0]*Y[1]-Y[0]*X[1]

def testrows(P,by,C,j,T,tally):
    z=C[0]
    c={v:(ratio(v,z)[0],ratio(v,z)[2 if j==1 else 3]) for v in C}
    # All vectors have equal physical length. clear() multiplies
    # their coordinate quotients by the same nonzero rational scalar.
    e=next(v for v in C if det(c[z],c[v]))
    m=det(c[z],c[e])
    for v in C:
        u=det(c[v],c[e])
        w=det(c[z],c[v])
        assert add(scale(u,z),scale(w,e))==scale(m,v)
        for x,y in by[v]:
            weights=Counter()
            for (a,b),h in [((x,y),m),(by[z][0],-u),(by[e][0],-w)]:
                weights[b]+=h
                weights[a]-=h
            assert not sum(weights.values())
            assert all(sum(coeff*p[i] for p,coeff in weights.items())==0
                       for i in range(4))
            profiles=[]
            for p in P:
                profile=Counter()
                for t,coeff in weights.items():
                    if p!=t:
                        profile[norm(sub(p,t))]+=coeff
                profiles.append(profile)
            for a,b in combinations(profiles,2):
                row={L:a[L]-b[L] for L in a.keys()|b.keys() if a[L]!=b[L]}
                assert len(row)<=12 and set(row)<=T
                assert all(sum(L[i]*k for L,k in row.items())==0 for i in [0,1])
                tally['pin_rows']+=bool(row)
                tally['support12']+=len(row)==12

def run(P,tally):
    n=len(P)
    assert len(P)==len(set(P))
    by=defaultdict(list)
    for x,y in product(P,P):
        if x!=y:
            by[sub(y,x)].append((x,y))
    L=sorted(set(map(norm,by)))
    s=rk(L)
    r=len(L)-s
    T={t for t in L if rk([z for z in L if z!=t])==s}
    assert len(T)<=12*r
    translated={x for v,B in by.items() if len(B)>=2 for e in B for x in e}
    rich=set()
    for l in L:
        V=[v for v in by if norm(v)==l]
        for j in (1,2):
            for C in classes(V,lambda x,y:field(ratio(x,y),j)):
                tally['ten_directions']+=len(C)==10
                if len(C)<12:
                    continue
                tally['rich_classes']+=1
                assert l in T
                testrows(P,by,C,j,T,tally)
                for v in C:
                    for x,y in by[v]:
                        rich.update((x,y))
                        for p in P:
                            u,w=norm(sub(x,p)),norm(sub(y,p))
                            assert u==w or (u in T|{(0,0)} and w in T|{(0,0)})
    tally['new_core_sites']+=len(rich-translated)
    A=rich|translated
    a=len(A)
    assert all(norm(sub(x,y)) in T for x,y in combinations(A,2))
    assert a<=(len(T)+1)**2
    L0=(1+isqrt(1+8*len(L)))//2
    for x in A:
        assert sum(norm(sub(x,y)) not in T for y in set(P)-A)<=2*L0
    core=defaultdict(list)
    out=defaultdict(list)
    for v,V in by.items():
        for x,y in V:
            (core if x in A and y in A else out)[norm(v)].append(v)
    mu=Counter({l:len(core[l])+len(out[l]) for l in L})
    EA=sum(len(core[l])**2 for l in L)
    for threshold in [1,n,n+1,2*n]:
        delta=sum(max(0,m//2-threshold) for m in mu.values())
        assert a*(n-1-4*L0)<=2*(threshold*len(T)+delta)
        assert max(0,EA-2*threshold*a*(a-1))**3<=512*a**4*delta**3
    pure=mixed=outside=B=0
    for l in L:
        X,Y=core[l],out[l]
        assert len(set(Y))==len(Y)
        if l in T:
            B+=len(Y)
        pure+=sum(cosine(v,w) for v,w in product(X,X))
        outside+=sum(cosine(v,w) for v,w in product(Y,Y))
        common={v:{w for w in Y if cosine(v,w)} for v in set(X)}
        M=sum(len(common[v]) for v in X)
        for v,w in combinations(set(X),2):
            if w==scale(-1,v):
                continue
            g=len(common[v]&common[w])
            if cosine(v,w):
                assert g<=10
                tally['rational_codegrees']+=bool(g)
            else:
                assert g<=4
                tally['irrational_codegrees']+=bool(g)
        s2=sum(sum(cosine(v,w) for v in X)**2 for w in Y)
        assert s2<=2*a*M+10*len(X)**2
        assert M**2<=len(Y)*s2
        mixed+=M
    N=n*(n-1)-a*(a-1)
    bell=max(0,B-1).bit_length()
    assert outside<=8*N+20*B*bell
    assert max(0,mixed-2*a*B)**2<=10*B*EA
    raw=sum(len(by[z])*len(by[w]) for z,w in product(by,by)
            if norm(z)==norm(w) and cosine(z,w))
    assert raw==pure+2*mixed+outside
    tally['sets']+=1
    tally['energy']+=raw
    tally['mixed_one_way']+=mixed

def main():
    tally=Counter()
    X=[(15,0,0,0),(0,0,15,0),(9,0,12,0),(9,0,-12,0),(12,0,9,0),(12,0,-9,0)]
    w=(5,0,0,10)
    z=(100,0,200,0)
    for m in (5,6):
        run([O]+X[:m],tally)
        run([O]+X[:m]+[z,add(z,w)],tally)
    # Six disjoint equal-length edges with independent offsets activate
    # a full angular class, but no translations among those edges.
    Q=[]
    for i,v in enumerate(X):
        p=(71*i*i,3*i,97*i**3+i,11*i*i)
        Q.extend([p,add(p,v)])
    run(Q+[z,add(z,w)],tally)
    # Parallel repeated edges, plus one outside edge on the horizontal.
    V=[]
    for i,v in enumerate((X[2],X[4],w)):
        for j in (1,2):
            p=(721*i+j**3,0,319*i**2+17*j+i*j,0)
            V.extend([p,add(p,v)])
    run(V+[z,add(z,X[0])],tally)
    for k in range(2,7):
        for P in combinations([O,(1,0,0,0),I,(0,1,0,0),(0,0,0,1),(2,1,1,-1)],k):
            run(P,tally)
    for k,v in sorted(tally.items()):
        print(k,v)
        assert v>0
    print("PASS")
if __name__=="__main__":
    main()

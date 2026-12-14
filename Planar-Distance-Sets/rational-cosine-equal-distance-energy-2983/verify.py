#!/usr/bin/env python3
"""Exact diagnostic for rational-cosine energy; standard library only.

Coordinates are a+b*sqrt(2) + i*(c+d*sqrt(2)) with integer coefficients.
A common scaling clears denominators in the two-axis examples.
"""
from collections import Counter, defaultdict
from fractions import Fraction
from itertools import combinations, product
from math import prod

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
def phase(x,y):
    z=mul(x,conj(y))
    return clear(mul(z,z),norm(z))
def sameword(x,y):
    # mu_12 intersects Q(i,sqrt(2)) in mu_4.
    p=phase(x,y)
    return p[1]==p[3]==0 and p[0]*p[2]==0
def axis(x,y,j):
    p=phase(x,y)
    return field(p,j) or field(mul(I,p),j)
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

def run(P,tally):
    assert len(P)==len(set(P))
    n=len(P)
    vec=defaultdict(list)
    for x,y in product(P,P):
        if x!=y:
            vec[sub(y,x)].append((x,y))
    L=sorted(set(map(norm,vec)))
    s=rk(L)
    r=len(L)-s
    # Rank <=2; a non-coloop has a relation on at most three labels.
    T={x for x in L if rk([y for y in L if y!=x])==s}
    t=len(T)
    assert t<=5*r
    vecT=sorted(z for z in vec if norm(z) in T)
    M=sum(len(vec[z]) for z in vecT)
    R=max(map(len,vec.values()))
    assert R<=(t+1)**2
    words=classes(vecT,sameword)
    word={z:i for i,F in enumerate(words) for z in F}
    raw=base=joined=outside=0
    for z,w in product(vec,vec):
        if norm(z)!=norm(w):
            continue
        # Rational cosine by extracting coefficient of sqrt(2)
        # in the dot product divided by the squared length.
        if ratio(w,z)[1]:
            continue
        c=len(vec[z])*len(vec[w])
        raw+=c
        if norm(z) not in T:
            assert sameword(z,w) and len(vec[w])==1
            outside+=c
        elif word[z]==word[w]:
            base+=c
        else:
            joined+=c
            assert sum(field(ratio(w,z),j) for j in (1,2))==1
    assert outside<=8*(n*(n-1)-M) and base<=8*R*M
    Z=by_axis=0
    total_bound=Fraction(0)
    entropy_numer=entropy_denom=1
    U=max(8*t+16,8*t*t)
    axes_here=set()
    for j in (1,2):
        fibers=classes(vecT,lambda v,w:axis(v,w,j))
        for F in fibers:
            mass=Counter()
            for z in F:
                mass[word[z]]+=len(vec[z])
            principal=max(mass,key=mass.get)
            tally['tied_fibers']+=sum(c==mass[principal] for c in mass.values())>1
            m=sum(mass.values())
            minority=m-mass[principal]
            Z+=minority
            entropy_numer*=m**m
            entropy_denom*=prod(c**c for c in mass.values())
            Cblocks=classes(F,lambda v,w:field(ratio(v,w),j))
            for C in Cblocks:
                E=[e for v in C for e in vec[v]]
                W=sorted({x for e in E for x in e})
                u=len(W)
                assert u<=U
                tally['classes']+=1
                z0=C[0]
                B=classes(W,lambda x,y:field(ratio(sub(x,y),z0),j))
                allpairs=[(x,y) for b in B for x,y in product(b,b) if x!=y]
                assert set(allpairs)==set(E)
                if len(B)>1:
                    tally['multiple_blocks']+=1
                # Check every line through two endpoints.
                for x,y in combinations(W,2):
                    k=sum(mul(sub(a,x),conj(sub(y,x)))[2:]==(0,0) for a in W)
                    assert k<=2*t+3
                missing=sum(norm(sub(x,y)) not in T for x,y in combinations(W,2))
                assert missing<=(2*t+3)*u
                def other(e):
                    return word[sub(e[1],e[0])]!=principal
                zcount=sum(map(other,E))
                right=Fraction(48*u*zcount)
                for b in B:
                    E2=[(x,y) for x,y in product(b,b) if x!=y and other((x,y))]
                    right+=Fraction(u*energy(E2),len(b))
                exact=sum(len(vec[v])*len(vec[w]) for v,w in product(C,C)
                          if word[v]!=word[w] and norm(v)==norm(w))
                if exact:
                    axes_here.add(j)
                assert exact<=right
                total_bound+=right
                by_axis+=exact
    if M:
        assert entropy_numer<=M**M*entropy_denom
        assert Z<=M*(M-1).bit_length()
    assert joined==by_axis and joined<=total_bound
    assert raw==base+joined+outside
    # The finite coefficient U*(1+sqrt(8U-7)), without floating point.
    if Z==0:
        assert joined==0
    else:
        assert max(0,joined-U*Z)**2<=(8*U-7)*(U*Z)**2
    tally['sets']+=1
    tally['two_active_axes']+=len(axes_here)==2
    tally['directions_outside_support']+=outside
    tally['ordered_energy']+=raw
    tally['different_words']+=joined
    tally['minority_charges']+=Z

def line_control(counts):
    # In Gaussian coordinates the principal lines at horizontal phase
    # are horizontal, vertical and slope +/-1. Force the b>=512 branch.
    b,k=523,3
    X=[(i,0) for i in range(b-k)]+[(0,7),(17,23),(27,3)]
    cross,inside=Counter(),Counter()
    for x,y in product(X,X):
        a,c=x[0]-y[0],x[1]-y[1]
        if a*c==0 or abs(a)==abs(c):
            continue
        (inside if x[1]*y[1] else cross)[a*a+c*c]+=1
    z=sum(cross.values())+sum(inside.values())
    assert 32*z>=k*b and 4*z<b*b
    assert max(cross.values())<=4*k
    assert sum(h*h for h in cross.values())<=4*k*z
    assert sum(h*h for h in (cross+inside).values())<=2*(4*k*z+sum(h*h for h in inside.values()))
    counts['line_minority']=z

def main():
    counts=Counter()
    line_control(counts)
    for shape in ((3,3),(4,2)):
        run([(a,0,b,0) for a,b in product(range(shape[0]),range(shape[1]))],counts)
    # Gaussian and Q(i sqrt(2)) phases and their products.
    A=(3,0,4,0)
    B=(1,0,0,2)
    square=[(15,0,0,0),scale(3,A),scale(5,B),mul(A,B)]
    assert {norm(x) for x in square}=={(225,0)}
    core=[O]+square
    run(core,counts)
    run(core+[mul(I,v) for v in square],counts)
    run(core+[add(x,(101,1,13,0)) for x in core],counts)
    for k in range(2,7):
        for P in combinations([O,(1,0,0,0),I,(0,1,0,0),(0,0,0,1),(2,1,1,-1)],k):
            run(P,counts)
    for k,v in sorted(counts.items()):
        print(k,v)
        assert v>0
    print("PASS")
if __name__=="__main__":
    main()

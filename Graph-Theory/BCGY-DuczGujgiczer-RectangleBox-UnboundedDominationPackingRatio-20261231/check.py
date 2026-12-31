#!/usr/bin/env python3
"""Exact integer-coordinate tests of both geometric transfer constructions."""
from itertools import permutations, combinations
from functools import lru_cache

def bits(m):
    while m:
        b=m&-m; yield b.bit_length()-1; m-=b

def independent_number(conflict):
    @lru_cache(None)
    def f(S):
        if not S:return 0
        v=max(bits(S),key=lambda v:(conflict[v]&S).bit_count());b=1<<v
        return max(f(S^b),1+f(S&~(conflict[v]|b)))
    return f((1<<len(conflict))-1)

def layers(pi):
    P=[(10*(i+1),10*p) for i,p in enumerate(pi)];n=len(P)
    def box(i,j):return tuple((min(P[i][d],P[j][d]),max(P[i][d],P[j][d])) for d in (0,1))
    E=[]
    for i,j in combinations(range(n),2):
        B=box(i,j)
        if sum(all(lo<=p[d]<=hi for d,(lo,hi) in enumerate(B)) for p in P)==2:E.append((i,j))
    return P,E,box

def conflict(n,E):
    A=[0]*n
    for i,j in E:A[i]|=1<<j;A[j]|=1<<i
    return A

def intersect(A,B):return all(max(a,c)<=min(b,d) for (a,b),(c,d) in zip(A,B))

def audit(R,orig,edges,groups,top):
    N=len(R);A=[(1<<i) for i in range(N)]
    assert len(set(R))==N and all(all(a<b for a,b in r) for r in R)
    for i,j in combinations(range(N),2):
        if intersect(R[i],R[j]):A[i]|=1<<j;A[j]|=1<<i
    O=(1<<len(orig))-1
    for i in range(N):
        if i<len(orig):assert A[i]&O==1<<i
        elif i in edges:assert A[i]&O==sum(1<<orig.index(x) for x in edges[i])
        else:assert not(A[i]&O)
        assert (A[i]&O).bit_count()<=2
    full=(1<<N)-1;seen=1;old=0
    while old!=seen:
        old=seen
        for i in bits(old):seen|=A[i]
    assert seen==full
    C=[]
    for a in A:
        z=0
        for i in bits(a):z|=A[i]
        C.append(z)
    for center,L in groups.items():
        assert center in L and all(A[center]&(1<<v) for v in L)
    assert sorted(v for L in groups.values() for v in L)+([top] if top is not None else [])==list(range(len(orig),N))
    return independent_number(C)

def run(pi):
    P,E,box=layers(pi);n=len(P);a=independent_number(conflict(n,E));runs=0
    for b in range(1,n):
        F=[(i,j) for i,j in E if i//b!=j//b]
        aa=independent_number(conflict(n,F));assert aa<=b*a
        orig=sorted(set(v for e in F for v in e));assert len(orig)>=n-b*a
        R=[tuple((x-1,x+1) for x in P[i]) for i in orig];edges={}
        for i,j in F:edges[len(R)]=(i,j);R.append(box(i,j))
        strips=[]
        for k in range(b,n,b):
            strips.append(len(R));R.append(((10*k+4,10*k+6),(0,10*(n+1)+1)))
        groups={s:[s] for s in strips}
        for e in edges:
            s=next(s for s in strips if intersect(R[e],R[s]));groups[s].append(e)
        top=len(R);R.append(((0,10*(n+1)),(10*(n+1),10*(n+1)+1)))
        rho=audit(R,orig,edges,groups,top);assert rho<=b*a+len(strips)+1
        runs+=1
    orig=list(range(n));R=[tuple((x-1,x+1) for x in P[i])+((0,1),) for i in orig];edges={}
    for i,j in E:edges[len(R)]=(i,j);R.append(box(i,j)+((0,3),))
    cap=len(R);R.append(((0,10*(n+1)),(0,10*(n+1)),(2,3)))
    groups={cap:[*edges,cap]};rho=audit(R,orig,edges,groups,None);assert rho<=a+1
    return runs,1

if __name__=='__main__':
    total2=total3=0
    for n in range(2,7):
        a=b=0
        for pi in permutations(range(1,n+1)):
            x,y=run(pi);a+=x;b+=y
        total2+=a;total3+=b;print(f'n={n}: plane={a}; space={b}',flush=True)
    print(f'PASS plane={total2}; space={total3}',flush=True)

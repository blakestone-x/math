#!/usr/bin/env python3
"""Exact independent arithmetic diagnostics for Hamming-matrix compression."""
import itertools, json, random, math
from functools import reduce
from sympy import Matrix, ZZ
from sympy.matrices.normalforms import smith_normal_form

def transpose(A): return list(map(list,zip(*A))) if A else []
def mul(A,B):
    BT=transpose(B)
    return [[sum(a*b for a,b in zip(x,y)) for y in BT] for x in A]
def snf(A):
    if not A:return []
    S=smith_normal_form(Matrix(A), domain=ZZ)
    return [abs(int(S[i,i])) for i in range(min(S.shape))]
def reorder_diag(xs):
    return snf([[x if i==j else 0 for j in range(len(xs))] for i,x in enumerate(xs)])
def gcdex(a,b):
    if not b: return (abs(a),1 if a>=0 else -1,0)
    g,x,y=gcdex(b,a%b)
    return g,y,x-(a//b)*y
def leftpair(A,i,j,P):
    ai,aj=A[i][:],A[j][:]
    A[i]=[P[0][0]*a+P[0][1]*b for a,b in zip(ai,aj)]
    A[j]=[P[1][0]*a+P[1][1]*b for a,b in zip(ai,aj)]
def rightpair(A,i,j,P):
    for row in A:
        x,y=row[i],row[j]
        row[i],row[j]=x*P[0][0]+y*P[1][0],x*P[0][1]+y*P[1][1]
def inv2(P):
    a,b=P[0];c,d=P[1];det=a*d-b*c
    assert abs(det)==1
    return [[d//det,-b//det],[-c//det,a//det]]
def clear(A,U,V,start,stop,congruence=False):
    # Row support of U on active interval, concomitant actions on A and V.
    r=start
    if not U:return 0
    for j in range(len(U[0])):
        if r==stop:break
        v=next((i for i in range(r,stop) if U[i][j]),None)
        if v is None:continue
        def mix(i,k,P):
            leftpair(A,i,k,P);leftpair(U,i,k,P)
            Q=transpose(P) if congruence else inv2(P)
            rightpair(A,i,k,Q);rightpair(V,i,k,Q)
        if v!=r: mix(r,v,[[0,1],[1,0]])
        for i in range(r+1,stop):
            if U[i][j]:
                a,b=U[r][j],U[i][j];g,x,y=gcdex(a,b)
                mix(r,i,[[x,y],[-b//g,a//g]])
                assert U[i][j]==0 and U[r][j]==g
        r+=1
    return r-start
def split_core(H,U,t):
    A=[row[:] for row in H];V=transpose(U);n=len(A)
    r0=clear(A,U,V,t,n,True)
    r1=clear(A,U,V,0,t)
    AT=transpose(A);UT=transpose(V);VT=transpose(U)
    r2=clear(AT,UT,VT,r1,t)
    A=transpose(AT);U=transpose(VT);V=transpose(UT)
    keep=list(range(r1+r2))+list(range(t,t+r0))
    remove2=list(range(r1+r2,t));remove0=list(range(t+r0,n))
    for i in remove2+remove0:
        for j in range(n):
            wanted=-2 if i==j and i in remove2 else 0
            assert A[i][j]==wanted and A[j][i]==wanted
    return [[A[i][j] for j in keep] for i in keep],len(remove2),len(remove0),(r0,r1,r2)
def build(n,edges):
    # Unsigned spanning-forest incidence completion, choose smallest root.
    parent=list(range(n))
    def find(i):
        while parent[i]!=i:i=parent[i]
        return i
    T=[];extra=[]
    for u,v in edges:
        a,b=find(u),find(v)
        if a==b:extra.append((u,v))
        else:parent[a]=b;T.append((u,v))
    groups={}
    for i in range(n):groups.setdefault(find(i),[]).append(i)
    roots=[min(g) for g in groups.values()]
    t=len(T);m=len(edges);c=len(roots);b=len(extra)
    M=[[int(i in e) for e in T]+[int(i==r) for r in roots] for i in range(n)]
    Mi=Matrix(M).inv()
    assert abs(int(Matrix(M).det()))==1
    Mi=[[int(x) for x in row] for row in Mi.tolist()]
    B=[[int(i in e) for e in edges] for i in range(n)]
    Q=[[sum(a*b for a,b in zip(B[i],B[j])) for j in range(n)] for i in range(n)]
    deg=[Q[i][i] for i in range(n)]
    H=[[deg[i]+deg[j]-2*Q[i][j] for j in range(n)] for i in range(n)]
    E=mul(Mi,[[int(i in edge) for edge in extra] for i in range(n)]) if extra else [[] for _ in range(n)]
    h=[sum(row) for row in Mi]
    d=[sum(a*b for a,b in zip(row,deg)) for row in Mi]
    A=mul(mul(Mi,H),transpose(Mi))
    U=[E[i]+[d[i],h[i]] for i in range(n)]
    assert all(A[i][j]==(-2 if i==j and i<t else 0)-2*sum(a*b for a,b in zip(E[i],E[j]))+d[i]*h[j]+h[i]*d[j] for i in range(n) for j in range(n))
    return Q,H,deg,A,U,t,c,b,h
def rank_mod(A,p):
    A=[[int(x)%p for x in row] for row in A];r=0
    if not A:return 0
    for j in range(len(A[0])):
        i=next((i for i in range(r,len(A)) if A[i][j]),None)
        if i is None:continue
        A[r],A[i]=A[i],A[r];inv=pow(A[r][j],-1,p)
        A[r]=[x*inv%p for x in A[r]]
        for i in range(len(A)):
            if i!=r:
                c=A[i][j]
                A[i]=[(a-c*b)%p for a,b in zip(A[i],A[r])]
        r+=1
        if r==len(A):break
    return r
def solution_mod(Q,p):
    n=len(Q);A=[[x%p for x in row]+[1] for row in Q];r=0;piv=[]
    for j in range(n):
        i=next((i for i in range(r,n) if A[i][j]),None)
        if i is None:continue
        A[r],A[i]=A[i],A[r];inv=pow(A[r][j],-1,p);A[r]=[x*inv%p for x in A[r]]
        for i in range(n):
            if i!=r:
                c=A[i][j];A[i]=[(a-c*b)%p for a,b in zip(A[i],A[r])]
        piv.append(j);r+=1
    if any(row[-1] and not any(row[:-1]) for row in A):return r,None
    sol=[0]*n
    for i,j in enumerate(piv):sol[j]=A[i][-1]
    return r,sol
def val(x,p):
    if not x:return None
    z=0
    while x%p==0:z+=1;x//=p
    return z
def local_diag(S,p):
    return sorted(val(x,p) for x in S if x)+[None]*sum(x==0 for x in S)
def tests():
    graphs=[]
    for n in range(1,6):
        E=list(itertools.combinations(range(n),2))
        for mask in range(1<<len(E)):graphs.append((n,[e for i,e in enumerate(E) if mask>>i&1]))
    rng=random.Random(1300)
    for n in range(6,13):
        E=list(itertools.combinations(range(n),2))
        for _ in range(25):
            edges=[e for e in E if rng.randrange(4)==0]
            graphs.append((n,edges))
        for _ in range(25):
            edges=[(rng.randrange(i),i) for i in range(1,n) if rng.randrange(5)]
            graphs.append((n,edges))
    forests=0;ranks=0;odd=0;maxcore=0;maxforest=0
    for n,edges in graphs:
        Q,H,d,A,U,t,c,b,h=build(n,edges);m=len(edges)
        S=snf(H);core,a,z,(r0,r1,r2)=split_core(A,U,t)
        assert len(core)<=3*b+5 and r0<=b+1 and r1<=b+2 and r2<=b+2
        assert S==reorder_diag(snf(core)+[2]*a+[0]*z),(n,edges,S,core)
        maxcore=max(maxcore,len(core))
        for p in [2,3,5,7,11,13,17]:
            if p==2: expected=0 if len({x%2 for x in d})==1 else 2
            else:
                qr,sol=solution_mod(Q,p);k=n-qr
                if sol is None: expected=n-k+(m%p!=0)
                else:expected=n-k-2+rank_mod([[4-n,-2*sum(sol)],[-2*m,4-n]],p)
            assert rank_mod(H,p)==expected,(n,edges,p,expected)
            ranks+=1
        if b==0:
            forests+=1;maxforest=max(maxforest,len(core))
            assert len(core)<=5
            if m>=2:
                g=reduce(math.gcd,(abs(x) for x in h[t:]),0);s=sum(h[:t]);w=sum(x*x for x in h[:t]);q=s-2
                C=[[0,0,2*g],[0,m,q],[2*g,q,w]]
                D1=math.gcd(2*g,m,q,w);D2=math.gcd(4*g*g,2*g*m,2*g*q,m*w-q*q);D3=4*g*g*m
                cs=snf(C);assert cs[0]==D1 and cs[0]*cs[1]==D2 and math.prod(cs)==D3
                for p in [3,5,7,11,13,17]:
                    assert local_diag(S,p)==local_diag(cs+[1]*(m-2)+[0]*(c-1),p),(n,edges,p,S,C)
                    odd+=1
    print(json.dumps(dict(graphs=len(graphs),forests=forests,rank_comparisons=ranks,odd_primary_comparisons=odd,core_max=maxcore,forest_core_max=maxforest,status="PASS"),separators=(",",":")))
if __name__=="__main__":tests()

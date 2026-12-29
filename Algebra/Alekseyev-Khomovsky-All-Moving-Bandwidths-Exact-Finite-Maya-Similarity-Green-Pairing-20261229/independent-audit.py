#!/usr/bin/env python3
"""Independent exact finite-field diagnostics; Python 3.8+, stdlib only.
Moving theorem: literal boundary minors and independently expanded Laplace Q.
Symmetric companion: symplectic flux, primitive projector and full-state readout.
Finite fixtures supplement, but do not replace, the symbolic proofs.
"""
from itertools import combinations
from math import comb
from random import Random
import sys
P=101
def zero(r,c): return [[0]*c for _ in range(r)]
def eye(n): return [[int(i==j) for j in range(n)] for i in range(n)]
def tr(A): return list(map(list,zip(*A)))
def mm(A,B): return [[sum(a*b for a,b in zip(row,col))%P for col in zip(*B)] for row in A]
def scale(A,k): return [[x*k%P for x in r] for r in A]
def sub(A,B): return [[(x-y)%P for x,y in zip(a,b)] for a,b in zip(A,B)]
def take(A,I,J): return [[A[i][j] for j in J] for i in I]
def det(A):
    A=[r[:] for r in A]; n=len(A); v=1
    for i in range(n):
        j=next((j for j in range(i,n) if A[j][i]%P),None)
        if j is None:return 0
        if j!=i:A[i],A[j]=A[j],A[i];v=-v
        t=A[i][i]%P;v=v*t%P;u=pow(t,-1,P)
        for j in range(i+1,n):
            t=A[j][i]*u%P
            for k in range(i,n):A[j][k]=(A[j][k]-t*A[i][k])%P
    return v%P
def inv(A):
    n=len(A); B=[r[:]+u for r,u in zip(A,eye(n))]
    for i in range(n):
        j=next(j for j in range(i,n) if B[j][i]%P)
        B[i],B[j]=B[j],B[i]; t=pow(B[i][i]%P,-1,P); B[i]=[x*t%P for x in B[i]]
        for j in range(n):
            if j!=i:
                t=B[j][i];B[j]=[(x-t*y)%P for x,y in zip(B[j],B[i])]
    return [r[n:] for r in B]
def ext(A,k):
    I=list(combinations(range(len(A)),k)); return [[det(take(A,i,j)) for j in I] for i in I]
def states(m,p,n):
    ans=[]
    for j in range(min(m,p)+1):
        for A in combinations(range(1,m+1),j):
            for B in combinations(range(1,p+1),j):
                x=sorted(j+1-b for b in B); y=sorted(j+1-(m+1 if a==1 and 1 in B else a) for a in A)
                R=tuple(r for r in range(1,n+j+1) if r-n not in x)
                C=tuple(c for c in range(1,n+j+1) if c-n not in y)
                ans.append((x,y,R,C))
    return ans
def fixture(m,p,seed,symmetric=False):
    d=m+p;n=2*d+3; lim=n+2*d+4; rng=Random(seed)
    T={}
    for r in range(1,lim+1):
        for s in range(max(1,r-m),min(lim,r+p)+1):
            if symmetric and s<r: T[r,s]=T[s,r]
            else: T[r,s]=rng.randrange(1 if s-r in (-m,p) else 0,P)
    t=lambda r,s:T.get((r,s),0)
    q=lambda r:t(r,r+p)
    V=eye(lim)
    for b in range(p+1,lim+1):
        for a in range(max(1,b-d),b+1):V[a-1][b-1]=t(b-p,a)*pow(q(b-p),-1,P)%P
    L=inv(V)
    def F(u):
        A=zero(d,d)
        for i in range(d-1):A[i+1][i]=1
        for i in range(d):A[i][-1]=-t(u+m+1,u+i+1)*pow(q(u+m+1),-1,P)%P
        return A
    def KSH(u):
        st=states(m,p,u); Is=list(combinations(range(d),p))
        K=zero(len(Is),len(st));S=zero(len(st),len(st))
        def c(r):
            if r>=1:return [int(i==r-1) for i in range(d)]
            v=eye(d)
            for a in range(u+r-1,u):v=mm(v,F(a))
            return [row[0] for row in inv(v)]
        for a,(x,y,R,C) in enumerate(st):
            j=len(x); gamma=y+list(range(j+1,j+p+1))
            top=tr([c(r) for r in gamma]); bot=[[L[u+p+r-1][u+s-1] for s in gamma] for r in x]
            for i,I in enumerate(Is):K[i][a]=det([top[ii] for ii in I]+bot)
            v=(-1)**((sum(x)+sum(y))%2)
            for r in range(u+1,u+j+1):v=v*q(r)%P
            for r in x:v=v*pow(q(u+r),-1,P)%P
            S[a][a]=v%P
        H=[[t(r,s)*pow(q(r),-1,P)%P for s in range(u+1,u+d+1)] for r in range(u+m,u-p,-1)]
        B=mm(inv(tr(K)),inv(S))
        return K,S,H,B
    K,S,H,B=KSH(n); K1,S1,H1,B1=KSH(n+1)
    st=states(m,p,n);st1=states(m,p,n+1);D=len(st)
    idx={(R,C):i for i,(_,_,R,C) in enumerate(st)}
    Q=zero(D,D)
    for i,(_,_,R,C) in enumerate(st1):
        if R[-1]>=C[-1]:
            for j,c in enumerate(C):
                v=t(R[-1],c)
                if v:Q[i][idx[(R[:-1],C[:j]+C[j+1:])]]=(Q[i][idx[(R[:-1],C[:j]+C[j+1:])]]+(-1)**(n+j)*v)%P
        else:
            for j,r in enumerate(R):
                v=t(r,C[-1])
                if v:Q[i][idx[(R[:j]+R[j+1:],C[:-1])]]=(Q[i][idx[(R[:j]+R[j+1:],C[:-1])]]+(-1)**(n+j)*v)%P
    def phys(u):
        return [[det([[t(r,c) for c in C] for r in R])] for _,_,R,C in states(m,p,u)]
    assert mm(Q,phys(n))==phys(n+1)
    v=1
    for r in range(1,n+1):v=v*q(r)%P
    U=[[det(take(L,range(p),[n+i for i in I]))] for I in combinations(range(d),p)]
    assert scale(mm(mm(S,tr(K)),U),(-1)**(n*p)*v)==phys(n)
    C=zero(d,d)
    for i in range(d-1):C[i+1][i]=1
    for i in range(d):
        r=n+m+1-i;C[i][-1]=-t(r,n+1)*pow(q(r),-1,P)%P
    assert mm(H1,tr(F(n)))==mm(C,H)
    s=(-1)**p*q(n+1)
    assert mm(B1,Q)==scale(mm(ext(tr(F(n)),p),B),s)
    A=mm(ext(H,p),B); A1=mm(ext(H1,p),B1)
    assert mm(A1,Q)==scale(mm(ext(C,p),A),s)
    if not symmetric:return D*D
    def frame(u):
        G=eye(d)
        for i in range(m):
            for j in range(m):G[m+i][m+j]=t(u+i+1,u+m+j+1)
        W=zero(d,d)
        for i in range(m):W[i][m+i]=1;W[m+i][i]=P-1
        return G,W
    D0,J=frame(n);D1,_=frame(n+1); G=mm(mm(D1,tr(F(n))),inv(D0))
    assert mm(mm(tr(G),J),G)==J
    Z=mm(ext(D0,m),B); Z1=mm(ext(D1,m),B1);Eg=ext(G,m)
    assert mm(Z1,Q)==scale(mm(Eg,Z),s)
    assert Z[0]==eye(D)[0]
    if m==1: proj=eye(D)
    else:
        high=list(combinations(range(d),m));low=list(combinations(range(d),m-2));idxhi={e:k for k,e in enumerate(high)}
        Lw=zero(D,len(low))
        for j,I in enumerate(low):
            for i in range(m):
                if i in I or m+i in I:continue
                seq=(i,m+i)+I;sgn=(-1)**sum(a>b for a,b in combinations(seq,2))
                Lw[idxhi[tuple(sorted(seq))]][j]=sgn%P
        c=tr(Lw)
        proj=sub(eye(D),mm(mm(Lw,inv(mm(c,Lw))),c))
        assert mm(c,proj)==zero(len(low),D)
        assert mm(proj,Lw)==zero(D,len(low))
        assert sum(proj[i][i] for i in range(D))%P==(D-len(low))%P
    assert mm(proj,proj)==proj and proj[0]==eye(D)[0]
    assert mm(proj,Eg)==mm(Eg,proj)
    assert mm(mm(proj,Z1),Q)==scale(mm(Eg,mm(proj,Z)),s)
    return D*D
if __name__=='__main__':
    if len(sys.argv)==1 or sys.argv[1]=='moving':
        n=entries=0
        for m,p in [(1,1),(1,4),(2,4),(3,4),(4,2),(4,3),(4,4),(2,5),(5,2)]:
            for P in [2,3,7,101]:
                entries+=fixture(m,p,100*m+p);n+=1
        print('moving exact fixtures',n,'full equality entries',entries)
    if len(sys.argv)==1 or sys.argv[1]=='symmetric':
        n=entries=0
        for m in range(1,5):
            for P in [11,101]:
                for seed in range(3):
                    entries+=fixture(m,m,seed+100*m,True);n+=1
        print('symmetric exact fixtures',n,'full equality entries',entries)

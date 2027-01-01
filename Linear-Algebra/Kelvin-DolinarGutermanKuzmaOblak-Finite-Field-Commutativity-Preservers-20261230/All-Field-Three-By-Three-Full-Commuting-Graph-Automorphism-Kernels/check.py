#!/usr/bin/env python3
# Independent diagnostics: exact arithmetic in F2,F3,F4, not proof.
from itertools import product
from collections import Counter, defaultdict
import math

def verify(q):
    def add(a,b): return a^b if q==4 else (a+b)%q
    def mul(a,b):
        if q!=4: return a*b%q
        x=0
        for i in range(2):
            if b>>i&1: x^=a<<i
        return x^7 if x&4 else x
    A=[[add(a,b) for b in range(q)] for a in range(q)]
    M=[[mul(a,b) for b in range(q)] for a in range(q)]
    neg=[next(b for b in range(q) if A[a][b]==0) for a in range(q)]
    inv=[0]+[next(b for b in range(1,q) if M[a][b]==1) for a in range(1,q)]
    def plus(X,Y):return tuple(A[a][b] for a,b in zip(X,Y))
    def smul(c,X):return tuple(M[c][a] for a in X)
    def minus(X,Y):return plus(X,smul(neg[1],Y))
    def norm(X):
        X=list(X)
        X[0]=A[X[0]][neg[X[8]]];X[4]=A[X[4]][neg[X[8]]];X[8]=0
        first=next((a for a in X if a),0)
        return smul(inv[first],X) if first else None
    def mp(X,Y):
        Z=[]
        for i in range(3):
            for j in range(3):
                s=0
                for k in range(3):s=A[s][M[X[3*i+k]][Y[3*k+j]]]
                Z.append(s)
        return tuple(Z)
    def rank(rows):
        R=[list(r) for r in rows]
        rr=0
        for c in range(len(R[0])):
            p=next((p for p in range(rr,len(R)) if R[p][c]),None)
            if p is None: continue
            R[rr],R[p]=R[p],R[rr]
            R[rr]=[M[inv[R[rr][c]]][x] for x in R[rr]]
            for i in range(rr+1,len(R)):
                s=neg[R[i][c]]
                if s: R[i]=[A[x][M[s][y]] for x,y in zip(R[i],R[rr])]
            rr+=1
            if rr==len(R):break
        return rr
    def prj(n):
        for i in range(n):
            for tail in product(range(q),repeat=n-i-1):
                yield (0,)*i+(1,)+tail
    I=(1,0,0,0,1,0,0,0,1)
    E=[tuple(int(i==j) for i in range(9)) for j in range(9)]
    core={}; regular={}; maps=0
    for x in prj(8):
        X=x+(0,); Y=mp(X,X)
        # independent dimension of centralizer from full commutator linear map
        dim=9-rank([minus(mp(X,e),mp(e,X)) for e in E]); maps+=1
        if norm(Y) in (None,X):
            assert dim==5
            R=[plus(X,smul(c,I)) for c in range(q)]
            rr=[r for r in R if rank([r[:3],r[3:6],r[6:]])==1]
            assert len(rr)==1
            z=rr[0]
            p0=next(tuple(z[i+3*j] for j in range(3)) for i in range(3) if any(z[i+3*j] for j in range(3)))
            l0=next(z[3*i:3*i+3] for i in range(3) if any(z[3*i:3*i+3]))
            def normal(s):return smul(inv[next(a for a in s if a)],s)
            core[X]=(normal(p0),normal(l0))
        else:
            assert dim==3
            span=frozenset([norm(Y)]+[norm(plus(X,smul(c,Y))) for c in range(q)])
            assert len(span)==q+1 and None not in span
            regular[X]=span
    assert len(core)+len(regular)==(q**8-1)//(q-1)
    v=q*q+q+1
    assert len(core)==v*v and len(set(core.values()))==v*v
    G=defaultdict(set); neigh={x:set() for x in core}
    for x,R in regular.items():G[R].add(x)
    attachments=Counter(); per=Counter(); checks=0
    def dot(p,l):
        z=0
        for a,b in zip(p,l):z=A[z][M[a][b]]
        return z
    incidence={x:dot(*core[x])==0 for x in core}
    for R,K in G.items():
        D=R&core.keys()
        assert K==R-D
        for x,y in product(K,R):
            assert mp(x,y)==mp(y,x); checks+=1
        ty=tuple(sorted(incidence[x] for x in D))
        attachments[ty]+=1
        per[frozenset(D)]+=1
    pairs=0
    for i,x in enumerate(core):
        for y in list(core)[i:]:
            p,l=core[x]; r,s=core[y]
            cond=(dot(p,s)==dot(r,l)==0)
            if x!=y:
                assert (mp(x,y)==mp(y,x))==cond
            if cond:neigh[x].add(y);neigh[y].add(x)
            pairs+=1
    # exact reconstructed rook pairs, with loops only at incident vertices.
    rook=0
    for i,x in enumerate(core):
        p,l=core[x]
        assert len(neigh[x])==(q+1)**2
        assert (x in neigh[x])==incidence[x]
        for y in list(core)[i+1:]:
            r,s=core[y]
            cnt=len(neigh[x]&neigh[y])
            assert cnt==(q+1 if p==r or l==s else 1)
            rook+=1
    N0=q*q*v;N1=(q+1)*v;GL3=q**3*(q-1)**3*(q+1)*v
    expected={():GL3//(3*(q**3-1)),(False,):N0*q*(q-1)//2,(True,):N1*(q-1),(False,True):N0*(q+1)}
    if q>=3:expected[(False,False,False)]=GL3//(6*(q-1)**3)
    assert attachments==expected,(attachments,expected)
    for D,c in per.items():
        if not D: target=expected[()]
        elif len(D)==1: target=q-1 if incidence[next(iter(D))] else q*(q-1)//2
        else: target=1
        assert c==target
    print(f'F{q}: projective vertices={maps}, core={len(core)}, regular cliques={len(G)}, commutator checks={checks+pairs}, reconstructed rook pairs={rook}, attachments={dict(sorted(attachments.items()))}',flush=True)

for q in [2,3,4]:verify(q)

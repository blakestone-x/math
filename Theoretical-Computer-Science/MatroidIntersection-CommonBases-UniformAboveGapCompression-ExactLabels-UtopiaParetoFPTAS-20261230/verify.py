#!/usr/bin/env python3
from fractions import Fraction as F
from itertools import combinations
from random import Random
from math import floor, ceil
rng=Random(20261230)
def rank(A,S,p):
    B=[[row[j]%p for j in S] for row in A]; i=0
    for j in range(len(S)):
        t=next((a for a in range(i,len(B)) if B[a][j]),None)
        if t is None: continue
        B[i],B[t]=B[t],B[i]; q=pow(B[i][j],-1,p)
        B[i]=[q*x%p for x in B[i]]
        for a in range(len(B)):
            if a!=i:
                q=B[a][j];B[a]=[(x-q*y)%p for x,y in zip(B[a],B[i])]
        i+=1
        if i==len(B):break
    return i
def det(A,S,p):
    if not S:return 1
    B=[[row[j]%p for j in S] for row in A]; ans=1
    for i in range(len(S)):
        t=next((a for a in range(i,len(B)) if B[a][i]),None)
        if t is None:return 0
        if i!=t: B[i],B[t]=B[t],B[i];ans=-ans
        q=B[i][i];ans=ans*q%p
        inv=pow(q,-1,p);B[i]=[inv*x%p for x in B[i]]
        for a in range(i+1,len(B)):
            q=B[a][i];B[a]=[(x-q*y)%p for x,y in zip(B[a],B[i])]
    return ans%p
def contract(A,J,R,p):
    B=[[row[j]%p for j in J+R] for row in A]
    for i in range(len(J)):
        t=next(a for a in range(i,len(B)) if B[a][i])
        B[i],B[t]=B[t],B[i]; q=pow(B[i][i],-1,p)
        B[i]=[q*x%p for x in B[i]]
        for a in range(len(B)):
            if i!=a:
                q=B[a][i];B[a]=[(x-q*y)%p for x,y in zip(B[a],B[i])]
    return [row[len(J):] for row in B[len(J):]]
def objective(A,B,p,S0,Ss,m,r):
    z=[]
    for M in (A,B):
        for _ in range(5):
            I=tuple(e for e in S0 if rng.randrange(2))
            S=tuple(e for e in range(m) if rank(M,I+(e,),p)==len(I))
            # closure of subset of S0: exact rank and tightness.
            assert rank(M,S,p)==len(I) and len(set(S0)&set(S))==len(I)
            z.append((frozenset(S),len(I),F(rng.randrange(0,10))))
    # singleton with same rank one in both matroids; fractional dual terms.
    e=S0[0]
    z.extend([(frozenset([e]),1,F(1,3)),(frozenset([e]),1,F(2,3))])
    z=[t for t in z if t[2]]
    s=[F(0) if i in S0 else F(rng.choice([0,1,3,13,10**8])) for i in range(m)]
    y=F(rng.randrange(-20,21))
    w=[y-sum((v for S,rr,v in z if e in S),F(0))+s[e] for e in range(m)]
    assert all(v.denominator==1 for v in w)
    mu=sum(w[e] for e in S0)
    def gap(S):return sum(w[e] for e in S)-mu
    def expr(S):return sum(s[e] for e in S)+sum(v*(rr-len(set(S)&A)) for A,rr,v in z)
    b=r*(1+len(z));L=b+1
    def compress(cap,scale):
        V=[floor(scale*min(v,cap)) for v in s]
        Z=[floor(scale*min(v,cap)) for _,_,v in z]
        c=[V[e]+sum(q for (A,rr,v),q in zip(z,Z) if e not in A) for e in range(m)]
        C=sum(q*(r-rr) for (A,rr,v),q in zip(z,Z))
        return lambda S:sum(c[e] for e in S)-C
    for S in Ss: assert gap(S)==expr(S)>=0
    for K in [0,1,2,5,10,50,10**8,10**9]:
        D=compress(K+1,L);assert min(map(D,Ss))==0
        for S in Ss:
            g=gap(S);d=D(S)
            assert (g<=K)==(d<=L*K)
            if g<=K: assert ceil(F(d,L))==g
    return gap,compress,b,len(Ss)*8
tests=pareto=contractions=0
for p in (2,3,5):
    for _ in range(70):
        r=rng.choice([2,3,4]);m=2*r+1
        A=[[rng.randrange(p) for _ in range(m)] for _ in range(r)]
        B=[[rng.randrange(p) for _ in range(m)] for _ in range(r)]
        Ss=[S for S in combinations(range(m),r) if det(A,S,p)*det(B,S,p)%p]
        if not Ss:continue
        for _ in range(4):
            S0=rng.choice(Ss);J=tuple(sorted(rng.sample(S0,rng.randrange(r+1))))
            R=tuple(i for i in range(m) if i not in J)
            a,b=contract(A,J,R,p),contract(B,J,R,p)
            scalar=None
            for I in combinations(range(len(R)),r-len(J)):
                U=tuple(sorted(J+tuple(R[i] for i in I)))
                old=det(A,U,p)*det(B,U,p)%p
                new=det(a,I,p)*det(b,I,p)%p
                assert bool(old)==bool(new)
                if new:
                    q=old*pow(new,-1,p)%p
                    if scalar is None:scalar=q
                    else:assert scalar==q
                contractions+=1
        obj=[]
        for _ in range(3):
            g,C,b,t=objective(A,B,p,rng.choice(Ss),Ss,m,r)
            obj.append((g,C,b));tests+=t
        labs={e:rng.randrange(2) for e in range(m)}
        for label in (0,1):
            feasible=[S for S in Ss if sum(labs[e] for e in S)%2==label]
            for S in feasible:
                eps=F(1,2); conditions=[]
                for gap,comp,b in obj:
                    d=gap(S)
                    if d==0:
                        conditions.append((comp(1,b+1),0));continue
                    H=F(1)
                    while H<d:H*=1+eps/4
                    a=eps*H/(4*b)
                    conditions.append((comp(4*H,1/a),floor(H/a)))
                covered=[R for R in feasible if all(D(R)<=k for D,k in conditions)]
                assert S in covered
                for R in covered:
                    assert all(g(R)<=(1+eps)*g(S) for g,_,_ in obj)
                    pareto+=1
print("Exact rational gap-window tests:",tests)
print("Finite-field pivot contraction minor-product tests:",contractions)
print("Three-objective exact-label Pareto witness checks:",pareto)
print("ALL CHECKS PASS")

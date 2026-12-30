#!/usr/bin/env python3
"""Exact finite diagnostics for the tensor and amplification proof.
The full theorem is proved by induction in the manuscript. Seed checker is
separately available in the immutable preceding research note.
"""
from itertools import product
seed_strings = {(0,0):"345367345364375346357346534735436.",
                (0,1):"3453673453643753463573463543763453.",
                (1,0):"43563743563475346357346534735436.",
                (1,1):"435637435634753463573463543763453."}
seed = (34,(0,1),tuple(range(3,8)),
        {key:tuple(0 if x=="." else int(x) for x in s)
         for key,s in seed_strings.items()})
def tensor(A,B):
    L,P,agents,W=A
    K,Q,other,V=B
    R=max(P)
    assert L>=2*R+1
    lift={a:L*(a-1)+R+1 for a in other}
    combined=tuple(sorted(p+L*q for p in P for q in Q))
    result={}
    for p,p1,q,q1 in product(P,P,Q,Q):
        block=V[q,q1]
        out=[]
        cur=p
        for j,label in enumerate(block):
            nxt=p1 if j+1==len(block) else P[0]
            part=W[cur,nxt]
            assert part[-1]==0
            out.extend(part[:-1])
            out.append(lift[label] if label else 0)
            cur=nxt
        result[p+L*q,p1+L*q1]=tuple(out)
    return L*K,combined,agents+tuple(lift.values()),result
def amplify(A):
    L,P,agents,W=A
    new=L+1
    result={}
    for s,t in product(P,P):
        chain=(s,)+P+(t,)
        out=[]
        for i,(p,q) in enumerate(zip(chain,chain[1:])):
            word=W[p,q]
            out.extend(word[:-1])
            out.append(new if i<len(P) else 0)
        result[s,t]=tuple(out)
    return L*(len(P)+1),P,agents+(new,),result
def check(team,t,m):
    L,P,agents,W=team
    assert len(agents)==5*t+m and len(set(agents))==len(agents)
    assert len(P)==2**t and max(P)==(34**t-1)//33
    assert L==34**t*(2**t+1)**m
    # Check each individual block and record exact first/last agent appearances.
    F={};T={}
    for p,q in product(P,P):
        word=W[p,q]
        assert len(word)==L+q-p and word[-1]==0 and 0 not in word[:-1]
        first={};last={}
        for i,a in enumerate(word[:-1]):
            assert a in agents
            if a in last: assert i-last[a]>=a
            else:first[a]=i
            last[a]=i
        assert set(first)==set(agents)
        F[p,q]=first;T[p,q]=last
    # Since every agent occurs in every word, pairwise joins verify every
    # arbitrary concatenation for these finite instantiated parameter choices.
    for p,q,r in product(P,P,P):
        for a in agents:
            gap=len(W[p,q])+F[q,r][a]-T[p,q][a]
            assert gap>=a
    assert L+max(P)-1==34**t*(2**t+1)**m+(34**t-1)//33-1
    print("t",t,"m",m,"agents",len(agents),"potentials",len(P),
          "lifetime",L+max(P)-1,"templates",len(W),"joins",len(P)**3,"PASS")
check(seed,1,0)
A=tensor(seed,seed);check(A,2,0)
B=amplify(A);check(B,2,1)
check(amplify(B),2,2)
check(tensor(A,seed),3,0)
for k in range(10,1001):
    t=(k+5)//10
    m=k-5*t
    assert m>=0 and 20*t*m>=k*k-25
print("quadratic exponent rounding k=10..1000 PASS")

#!/usr/bin/env python3
"""Exact ordinary-period toy regression: a variable-pulse latch turns a
periodic marker off; accept/any pulse gives one-cell period, reject/no pulse
gives marker period W. Demonstrates multiple lag wires on one type pair,
mask-forced period divisibility, and no arbitrary initial seed.
"""
from itertools import combinations
R=527;C=(0,1,4)
labels=("Z","I","H","P","Lbar","L","Rbar","marker","K","Kbar","out")
D=dict(zip(labels,(10,18,34,53,76,104,130,166,240,338,378)))
A=set(C)|set(D.values())
diff=[(a-b)%R for a in A for b in A if a!=b]
assert len(diff)==len(set(diff))==182
protected={0}|set(diff)
F={next(r-c for c in C if c<r and r-c not in protected) for r in set(range(R))-A}

def rules(W,J):
    wires={
     "Z":[(0,0)],
     "I":[(0,1)],
     "H":[("Z",0)]+[("I",j) for j in sorted(J)],
     "P":[("H",0)],
     "Lbar":[("P",0),("L",1)],
     "L":[("Lbar",0)],
     "Rbar":[("I",0),("marker",W)],
     "marker":[("Rbar",0),("L",0)],
     "K":[("Z",0)],
     "Kbar":[("K",0)],
     "out":[("marker",0)]
    }
    S=set(F);expected={}
    for name,edges in wires.items():
        d=D[name];expected[d]=set()
        for src,h in edges:
            u=src if isinstance(src,int) else D[src]
            s=h*R+d-u
            assert d!=u and s>0 and s not in S
            S.add(s);expected[d].add((u,s))
    for d in A:
        got={((d-s)%R,s) for s in S if (d-s)%R in A}
        assert got==expected.get(d,set())
    return sorted(S)

def play(S,N):
    blocked=bytearray(N+max(S));P=bytearray(N)
    for n in range(N):
        if not blocked[n]:
            P[n]=1
            for s in S:blocked[n+s]=1
    return P
def least(word):
    f=[0]*len(word);j=0
    for i in range(1,len(word)):
        while j and word[j]!=word[i]:j=f[j-1]
        if word[j]==word[i]:j+=1
        f[i]=j
    p=len(word)-f[-1]
    return p if len(word)%p==0 else len(word)
tot=cases=accept=reject=0
for W in range(3,9):
    for cnt in range(min(3,W-2)+1):
        for Jt in combinations(range(1,W-1),cnt):
            J=set(Jt);S=rules(W,J)
            cells=6*W+4;P=play(S,R*cells)
            marker=[];latch=0
            for i in range(cells):
                pulse=int(i in J)
                latch=int(latch or pulse)
                rb=int(not(i==0 or (marker[i-W] if i>=W else 0)))
                mark=(1-rb)*(1-latch);marker.append(mark)
                e=bytearray(R)
                for c in C:e[c]=1
                for g,z in zip(labels,(0,int(i==0),1-pulse,pulse,1-latch,latch,rb,mark,1,0,1-mark)):
                    e[D[g]]=z
                assert P[i*R:(i+1)*R]==e
            p=R if J else R*W
            start=2*W*R
            assert P[start:start+2*p]==P[start+p:start+3*p]
            # Matching complete recurrence windows certifies infinite period.
            assert P[start:start+max(S)]==P[start+p:start+p+max(S)]
            assert least(P[start:start+p])==p
            tot+=len(P);cases+=1;accept+=bool(J);reject+=not bool(J)
print("exact rulesets",cases,"pulse/accept",accept,"no-pulse/reject",reject,"ordinary outcomes",tot)
print("FIXED MASK PERIOD-DECISION REGRESSION PASS")


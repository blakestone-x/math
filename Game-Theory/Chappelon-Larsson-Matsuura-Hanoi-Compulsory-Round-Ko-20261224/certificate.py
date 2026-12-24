#!/usr/bin/env python3
"""Exhaustive finite certificate for the compulsory, round-ko Hanoi game."""
from itertools import product

def universe(n):
    for a in product(range(3), repeat=n):
        if len(set(a)) == 1:
            yield (a,-1,0)
        for d,p in enumerate(a):
            for m in range(1,8):
                if m>>p&1 and m.bit_count()>=2 and all(not (m>>q&1) for q in a[:d]):
                    yield (a,d,m)

def moves(s):
    a,last,m=s
    n=len(a)
    if last>=0 and len(set(a))==1:
        return []
    top=[n]*3
    for d,p in enumerate(a):
        top[p]=min(top[p],d)
    legal=[]; forced=[]
    for p,d in enumerate(top):
        if d==n: continue
        for q in range(3):
            if p==q or d>top[q] or (d==last and m>>q&1): continue
            b=list(a); b[d]=q
            t=(tuple(b),d,(m if d==last else 1<<p)|1<<q)
            legal.append(t)
            if top[q]==d+1 and d+1<n: forced.append(t)
    return forced or legal

def independent_moves(s):
    a,last,m=s; n=len(a)
    if last>=0 and len(set(a))==1: return set()
    legal=set(); forced=set()
    for d in range(n):
        p=a[d]
        if p in a[:d]: continue
        for q in range(3):
            if q==p or q in a[:d] or (last==d and m & (1<<q)): continue
            mask=((m | (1<<q)) if last==d else (1<<p)+(1<<q))
            b=a[:d]+(q,)+a[d+1:]
            t=(b,d,mask)
            legal.add(t)
            if d+1<n and a[d+1]==q: forced.add(t)
    return forced or legal

def certificate(n):
    S=set(universe(n))
    N={s:moves(s) for s in S}
    assert all(set(N[s])==independent_moves(s) and set(N[s])<=S for s in S)
    rank={s:('L',0) for s in S if not N[s]}
    for k in range(1,len(S)+1):
        new={}
        for s in S-rank.keys():
            if any(t in rank and rank[t][0]=='L' for t in N[s]):
                new[s]=('W',k)
            elif all(t in rank and rank[t][0]=='W' for t in N[s]):
                new[s]=('L',k)
        if not new: break
        rank.update(new)
    # Independent certificate verification; unlabelled states are draws.
    for s in S:
        label,r=rank.get(s,('D',-1))
        T=[rank.get(t,('D',-1)) for t in independent_moves(s)]
        assert (not T)==(s[1]>=0 and len(set(s[0]))==1)
        if label=='W':
            assert any(l=='L' and q<r for l,q in T)
        elif label=='L':
            assert all(l=='W' and q<r for l,q in T)
        else:
            assert T and not any(l=='L' for l,q in T) and any(l=='D' for l,q in T)
    ans=(len(S),sum(v[0]=='W' for v in rank.values()),sum(v[0]=='L' for v in rank.values()),len(S)-len(rank),rank.get(((0,)*n,-1,0),('D',-1)),max(r for l,r in rank.values()))
    print(n,ans)
    if n==5: assert all(0<=s[1]<=3 for s in rank)
    return ans

def main():
    expected={2:(36,18,18,0,('L',4),4),
              3:(108,60,48,0,('L',10),10),
              4:(324,180,144,0,('L',20),20),
              5:(972,210,159,603,('D',-1),17)}
    for n,ans in expected.items(): assert certificate(n)==ans
    print('PASS: 5-disk decisive states all have last disk among the four smallest.')

if __name__=='__main__': main()

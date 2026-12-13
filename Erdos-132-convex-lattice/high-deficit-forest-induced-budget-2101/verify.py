#!/usr/bin/env python3
"""Finite diagnostic of the combinatorial allowances; no geometry oracle."""
import itertools
from functools import lru_cache
from collections import Counter

stats=Counter()
def induced(edges):
    # Direct conflict graph: equal or adjacent endpoints.
    adj={(x,y) for a,b in edges for x,y in ((a,b),(b,a))}
    masks=[sum(1<<j for j,g in enumerate(edges) if
               any(x==y or (x,y) in adj for x in f for y in g))
           for f in edges]
    @lru_cache(None)
    def opt(s):
        if not s:
            return 0
        j=(s&-s).bit_length()-1
        return max(opt(s^(1<<j)),1+opt(s&~masks[j]))
    return opt((1<<len(edges))-1)

def profile(t,leaves):
    edges=[(i,i+1) for i in range(t)]
    # Recover actual turn diagonals from the unsuppressed edge list.
    words=[]
    fresh=t+1
    for j,e in enumerate(edges):
        words.append(e)
        if j+1<t:
            for _ in range(leaves[j+1]):
                words.append((j+1,fresh))
                fresh+=1
    diag=[]
    for left,mid,right in zip(words,words[1:],words[2:]):
        if not (set(left)&set(right)):
            x,=set(left)-set(mid)
            y,=set(right)-set(mid)
            diag.append((x,y))
    assert len(diag)==max(t-2,0)
    r=induced(words)
    assert t<=3*r
    stats["decorations"]+=1
    for flags in itertools.product((False,True),repeat=leaves.count(0)):
        it=iter(flags)
        S={j for j in range(1,t) if not leaves[j] and next(it)}
        if any(j+1 in S for j in S):
            continue
        T=(1 in S)+(t-1 in S)
        M=sum(x in S or y in S for x,y in diag)
        inn=S-{1,t-1}
        graph={j:set() for j in inn}
        loose=set()
        for x,y in diag:
            for w,z in ((x,y),(y,x)):
                if w in inn:
                    if z in inn:
                        graph[w].add(z)
                    else:
                        loose.add(w)
        unseen=inn.copy()
        L=0
        while unseen:
            p=unseen.pop()
            found={p}
            bfs=[p]
            for x in bfs:
                for y in graph[x]:
                    if y not in found:
                        found.add(y)
                        unseen.remove(y)
                        bfs.append(y)
            if not (found&loose):
                L+=1
                stats["profitable_links"]+=len(found)-1
        allowance=3+len(diag)+len(S)-T-M
        R=3 if t<=2 else t+1+L
        assert allowance<=R<=4*r
        assert R<=fresh+1
        if R>fresh:
            assert R<=3*r
            stats["positive"]+=1
        if R==fresh==4*r:
            assert t==3 and fresh==4
            stats["neutral_extreme"]+=1
        stats["profiles"]+=1
for t in range(1,13):
    for counts in itertools.product(range(3 if t<=7 else 2),repeat=t-1):
        profile(t,[-1]+list(counts))
# Faces of an ordinary jump P,Q,U,V; possible selected endpoints 0/2 and 1/3.
for a,b in itertools.product((-1,0,2),(-1,1,3)):
    marked={a,b}-{-1}
    legs=[(0,3),(1,2)]
    doubles=[(0,1),(2,3)]
    for m in range(16):
        contacts=[q for i,q in enumerate(legs+doubles) if (m>>i)&1]
        if m>=12 or any(set(q)&marked for q in contacts):
            continue
        assert len(contacts)+len(marked)<=3
        stats["vacancies"]+=1
    for m in range(16):
        if any((m>>i)&1 for i in marked):
            continue
        assert m.bit_count()-1+len(marked)<=3
        stats["occupied"]+=1
for k in sorted(stats):
    print(k,stats[k])
for W in (9,10):
    print("W",W,"cut",W+32*(W//2)-3,"no cut",6*W-1)

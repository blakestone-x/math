#!/usr/bin/env python3
"""Two local O26 port checks, not an enumeration of ordinary O26 seeds or marks."""
from itertools import combinations, permutations

def kernels(n):
    edges = list(combinations(range(n), 2))
    idx = {e:i for i,e in enumerate(edges)}
    seen = set()
    chosen = []
    degree = [0]*n
    def rec(v):
        if v == n:
            key = sum(1 << idx[e] for e in chosen)
            if key in seen:
                return
            es = tuple(chosen)
            for pi in permutations(range(n)):
                seen.add(sum(1 << idx[tuple(sorted((pi[x], pi[y])))] for x,y in es))
            yield es
            return
        cand = [u for u in range(v+1,n) if degree[u]<3]
        for ns in combinations(cand,3-degree[v]):
            for u in ns:
                chosen.append((v,u));degree[u]+=1
            yield from rec(v+1)
            for u in ns:
                chosen.pop();degree[u]-=1
    return list(rec(0))

def girth6(n, es):
    adj=[[] for _ in range(n)]
    for x,y in es:
        adj[x].append(y);adj[y].append(x)
    def short(root,v,prev,dep):
        if dep==5:
            return False
        return any(u==root or short(root,u,v,dep+1) for u in adj[v] if u!=prev)
    return not any(short(v,v,-1,0) for v in range(n))

def isforest(es, selected):
    par = list(range(15))
    def root(x):
        while x!=par[x]: x=par[x]
        return x
    for x,y in es:
        if (1 << x) & selected and (1 << y) & selected:
            a,b=root(x),root(y)
            if a==b: return False
            par[a]=b
    return True

def match(es, augmented, j=0, bits=1<<14, count=0):
    if not isforest(augmented,bits): return False
    if count==4: return True
    for i in range(j,len(es)):
        x,y=es[i]; mask=(1<<x)|(1<<y)
        if not (bits&mask) and match(es,augmented,i+1,bits|mask,count+1):
            return True
    return False

def check8():
    result=[]
    for seed in kernels(8):
        valid=win=0
        for J in combinations(seed,6):
            P=8; es=[]
            for x,y in seed:
                if (x,y) in J: es.append((x,y))
                else:
                    es.extend([(x,P),(P,y)]);P+=1
            if not girth6(14,es): continue
            valid+=1
            if any(match(es,es+[(q,14) for q in range(8,14) if q!=p])
                   for p in range(8,14)):
                win+=1
        result.append((valid,win))
    return result

def check6():
    result=[]
    for s in kernels(6):
        counts=[]
        for J in combinations(s,2):
            count=0
            for I0 in combinations(range(6),3):
                I=set(I0)
                if any(x in I and y in I for x,y in J): continue
                if all(any(e not in J and v in e and len(set(e)&I)==1 for e in s) for v in I):
                    count+=1
            counts.append(count)
        result.append((min(counts),sum(counts)))
    return result

if __name__=='__main__':
    six=check6();eight=check8()
    print('six:',six,'eight:',eight)
    assert sorted(six)==[(8,306),(8,318)]
    assert eight==[(0,0),(0,0),(0,0),(8,8),(20,20),(132,132)]


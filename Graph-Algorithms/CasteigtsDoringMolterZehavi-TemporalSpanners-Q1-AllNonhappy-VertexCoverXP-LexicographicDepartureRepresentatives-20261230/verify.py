"""Exact random finite diagnostics for departure representatives."""
from random import Random
from itertools import combinations
from collections import Counter
rng=Random(110719)
def out_tree(V,E,r,strict):
    # Undirected time-edge list, parents from earlier labels in strict case.
    reached={r}; tree=[]
    for t in sorted({e[2] for e in E}):
        snap=[e for e in E if e[2]==t]
        old=reached.copy()
        while True:
            add={}
            for a,b,_ in snap:
                if a in old and b not in reached: add[b]=(a,b,t)
                if b in old and a not in reached: add[a]=(b,a,t)
            if not add: break
            tree+=list(add.values()); reached.update(add)
            if strict: break
            old=reached.copy()
    return reached,tree
def key(e): return (min(e[0],e[1]),max(e[0],e[1]),e[2])
def check(V,E,X,strict,stat):
    trees={}
    for v in V:
        R,T=out_tree(V,E,v,strict)
        if R!=V:return
        trees[v]=T
    I=V-X; types={}; tdata={}
    for v in I:
        minimum={}
        for a,b,t in E:
            if a==v:h=b
            elif b==v:h=a
            else:continue
            assert h in X
            minimum[h]=min(minimum.get(h,t),t)
        times=sorted(set(minimum.values()))
        typ=tuple(tuple(sorted(h for h in minimum if minimum[h]==t)) for t in times)
        types.setdefault(typ,[]).append(v)
        tdata[v]=(tuple(times),minimum)
    keep=set()
    for x in X:keep.update(map(key,trees[x]))
    for typ,group in types.items():
        s=max(group,key=lambda v:tdata[v][0])
        keep.update(map(key,trees[s]))
        R,T=out_tree(V,[(a,b,-t) for a,b,t in E],s,strict)
        assert R==V
        keep.update(key((a,b,-t)) for a,b,t in T)
        for v in group:
            keep.update(key((v,h,t)) for h,t in tdata[v][1].items())
            if v==s:continue
            if tdata[v][0]==tdata[s][0]:stat['equal_vectors']+=1
            else:stat['strict_lex']+=1
    for v in V:
        assert out_tree(V,list(keep),v,strict)[0]==V
    stat['TC_certificates']+=1
    stat['certificate_edges']+=len(keep)
def run():
    stat={True:Counter(),False:Counter()}
    for n in (3,4,5,6,7):
        V=set(range(n))
        for d in range(1,min(n,4)):
            X=set(range(d)); pairs=[(a,b) for a,b in combinations(V,2) if a in X or b in X]
            for _ in range(200):
                E=[(a,b,t) for a,b in pairs for t in range(5) if rng.randrange(4)==0]
                for strict in (True,False):check(V,E,X,strict,stat[strict])
    for strict,s in stat.items(): print('strict' if strict else 'nonstrict',dict(s),'all exact')
run()
def faster_check(V,E,X,strict,stat):
    trees={}
    for v in V:
        R,T=out_tree(V,E,v,strict)
        if R!=V:return
        trees[v]=T
    groups={x:[] for x in X}
    for v in V-X:
        a,b,t=min((e for e in trees[v] if e[0]==v),key=lambda e:e[2])
        assert a==v and b in X
        groups[b].append((v,t))
    keep=set()
    for x,group in groups.items():
        if not group: keep.update(map(key,trees[x]));continue
        s,ts=max(group,key=lambda z:z[1])
        keep.update(map(key,trees[s]))
        for v,t in group:
            if v==s:continue
            if strict: assert t<ts
            keep.add(key((v,x,t)))
    for v in V:assert out_tree(V,list(keep),v,strict)[0]==V
    stat['TC_certificates']+=1
    stat['certificate_edges']+=len(keep)
def faster_run():
    stats={True:Counter(),False:Counter()}
    for n in (3,4,5,6,7):
        V=set(range(n))
        for d in range(1,min(n,4)):
            X=set(range(d)); pairs=[(a,b) for a,b in combinations(V,2) if a in X or b in X]
            for _ in range(200):
                E=[(a,b,t) for a,b in pairs for t in range(6) if rng.randrange(4)==0]
                faster_check(V,E,X,False,stats[False])
                P=[]
                for t in range(12):
                    used=set(); p=pairs.copy();rng.shuffle(p)
                    for a,b in p:
                        if a not in used and b not in used and rng.randrange(2):
                            P.append((a,b,t));used.update((a,b))
                faster_check(V,P,X,True,stats[True])
    for strict,s in stats.items():print('faster proper strict' if strict else 'faster nonstrict',dict(s),'all exact')
faster_run()

#!/usr/bin/env python3
from itertools import product, combinations
from collections import deque
from random import Random
from functools import lru_cache

def canonical(labels):
    d={}; return tuple(d.setdefault(x,len(d)) for x in labels)

def rowextensions(prefix,m,k):
    """Restricted-growth extensions by m lists; distinct slots in each list."""
    p=list(prefix);start=len(p)
    def rec():
        if len(p)==start+m*k:
            yield tuple(p);return
        j=(len(p)-start)%k
        bad=set(p[-j:]) if j else set()
        for c in range(max(p,default=-1)+2):
            if c not in bad:
                p.append(c);yield from rec();p.pop()
    yield from rec()

def legal(pattern,m,k,E):
    out=set()
    for f in product(range(k),repeat=m):
        if all(pattern[u*k+f[u]]!=pattern[v*k+f[v]] for u,v in E):out.add(f)
    return frozenset(out)

def compatible(P,Q,f,g,m,k):
    return all(P[v*k+f[v]]!=Q[v*k+g[v]] for v in range(m))

def path_step(state,m,k,E):
    P,S=state;w=m*k
    for T in rowextensions(P,m,k):
        Q=T[w:]
        S1=frozenset(g for g in legal(Q,m,k,E) if any(compatible(P,Q,f,g,m,k) for f in S))
        yield (canonical(Q),S1),T

def first_bad_path(m,k,E):
    todo=deque();prev={};depth={}
    for P in rowextensions((),m,k):
        s=(P,legal(P,m,k,E));todo.append(s);prev[s]=None;depth[s]=1
    while todo:
        s=todo.popleft()
        if not s[1]:
            # reconstruct actual palette-labelled witness from transition pattern sequence
            moves=[];end=s
            while prev[s] is not None:
                old,T=prev[s];moves.append(T);s=old
            witness=[s[0]];last=s[0]
            for T in reversed(moves):
                w=m*k;oldcanon=canonical(last);d=dict(zip(oldcanon,last));nxt=max(d.values(),default=-1)+1
                for a in T[w:]:
                    if a not in d:d[a]=nxt;nxt+=1
                last=tuple(d[a] for a in T[w:]);witness.append(last)
            return depth[end],len(prev),witness
        for t,T in path_step(s,m,k,E):
            if t not in prev:prev[t]=(s,T);depth[t]=depth[s]+1;todo.append(t)
    return None,len(prev),None

def cycle_initial(m,k,E):
    for P in rowextensions((),m,k):
        F=legal(P,m,k,E);yield (P+P,frozenset((f,f) for f in F))

def cycle_step(state,m,k,E):
    P,R=state;w=m*k
    for T in rowextensions(P,m,k):
        A,C,N=T[:w],T[w:2*w],T[2*w:]
        F=legal(N,m,k,E)
        R1=frozenset((a,g) for a,f in R for g in F if compatible(C,N,f,g,m,k))
        yield canonical(A+N),R1

def cycle_reject(s,m,k):
    P,R=s;w=m*k;return not any(compatible(P[:w],P[w:],f,g,m,k) for f,g in R)

def cycle_bad_lengths(m,k,E,maxn):
    S=set(cycle_initial(m,k,E));bad=[]
    for n in range(1,maxn+1):
        if n>=3 and any(cycle_reject(s,m,k) for s in S):bad.append(n)
        S={s1 for s in S for s1 in cycle_step(s,m,k,E)}
    return bad

def direct(rows,m,k,E,cycle=False):
    F=[list(legal(P,m,k,E)) for P in rows]
    def rec(n,first,prev):
        if n==len(rows):return not cycle or compatible(rows[0],rows[-1],first,prev,m,k)
        return any((n==0 or compatible(rows[n-1],rows[n],prev,g,m,k)) and rec(n+1,g if n==0 else first,g) for g in F[n])
    return rec(0,None,None)

def compressed(rows,m,k,anchor=False):
    """Compress palette by retaining previous layer (and optional first)."""
    p=(3 if anchor else 2)*m*k;out=[];prev={};a={}
    for P in rows:
        d={x:(a[x] if x in a else prev[x]) for x in set(P) if x in a or x in prev}
        free=iter(sorted(set(range(p))-set(prev.values())-set(a.values())))
        for x in P:
            if x not in d:d[x]=next(free)
        out.append(tuple(d[x] for x in P));prev=d
        if anchor and not a:a=d.copy()
    return out

def tree_states(m,k,E,Delta):
    """Exact bounded-child closure with independently canonical local states."""
    patterns=list(rowextensions((),m,k));w=m*k
    rootleg={P:legal(P,m,k,E) for P in patterns}
    glues={P:[(canonical(T[w:]),T[w:]) for T in rowextensions(P,m,k)] for P in patterns}
    states={(P,S) for P,S in rootleg.items()}
    def combine(states,D):
        out=set()
        by={P:[] for P in patterns}
        for P,S in states:by[P].append(S)
        for P in patterns:
            masks=set()
            for Q,Qraw in glues[P]:
                for S in by[Q]:
                    masks.add(frozenset(f for f in rootleg[P] if any(compatible(P,Qraw,f,g,m,k) for g in S)))
            reach={rootleg[P]}
            for _ in range(D):reach|={X&Y for X in reach for Y in masks}
            out|={(P,S) for S in reach}
        return out
    rounds=1
    while True:
        newer=states|combine(states,Delta-1)
        if newer==states:break
        states=newer;rounds+=1
    final=combine(states,Delta)
    return any(not S for P,S in final),len(states),rounds

def verify():
    # Fully exhaustive automaton examples, not only finite sampled conditions.
    d,n,w=first_bad_path(1,2,());assert d is None
    print('PASS isolated vertex k=2 all paths, states',n)
    d,n,w=first_bad_path(2,2,((0,1),));assert d==3 and not direct(w,2,2,((0,1),))
    print('PASS edge k=2 shortest bad path n=3, states encountered',n,'witness',w)
    assert cycle_bad_lengths(1,2,(),8)==[3,5,7]
    assert cycle_bad_lengths(1,3,(),8)==[]
    print('PASS one-vertex anchor cycles k=2 exactly odd through n=8; k=3 none')
    bad,n,r=tree_states(1,2,(),3);assert not bad
    print('PASS one-vertex k=2 all degree-3 trees, states',n,'round',r)
    bad,n,r=tree_states(2,2,((0,1),),2);assert bad
    print('PASS edge k=2 some degree-2 tree fails, states',n,'round',r)
    rng=Random(20261231)
    for t in range(500):
        m=rng.randint(1,3);k=rng.randint(1,3);n=rng.randint(3,5)
        E=tuple(e for e in combinations(range(m),2) if rng.randrange(2));rows=[tuple(x for v in range(m) for x in rng.sample(range(5),k)) for _ in range(n)]
        for cy in [False,True]:
            co=compressed(rows,m,k,cy);assert direct(rows,m,k,E,cy)==direct(co,m,k,E,cy)
            # Independent set-relation transfer on actual colors; compare brute force.
            if cy:
                R={(f,f) for f in legal(rows[0],m,k,E)}
                for P,Q in zip(rows,rows[1:]):R={(a,g) for a,f in R for g in legal(Q,m,k,E) if compatible(P,Q,f,g,m,k)}
                val=any(compatible(rows[0],rows[-1],a,g,m,k) for a,g in R)
            else:
                S=legal(rows[0],m,k,E)
                for P,Q in zip(rows,rows[1:]):S={g for g in legal(Q,m,k,E) if any(compatible(P,Q,f,g,m,k) for f in S)}
                val=bool(S)
            assert val==direct(rows,m,k,E,cy)
    print('PASS 1000 exact transfer and palette-compression comparisons vs direct exhaustive coloring')
if __name__=='__main__':verify()

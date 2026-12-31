#!/usr/bin/env python3
"""Replay exact factored validated bridge construction for tiny full grids.

Uses the explicit Cartesian products of every local ARC list, including all
malformed validation tuples, not a direct logical simulation of validators.
Isolated vertices are omitted only from greedy adjacency scan, as they cannot
affect any other vertex. Compare to independent direct original greedy graph.
"""
from itertools import product
import random
from collections import defaultdict
from functools import lru_cache

DS=('V','H','R','L')
MODES={'V':('inc','eq'),'H':('eq','inc'),'R':('inc','inc'),'L':('inc','dec')}
Q=tuple(product(range(2),range(3))) # (row passed, prefix/suffix/fail)
Q0=Q.index((1,0))
modes={'eq':(0,0,0),'inc':(1,0,0),'dec':(3,4,0)}
def isaccept(mode,state):
    return state==(0 if mode=='eq' else 1)
def category(x,p,b):
    tests=(x==p,x==p+1,x==0 and p==b-1,x==p-1,x==b-1 and p==0)
    return sum((1<<i) for i,c in enumerate(tests) if c)
def step(mode,state,mask):
    if state==2:return 2
    e=bool(mask&1)
    if mode=='eq':return 0 if state==0 and e else 2
    inc,wrap=(1,2) if mode=='inc' else (3,4)
    if state==0:return 0 if e else (1 if mask&(1<<inc) else 2)
    return 1 if mask&(1<<wrap) else 2
def delta(D,j,d,q,mask):
    row,state=Q[q]; mode=MODES[D][j>=d]
    state=step(mode,state,mask)
    if j==d-1:row=int(isaccept(mode,state));state=0
    return Q.index((row,state))
def valid(D,q):
    row,state=Q[q]
    return bool(row and isaccept(MODES[D][1],state))
def pred(D,t,T):
    i,j=divmod(t,T)
    di,dj={'V':(-1,0),'H':(0,-1),'R':(-1,-1),'L':(-1,1)}[D]
    u,v=i+di,j+dj
    return u*T+v if 0<=u<T and 0<=v<T else None
def digits(x,b,d):
    a=[]
    for _ in range(d):a.append(x%b);x//=b
    return tuple(reversed(a))
def rank(t,b,d):
    T=b**d;return digits(t//T,b,d)+digits(t%T,b,d)
def run(b,d,ns,seed,lazy=False):
    rng=random.Random(seed);m=2*d;T=b**d;sz=T*T
    S=range(ns)
    J={D:{(z,y) for z in S for y in S if rng.randrange(2)} for D in DS}
    P=(m+2)*len(Q)
    def ctl(s,q):return (s+1)*len(Q)+q
    def getctl(c):return c//len(Q)-1,c%len(Q)
    # Local sentinel b, actual x, ctrl label c, local tuple lex agrees.
    pairs=[(x,a) for x in range(b) for a in range(b+1) if a!=x]
    local=[(x,a,c) for x,a in pairs for c in range(P+1)]
    B1={(D,z):i for i,(D,z) in enumerate(product(DS,S))}
    B2={(D,z):len(B1)+i for i,(D,z) in enumerate(product(DS,S))}
    C={z:len(B1)+len(B2)+z for z in S}
    V={D:len(B1)+len(B2)+len(C)+i for i,D in enumerate(DS)}
    adj=defaultdict(set);terms=0;arc_count=0;term_index=[];lazy_candidates=0
    def term(dig,roles):
        nonlocal terms,arc_count
        terms+=1
        if lazy:
            indices=[]
            for arcs in dig+[roles]:
                out=defaultdict(set);inc=defaultdict(set)
                for x,y in arcs:out[x].add(y);inc[y].add(x)
                indices.append((out,inc))
            term_index.append(indices)
            return
        for edges in product(*dig,roles):
            s=tuple(e[0] for e in edges);t=tuple(e[1] for e in edges)
            if s==t:raise AssertionError('loop')
            adj[s].add(t);adj[t].add(s);arc_count+=1
    for D in DS:
        for mask in range(32):
            loc=[]
            for i in range(m):
                a=[]
                for x,p in pairs:
                    pp=x if p==b else p
                    for stage in range(1,m+1):
                        j=m-stage
                        if i==j and category(x,pp,b)!=mask:continue
                        for q in range(len(Q)):
                            a.append(((x,p,ctl(stage,q)),(x,p,ctl(stage-1,delta(D,j,d,q,mask)))))
                loc.append(a)
            term(loc,[(V[D],V[D])])
        a=[((x,p,ctl(0,q)),(x,p,ctl(-1,0))) for x,p in pairs for q in range(len(Q)) if valid(D,q)]
        term([a]*m,[(V[D],V[D])])
    # Candidate, predecessor B1, double inversion B2, current B2
    a=[((x,b,P),(x,b,P)) for x in range(b)]
    term([a]*m,[(C[y],C[z]) for y in S for z in S if y!=z])
    a=[((x,p,P),(x if p==b else p,b,P)) for x,p in pairs]
    term([a]*m,[(B1[D,z],C[z]) for D in DS for z in S])
    a=[((x,p,P),(x,p,P)) for x,p in pairs]
    term([a]*m,[(B2[D,z],B1[D,z]) for D in DS for z in S])
    a=[((x,p,P),(x,b,P)) for x,p in pairs]
    term([a]*m,[(B2[D,z],C[y]) for D in DS for z,y in J[D]])
    for D in DS:
        a=[((x,p,P),(x,p,ctl(m,Q0))) for x,p in pairs]
        term([a]*m,[(B1[D,z],V[D]) for z in S]+[(B2[D,z],V[D]) for z in S])
    selected=set()
    if not lazy:
        for u in sorted(adj):
            if not (adj[u]&selected):selected.add(u)
        def bit(u):return u not in adj or u in selected
    else:
        # Exact earlier-neighbor enumeration from full factor relation lists,
        # including all malformed tuples whenever present. Lex pruning only:
        # if a prefix is already later, no completion can be an earlier tuple.
        def earlier(u):
            nonlocal lazy_candidates
            for inds in term_index:
                for direction in (0,1): # outgoing/incoming factor arcs
                    opts=[ind[direction].get(x,()) for ind,x in zip(inds,u)]
                    if any(not o for o in opts):continue
                    def recurse(i,pref,less):
                        if i==len(u):
                            if less:yield tuple(pref)
                            return
                        for x in opts[i]:
                            if less or x<=u[i]:
                                yield from recurse(i+1,pref+[x],less or x<u[i])
                    for v in recurse(0,[],False):
                        lazy_candidates+=1
                        yield v
        @lru_cache(None)
        def bit(u):
            return not any(bit(v) for v in earlier(u))
    def candidate(t,z):
        return tuple((x,b,P) for x in rank(t,b,d))+(C[z],)
    def query(t,p,D,z,typ):
        r=tuple((x,b if x==y else y,P) for x,y in zip(rank(t,b,d),rank(p,b,d)))
        return r+((B1 if typ==1 else B2)[D,z],)
    def validator(t,p,D):
        return tuple((x,b if x==y else y,ctl(m,Q0)) for x,y in zip(rank(t,b,d),rank(p,b,d)))+(V[D],)
    expected=set()
    for t in range(sz):
        for y in S:
            if any((t,z) in expected for z in S if z<y):continue
            if any((pred(D,t,T),z) in expected and (z,y) in J[D] for D in DS for z in S):continue
            expected.add((t,y))
    checks=0
    for t in range(sz):
        for y in S:
            assert bit(candidate(t,y))==((t,y) in expected)
            checks+=1
        for p in range(sz):
            for D in DS:
                good=p==pred(D,t,T)
                assert bit(validator(t,p,D))== (not good)
                checks+=1
                for z in S:
                    assert bit(query(t,p,D,z,1))==(good and (p,z) not in expected)
                    assert bit(query(t,p,D,z,2))==(good and (p,z) in expected)
                    checks+=2
    assert terms==140
    if lazy:
        print('PASS LAZY',b,d,ns,seed,'localV',len(local),'evaluated',bit.cache_info().currsize,'earlier_arcs_tested',lazy_candidates,'checks',checks)
        return bit.cache_info().currsize,lazy_candidates,checks
    print('PASS',b,d,ns,seed,'localV',len(local),'nonisolated',len(adj),'expanded_arcs',arc_count,'checks',checks)
    return len(adj),arc_count,checks
if __name__=='__main__':
    totals=[0,0,0]
    import sys
    for b,ns,seeds in ([] if '--lazy-only' in sys.argv else [(2,1,4),(2,2,8),(3,1,4),(3,2,8),(3,3,4)]):
        for seed in range(seeds):
            r=run(b,1,ns,seed)
            totals=[a+b for a,b in zip(totals,r)]
    print('PASS TOTAL',totals)
    lazy_totals=[0,0,0]
    for ns in [1,2,3]:
        for seed in range(3):
            r=run(2,2,ns,seed,lazy=True)
            lazy_totals=[a+b for a,b in zip(lazy_totals,r)]
    print('PASS LAZY TOTAL',lazy_totals)

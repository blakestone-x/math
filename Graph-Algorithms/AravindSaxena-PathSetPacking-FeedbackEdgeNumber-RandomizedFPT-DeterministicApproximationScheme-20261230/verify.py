"""Small independent exhaustive diagnostic for core-option reduction.
This uses exponential enumeration in its small test oracle, not the theorem's
polynomial tree or matching algorithms. All arithmetic is integer.
"""
import itertools as it
from functools import lru_cache
import random
from collections import defaultdict, Counter

def edge(a,b): return tuple(sorted((a,b)))
def paths(G):
    adj=defaultdict(list)
    for a,b in G: adj[a].append(b);adj[b].append(a)
    out={}
    def dfs(xs):
        if len(xs)>1:
            m=frozenset(edge(a,b) for a,b in zip(xs,xs[1:]))
            out[m]=(tuple(xs),m)
        for b in adj[xs[-1]]:
            if b not in xs: dfs(xs+[b])
    for a in adj: dfs([a])
    return list(out.values())

def brute(P):
    ed={e:i for i,e in enumerate(sorted(set().union(*(p[1] for p in P))))}
    masks=[sum(1<<ed[e] for e in p[1]) for p in P]
    @lru_cache(None)
    def f(i,used):
        if i==len(masks):return 0
        m=masks[i]
        return max(f(i+1,used),1+f(i+1,used|m) if used&m==0 else -1)
    return f(0,0)

def comps(V,E):
    adj={v:set() for v in V}
    for u,v in E:
        if u in adj and v in adj:adj[u].add(v);adj[v].add(u)
    ret=[]
    while adj:
        s={next(iter(adj))};q=list(s)
        while q:
            for w in adj[q.pop()]-s:s.add(w);q.append(w)
        ret.append(frozenset(s))
        for v in s:del adj[v]
    return ret

def reduction(G,P,stats):
    V=set().union(*map(set,G));A=set(V)
    while True:
        d=Counter(v for e in G if set(e)<=A for v in e)
        rem={v for v in A if d[v]<2}
        if not rem:break
        A-=rem
    X={v for v in A if d[v]>=3}
    assert X
    D=[];T=[];TX=[];port=[]
    for c in comps(V-X,G):
        ext=[(e, next(v for v in e if v in X)) for e in G if len(set(e)&c)==1 and set(e)&X]
        inner=frozenset(e for e in G if set(e)<=c)
        if c&A:
            assert len(ext)==2
            D.append((c,inner,frozenset(e for e,_ in ext)))
        else:
            assert len(ext)==1
            T.append((c,inner));port.append(ext[0][0]);TX.append(ext[0][1])
    B=frozenset(e for e in G if set(e)<=X)|frozenset().union(*(x[2] for x in D))
    allbase=[(c,es) for c,es,_ in D]+T
    @lru_cache(None)
    def opt(es):
        return brute([p for p in P if p[1]<=es])
    base=sum(opt(es) for _,es in allbase)
    def cat(v):
        if v in X: return ('X',v)
        for i,(c,_,_) in enumerate(D):
            if v in c:return ('D',i)
        for i,(c,_) in enumerate(T):
            if v in c:return ('T',TX[i])
        assert False
    def slots(p):return tuple(sorted(i for v in (p[0][0],p[0][-1]) for i,(c,_) in enumerate(T) if v in c))
    grouped=defaultdict(list);ordinary=[]
    for p in P:
        es=p[1]
        if any(opt(T[i][1]-es)!=opt(T[i][1]) for i,e in enumerate(port) if e in es):continue
        if es&B:
            key=(es&B, tuple(sorted((cat(p[0][0]),cat(p[0][-1])))))
            grouped[key].append(p)
        elif any(e in es for e in port):
            ordinary.append((slots(p),1))
    groups=list(grouped)
    best=0
    def solve(keys):
        nonlocal best
        s=len(keys);stats['guesses']+=1
        ids=[tuple(i for i,key in enumerate(keys) if key[0]&ps) for _,_,ps in D]
        adj=[set() for _ in keys]
        for x in ids:
            assert len(x)<=2
            if len(x)==2:a,b=x;adj[a].add(b);adj[b].add(a)
        js=comps(set(range(s)),[(i,j) for i in range(s) for j in adj[i] if i<j])
        choices=[]
        for c in js:
            cc=sorted(c)
            nd=sum(1 for i in c for k in keys[i][1] if k[0]=='T')
            assert nd<=2
            if any(len(x)==2 and set(x)<=c for x in ids):stats['binary_terms']+=1
            if sum(len(x)==2 and set(x)<=c for x in ids)>=len(c) and len(c)>1:stats['cycles']+=1
            opts={}
            # Independent exhaustive local tuple oracle groups by resource IDs.
            for tup in it.product(*(grouped[keys[i]] for i in cc)):
                branch=tuple(sorted(j for p in tup for j in slots(p)))
                if len(set(branch))!=len(branch):continue
                assert len(branch)==nd
                assoc=dict(zip(cc,tup))
                w=len(cc);ok=True
                for z,((_,es,ps),ii) in enumerate(zip(D,ids)):
                    if not ii or not set(ii)<=c:continue
                    se=[assoc[i][1]&es for i in ii]
                    if len(se)==2 and se[0]&se[1]:ok=False;break
                    if len(ii)==1 and len(assoc[ii[0]][1]&ps)==2:stats['both_port']+=1
                    w+=opt(es-frozenset().union(*se))-opt(es)
                if ok:opts[branch]=max(opts.get(branch,-10**9),w)
            if not opts:return
            choices.append(list(opts.items()))
        @lru_cache(None)
        def ordmatch(i,used):
            if i==len(ordinary):return 0
            (t,w)=ordinary[i];m=sum(1<<b for b in t)
            return max(ordmatch(i+1,used), w+ordmatch(i+1,used|m) if not used&m else -10**9)
        @lru_cache(None)
        def f(i,used):
            if i==len(choices):return ordmatch(0,used)
            v=-10**9
            for t,w in choices[i]:
                m=sum(1<<b for b in t)
                if not m&used:v=max(v,w+f(i+1,used|m))
            return v
        best=max(best,f(0,0))
    def rec(i,seen,keys):
        solve(keys)
        for j in range(i,len(groups)):
            key=groups[j]
            if not key[0]&seen:rec(j+1,seen|key[0],keys+[key])
    rec(0,frozenset(),[])
    return base+best

r=random.Random(8122026)
stats=Counter()
# Theta, figure eight, and two adjacent branching vertices; hanging trees.
cores=[
[(0,2),(2,1),(0,3),(3,1),(0,4),(4,1)],
[(0,1),(1,2),(2,0),(0,3),(3,4),(4,0)],
list(it.combinations(range(4),2)),
]
for ii,ce in enumerate(cores):
    cmax=max(v for e in ce for v in e)+1
    deg=Counter(v for e in ce for v in e)
    roots=[v for v,d in deg.items() if d>=3]
    G={edge(*e) for e in ce}
    # Direct branches and a tree from chain interior.
    a=cmax
    for x in roots:
        G.add(edge(x,a));G.add(edge(a,a+1));G.add(edge(x,a+2));a+=3
    PAll=paths(G)
    for trial in range(35):
        P=r.sample(PAll,min(len(PAll),r.randrange(8,19)))
        v=brute(P);w=reduction(G,P,stats)
        assert v==w,(ii,trial,v,w,P)
        stats['instances']+=1
print('Random small path collections, exact whole-instance vs core-option matching:',stats['instances'])
print('Enumerated guesses:',stats['guesses'])
print('Binary-interaction component occurrences:',stats['binary_terms'])
print('Cyclic interaction occurrences:',stats['cycles'])
print('Unary both-port candidate evaluations:',stats['both_port'])
print('PASS')

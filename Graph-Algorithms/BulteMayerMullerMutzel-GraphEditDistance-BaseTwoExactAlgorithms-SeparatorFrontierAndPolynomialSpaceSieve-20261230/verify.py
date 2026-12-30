"""Finite comparison: original edit objective, sparse frontier DP, separator counting sieve."""
from itertools import combinations, permutations, product
from collections import Counter
from random import Random

def edge(u,v):return tuple(sorted((u,v)))
def sep(R,E):
    if len(R)<=1:return (tuple(R),(),())
    R=tuple(sorted(R))
    for t in range(len(R)+1):
        for S in combinations(R,t):
            rem=set(R)-set(S)
            comps=[]
            while rem:
                stack=[rem.pop()]; C=set(stack)
                while stack:
                    u=stack.pop()
                    N={v for v in rem if edge(u,v) in E}
                    rem-=N;C|=N;stack+=list(N)
                comps.append(C)
            for mask in range(1<<len(comps)):
                P=set().union(*(c for i,c in enumerate(comps) if mask>>i&1))
                Q=set().union(*(c for i,c in enumerate(comps) if not mask>>i&1))
                if 3*max(len(P),len(Q))<=2*len(R):return S,tuple(P),tuple(Q)
    assert False

def ordering(R,E):
    if not R:return []
    S,P,Q=sep(R,E)
    return list(S)+ordering(P,E)+ordering(Q,E)

def frontier(n,E,un,pair,allow):
    order=ordering(range(n),E);D={(frozenset(),()):0};old=[]
    done=set()
    for v in order:
        done.add(v)
        new=sorted(u for u in done if any(edge(u,w) in E for w in set(range(n))-done))
        T={}
        for (U,assign),value in D.items():
            d=dict(zip(old,assign))
            for w in allow[v]-U:
                cost=value+un[v][w]+sum(pair[edge(v,u)][w][d[u]] for u in old if edge(v,u) in E)
                a=dict(d);a[v]=w
                key=(U|{w},tuple(a[u] for u in new))
                T[key]=min(T.get(key,10**20),cost)
        D=T;old=new
    return D.get((frozenset(range(n)),()),None)

def mul(A,B):
    P=Counter()
    for a,x in A.items():
        for b,y in B.items():P[a+b]+=x*y
    return P

def part(R,E,un,pair,allow,A):
    if not R:return Counter({0:1})
    S,P,Q=sep(R,E)
    out=Counter()
    for values in product(*(sorted(A&allow[v]) for v in S)):
        d=dict(zip(S,values))
        c=sum(un[v][d[v]] for v in S)+sum(pair[edge(u,v)][d[u]][d[v]] for u,v in combinations(S,2) if edge(u,v) in E)
        polys=[]
        for R1 in (P,Q):
            u1={v:[un[v][w]+sum(pair[edge(v,u)][w][d[u]] for u in S if edge(v,u) in E) for w in range(len(un[0]))] for v in R1}
            # Keep original index domain for n and recursion.
            u1={**un,**u1}
            polys.append(part(R1,E,u1,pair,allow,A))
        for t,q in mul(*polys).items():out[t+c]+=q
    return out
rng=Random(20261230)
cases=0; infeasible=0; maps=0
for n,count in [(2,40),(3,40),(4,40),(5,35),(6,12)]:
    for _ in range(count):
        V=set(range(n)); allp=list(combinations(range(n),2))
        E={p for p in allp if rng.randrange(3)==0}; F={p for p in allp if rng.randrange(2)==0}
        I={p:rng.randrange(6) if p in F else 0 for p in allp}
        un={v:[rng.randrange(7) for w in V] for v in V}
        b={}
        for e in E:
            delete=rng.randrange(6)
            b[e]={f:rng.randrange(delete+I[f]+1) if f in F else delete for f in allp}
        pair={e:[[0 if u==v else b[e][edge(u,v)]-I[edge(u,v)] for v in V] for u in V] for e in E}
        allow={v:{w for w in V if rng.randrange(5)!=0} for v in V}
        base=sum(I.values()); direct=Counter();sparse=Counter()
        for p in permutations(V):
            if not all(p[v] in allow[v] for v in V):continue
            x=sum(un[v][p[v]] for v in V)+sum(b[e][edge(p[e[0]],p[e[1]])] if e in E else I[edge(p[e[0]],p[e[1]])] for e in allp)
            y=sum(un[v][p[v]] for v in V)+sum(pair[e][p[e[0]]][p[e[1]]] for e in E)
            assert x==base+y
            direct[x]+=1;sparse[y]+=1;maps+=1
        dp=frontier(n,E,un,pair,allow)
        assert dp==(min(sparse) if sparse else None)
        shift=sum(min(t) for t in un.values())+sum(min(min(t) for t in tab) for tab in pair.values())
        su={v:[x-min(un[v]) for x in un[v]] for v in V}
        sp={e:[[x-min(min(t) for t in tab) for x in row] for row in tab] for e,tab in pair.items()}
        result=Counter()
        for mask in range(1<<n):
            A={v for v in V if mask>>v&1}
            sign=(-1)**(n-len(A))
            for t,c in part(V,E,su,sp,allow,A).items():result[t+shift+base]+=sign*c
        assert {t:c for t,c in result.items() if c}==dict(direct),(n,E,direct,result)
        cases+=1;infeasible+=not direct
print(f'Original GED / frontier / separator-IE full distribution: {cases} instances, {maps} allowed bijections')
print(f'Restricted infeasible cases: {infeasible}')
print('PASS')

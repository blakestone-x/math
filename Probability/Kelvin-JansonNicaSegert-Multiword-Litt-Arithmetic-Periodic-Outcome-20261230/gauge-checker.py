from itertools import product
from math import gcd
from collections import Counter

def graph(q,k):
    V=list(product(range(q), repeat=k-1)); idx={v:i for i,v in enumerate(V)}
    E=[(idx[w[:-1]],idx[w[1:]]) for w in product(range(q),repeat=k)]
    return V,E
def gauge(q,k,g):
    V,E=graph(q,k); idx={v:i for i,v in enumerate(V)}
    emap={(u,v):e for e,(u,v) in enumerate(E)}
    b=g[0]; H=[None]*len(V); H[0]=0
    def f(i):
        if H[i] is None:
            p=idx[(0,)+V[i][:-1]]
            H[i]=f(p)+g[emap[p,i]]-b
        return H[i]
    for i in range(len(V)): f(i)
    r=[x-b+H[u]-H[v] for x,(u,v) in zip(g,E)]
    return b,H,r,gcd(*r)
def simple_cycles(q,k):
    V,E=graph(q,k); adj=[[] for _ in V]
    for e,(u,v) in enumerate(E): adj[u].append((v,e))
    cycles=[]
    for start in range(len(V)):
        def dfs(u,seen,path):
            for v,e in adj[u]:
                if v==start: cycles.append(path+[e])
                elif v>start and v not in seen: dfs(v,seen|{v},path+[e])
        dfs(start,{start},[])
    return cycles
fixtures=counts=0
for q,k,alphabet in [(2,2,range(-2,3)),(2,3,(-1,0,1)),(3,2,(0,1))]:
    V,E=graph(q,k); cycles=simple_cycles(q,k)
    freqs=Counter()
    for g in product(alphabet,repeat=len(E)):
        b,H,r,d=gauge(q,k,g)
        assert d==gcd(*(sum(g[e]-b for e in cyc) for cyc in cycles))
        assert all(x==b-H[u]+H[v]+z for x,z,(u,v) in zip(g,r,E))
        assert sum(x!=0 for x in r)<=len(E)-len(V)
        freqs[d]+=1; fixtures+=1; counts+=len(cycles)
    print(q,k,len(V),len(E),len(cycles),dict(sorted(freqs.items())))
modtests=0
for M in (2,3,4,5,6):
    q=k=2; V,E=graph(q,k)
    for g in product(range(M),repeat=len(E)):
        b,H,r,d=gauge(q,k,g)
        modtests+=1
    vals=[gauge(q,k,g)[2] for g in product(range(M),repeat=len(E))]
    for t in range(1,M+1):
        if M%t==0:
            assert sum(all(z%t==0 for z in r) for r in vals)==M**len(E)//t**(len(E)-len(V))
print(dict(score_arrays=fixtures,cycle_sums=counts,modular_arrays=modtests))

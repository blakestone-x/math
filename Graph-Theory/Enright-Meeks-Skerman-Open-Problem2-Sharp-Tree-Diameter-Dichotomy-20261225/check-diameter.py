from itertools import permutations
from collections import deque
def canon(E,n):
    g=[[] for _ in range(n)]
    for u,v in E:g[u].append(v);g[v].append(u)
    def walk(u,p):return '('+''.join(sorted(walk(v,u) for v in g[u] if v!=p))+')'
    return min(walk(i,-1) for i in range(n))
def generate(nmax):
    T={():()}
    yield 1,list(T.values())
    for n in range(2,nmax+1):
        S={}
        for E in T.values():
            for u in range(n-1):
                F=E+((u,n-1),)
                S[canon(F,n)]=F
        T=S;yield n,list(T.values())
def dist(g,s):
    d=[None]*len(g);d[s]=0;Q=deque([s])
    while Q:
        u=Q.popleft()
        for v in g[u]:
            if d[v] is None:d[v]=d[u]+1;Q.append(v)
    return d
def formula(E,n):
    g=[[] for _ in range(n)]
    for u,v in E:g[u].append(v);g[v].append(u)
    ecc=[max(dist(g,i)) for i in range(n)]
    diameter=max(ecc)
    if diameter>5:return None
    C=[i for i in range(n) if ecc[i]==min(ecc)]
    if len(C)==1:
        u=C[0];L=sorted((len(g[w])-1 for w in g[u]),reverse=True)
        return max([1]+[j+1+l for j,l in enumerate(L,1)])
    u,v=C
    U=sorted((len(g[w])-1 for w in g[u] if w!=v),reverse=True)
    V=sorted((len(g[w])-1 for w in g[v] if w!=u),reverse=True)
    def cap(A,l,o):
        return max([2+len(A)+o]+[j+1+L+(o+1 if j>l else 0) for j,L in enumerate(A,1)])
    return min(max(cap(U,l,r),cap(V,r,l)) for l in range(len(U)+1) for r in range(len(V)+1))
def brute(E,n):
    best=n
    for order in permutations(E):
        x=[1<<i for i in range(n)]
        for u,v in order:x[u]=x[v]=x[u]|x[v]
        best=min(best,max(z.bit_count() for z in x))
    return best
nt=0;tot=0
for n,T in generate(8):
    for E in T:
        f=formula(E,n)
        if f is None:continue
        assert f==brute(E,n),(E,f,brute(E,n))
        nt+=1
    tot+=len(T)
print(f"PASS {nt} nonisomorphic trees of diameter<=5, total {tot} tree types through 8 vertices")

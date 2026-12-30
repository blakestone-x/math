"""Exact finite diagnostic; theorem proof is independent."""
from itertools import combinations
from random import Random

def solve_game(adj, seq, empty=True):
    n=len(adj); states={(-1,)*n}
    for c in seq:
        nxt=set()
        for st in states:
            for x in range(n):
                if st[x]!=-1: continue
                same=[u for u in adj[x] if st[u]==c]
                z=list(st)
                for u in same:z[u]=-1
                z[x]=-1 if same else c
                nxt.add(tuple(z))
        states=nxt
        if not states:return False
    return (-1,)*n in states if empty else bool(states)

def parity_tree(adj):
    n=len(adj); es=[(u,v) for u in range(n) for v in adj[u] if u<v]
    for tr in combinations(es,n-1):
        p=list(range(n)); deg=[0]*n
        def find(x):
            while p[x]!=x:x=p[x]
            return x
        for u,v in tr:
            a,b=find(u),find(v)
            if a==b:break
            p[a]=b;deg[u]+=1;deg[v]+=1
        else:
            if sum(d%2==0 for d in deg)==1:return True
    return False

def adj_of(n, es):
    adj=[set() for _ in range(n)]
    for u,v in es:adj[u].add(v);adj[v].add(u)
    return adj

def triangle_free(adj):
    return all(not(adj[u]&adj[v]) for u in range(len(adj)) for v in adj[u])

def run():
    rng=Random(271828); tests=[]
    for n in (1,3,5):
        es=list(combinations(range(n),2))
        for bits in range(1<<len(es)):
            a=adj_of(n,[e for i,e in enumerate(es) if bits>>i&1])
            if triangle_free(a): tests.append(a)
    for i in range(120):
        # triangle-free bipartite and randomly disconnected examples
        es=[(u,v) for u in range(3) for v in range(3,7) if rng.randrange(2)]
        tests.append(adj_of(7,es))
    yes=0; fitting=0
    for a in tests:
        n=len(a); m=(n-1)//2
        seq=[c for c in range(m) for _ in range(2)]+list(range(m))
        g=solve_game(a,seq)
        assert g==parity_tree(a), (a,g)
        if g:yes+=1
        f=solve_game(a,seq+list(range(m,m+n)),False)
        assert f==g, (a,f,g)
        fitting+=f
    print('triangle-free boards:',len(tests),'exact paired-prefix yes:',yes)
    print('independent exhaustive tree/game equality:',len(tests))
    print('exact Fitting-transfer equality:',len(tests),'yes:',fitting)
if __name__=='__main__':run()

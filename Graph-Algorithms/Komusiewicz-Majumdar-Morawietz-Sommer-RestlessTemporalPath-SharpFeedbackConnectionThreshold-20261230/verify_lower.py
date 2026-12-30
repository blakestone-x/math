from itertools import product
from collections import deque
from random import Random
import sys
sys.setrecursionlimit(10000)
rng=Random(46486)
def sat(n,clauses):
    return any(all(any(bits[i]==sign for i,sign in C) for C in clauses) for bits in product((0,1),repeat=n))

def build(n,clauses):
    m=len(clauses)
    cells=[(i,j) for i in range(n) for j in range(m)]
    V=lambda c:(sum(c),c[0])
    phase=lambda c:sum(c)%3
    dom={}
    for c in cells:
        i,j=c
        dom[c]=[(a,p,p or any(ii==i and sig==a for ii,sig in clauses[j])) for a,p in product((0,1),repeat=2) if (i!=0 or p==0) and (i!=n-1 or p or any(ii==i and sig==a for ii,sig in clauses[j]))]
    if any(not D for D in dom.values()):
        G=[{1:1},{0:1,2:4},{1:4}]
        return G,0,2,[]
    G=[]
    def vert():
        G.append({});return len(G)-1
    def edge(u,v,t):
        assert u!=v and v not in G[u]
        G[u][v]=G[v][u]=t
    branch={(c,d):[] for c in cells for d in range(len(dom[c]))}
    for c in cells:
        i,j=c
        for d in ((i+1,j),(i,j+1)):
            if d not in dom:continue
            for a,A in enumerate(dom[c]):
                for b,B in enumerate(dom[d]):
                    ok=(A[2]==B[1]) if d[0]>i else (A[0]==B[0])
                    if not ok:
                        w=vert();key=(sum(c),i,d[0],a,b)
                        pair=tuple(sorted((phase(c),phase(d))))
                        branch[c,a].append((pair,key,w))
                        branch[d,b].append((pair,key,w))
    for k,B in branch.items():B.sort()
    # Compare order across endpoint gadgets by pair as separate check.
    for p in range(3):
        for q in range(3):
            if p==q:continue
            pair=tuple(sorted((p,q)));prev=None
            for c in sorted((c for c in cells if phase(c)==p),key=V):
                keys=[v[1] for a in range(len(dom[c])) for v in branch[c,a] if v[0]==pair]
                if keys:
                    assert prev is None or prev<min(keys)
                    prev=max(keys)
    def macro(u,v,L,t):
        assert L>=3
        for q in range(L-1):
            w=vert();edge(u,w,t);u=w;t+=1
        edge(u,v,t);return t+1
    starts=[];ends=[];connect=[]
    t=1
    for p in range(3):
        S=vert();starts.append(S)
        if p:
            edge(ends[-1],S,t);connect.append((ends[-1],S));t+=1
        prev=S
        for c in sorted((c for c in cells if phase(c)==p),key=V):
            E=vert();X=vert();t=macro(prev,E,3,t)
            L=max(3*(len(branch[c,d])+1) for d in range(len(dom[c])))
            for d in range(len(dom[c])):
                b=[E]+[a[2] for a in branch[c,d]]+[X];a=t
                for i,(u,v) in enumerate(zip(b,b[1:])):
                    a=macro(u,v,3+(L-3*(len(b)-1) if i==0 else 0),a)
                assert a==t+L
            t+=L;prev=X
        T=vert();t=macro(prev,T,3,t);ends.append(T)
    assert max(map(len,G))<=5
    assert len(G[starts[0]])==len(G[ends[-1]])==1
    return G,starts[0],ends[-1],connect

def cyclefree(G):
    # Verify nonstrict temporal acyclicity exactly through all-start no-backtrack reachability.
    for s in range(len(G)):
        Q=deque((s,u) for u in G[s]);seen=set(Q)
        while Q:
            p,u=Q.popleft();t=G[p][u]
            if u==s:return False
            for v,b in G[u].items():
                if v!=p and b>=t and (u,v) not in seen:
                    seen.add((u,v));Q.append((u,v))
    return True

def path(G,s,z,strict):
    seen={s}
    def dfs(u,t):
        if u==z:return True
        for v,a in G[u].items():
            if v not in seen and (t is None or (t<a if strict else t<=a) and a-t<=1):
                seen.add(v)
                if dfs(v,a):return True
                seen.remove(v)
        return False
    return dfs(s,None)

clausesets=[(2,[[(0,0)],[(0,1)]]),(2,[[(0,0),(1,1)],[(0,1),(1,0)]]),(2,[[(0,0),(1,0)],[(0,0),(1,1)],[(0,1),(1,0)],[(0,1),(1,1)]])]
for n,m,count in [(2,2,12),(2,3,8),(3,2,8),(3,3,10),(3,4,3)]:
    for _ in range(count):
        C=[]
        for j in range(m):
            ids=rng.sample(range(n),rng.randint(1,n))
            C.append([(i,rng.randrange(2)) for i in ids])
        clausesets.append((n,C))
for n,m in [(2,3),(3,3),(3,4),(4,3)]:
    for _ in range(8):
        i=rng.randrange(n)
        C=[[(i,0)],[(i,1)]]
        for j in range(m-2):
            ids=rng.sample(range(n),rng.randint(1,n))
            C.append([(h,rng.randrange(2)) for h in ids])
        rng.shuffle(C);clausesets.append((n,C))
tests=0;vtotal=0;cycs=0;yes=0;no=0
for n,C in clausesets:
    expected=sat(n,C)
    G,s,z,F=build(n,C)
    assert path(G,s,z,True)==expected,(n,C,'strict')
    assert path(G,s,z,False)==expected,(n,C,'nonstrict')
    tests+=2;vtotal+=len(G)
    yes+=expected;no+=not expected
    H=[dict(L) for L in G]
    for u,v in F:del H[u][v];del H[v][u]
    assert cyclefree(H),(n,C,'temporal cycle')
    cycs+=1
print(f'{len(clausesets)} formulas ({yes} satisfiable, {no} unsatisfiable); {tests} strict/nonstrict exact path matches; {cycs} exact nonstrict acyclicity checks after deleting connectors; {vtotal} constructed vertices total')

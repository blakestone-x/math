"""Exhaustive finite diagnostic: telephone broadcast on split graphs.
Independent graph brute force over informed sets; compare mincost optimal
assignment face, histogram DP, and clique-source recurrence. Enumeration of
free group leaf assignments below replaces their polynomial flow check solely
for this diagnostic.
"""
from itertools import product
from collections import defaultdict, deque

def bits(m):
    while m:
        b=m&-m;yield b.bit_length()-1;m^=b

def graph(q,i,mask):
    n=q+i;C=(1<<q)-1
    g=[C^(1<<v) for v in range(q)]+[0]*i
    for e in bits(mask):
        u,w=e%q,q+e//q
        g[u]|=1<<w;g[w]|=1<<u
    return tuple(g)

def connected(g):
    n=len(g);X=1
    while True:
        Y=X
        for v in bits(X):Y|=g[v]
        if X==Y:return X==(1<<n)-1
        X=Y

def brute_all(g):
    n=len(g);full=(1<<n)-1
    # Independently enumerate each legal one-round set of newly informed
    # vertices by taking at most one distinct receiver per old sender.
    d={full:0}
    for X in range(full-1,-1,-1):
        can={0}
        for v in bits(X):
            neigh=g[v]&~X
            can|={z|1<<w for z in can for w in bits(neigh&~z)}
        if any(z for z in can):
            d[X]=1+min(d[X|z] for z in can if z)
    return tuple(d[1<<v] for v in range(n))

class Flow:
    def __init__(self,n):self.adj=[[] for _ in range(n)]
    def add(self,u,v,cost):
        a=[v,cost,1,len(self.adj[v])];b=[u,-cost,0,len(self.adj[u])]
        self.adj[u].append(a);self.adj[v].append(b)
        return u,a
    def shortest(self,source=None):
        n=len(self.adj);dist=[10**9]*n if source is not None else [0]*n;pre=[None]*n
        if source is not None:dist[source]=0
        for step in range(n):
            changed=False
            for u in range(n):
                for e in self.adj[u]:
                    v,c,cap,rev=e
                    if cap and dist[u]+c<dist[v]:
                        dist[v]=dist[u]+c;pre[v]=(u,e);changed=True
            if not changed:return dist,pre
        raise AssertionError("negative cycle")
    def send(self,s,t,m):
        for _ in range(m):
            d,pre=self.shortest(s);assert pre[t] is not None
            v=t
            while v!=s:
                u,e=pre[v];e[2]-=1;self.adj[v][e[3]][2]+=1;v=u
        return self.shortest()[0]

def face(g,q,s):
    n=len(g);L=[v for v in range(q,n) if v!=s];m=len(L)
    R=(g[s]&((1<<q)-1)) if s>=q else 0
    source=m+q;sink=source+1;f=Flow(sink+1)
    leaves=[];slots=[]
    for a,v in enumerate(L):
        f.add(source,a,0)
        leaves.append([(w,f.add(a,m+w,0)) for w in bits(g[v])])
    for w in range(q):slots.append([f.add(m+w,sink,2*j-1) for j in range(1,m+1)])
    pi=f.send(source,sink,m)
    def rc(edge):
        u,e=edge;return e[1]+pi[u]-pi[e[0]]
    l=[sum(not e[1][2] for e in z) for z in slots]
    cost=sum(x*x for x in l)
    # Cross-check min-cost assignment against direct enumeration.
    opt=set()
    for a in product(*(list(bits(g[v])) for v in L)):
        z=tuple(a.count(v) for v in range(q));c=sum(x*x for x in z)
        assert c>=cost
        if c==cost:opt.add(z)
    assert tuple(l) in opt
    fixed=[0]*q;free=defaultdict(list);G=defaultdict(list)
    for w in range(q):G[pi[m+w]].append(w)
    for a,edges in enumerate(leaves):
        forced=[w for w,e in edges if rc(e)<0]
        if forced:
            assert len(forced)==1;fixed[forced[0]]+=1
        else:
            allowed=[w for w,e in edges if rc(e)==0]
            assert allowed and all(pi[m+w]==pi[a] for w in allowed)
            free[pi[a]].append(allowed)
    determined=[];flex=[];all_group_hist=[]
    for p,W in G.items():
        w=W[0]; b=sum(rc(e)<0 for e in slots[w]);optional=any(rc(e)==0 for e in slots[w])
        assert all(sum(rc(e)<0 for e in slots[v])==b and any(rc(e)==0 for e in slots[v])==optional for v in W)
        H=sum(fixed[v] for v in W)+len(free[p])-b*len(W)
        admiss=set();ghist=set()
        for a in product(*free[p]):
            z={v:fixed[v]+a.count(v) for v in W}
            if not all(b<=x<=b+optional for x in z.values()):continue
            hR=sum(z[v]-b for v in W if R>>v&1)
            admiss.add(hR)
            ghist.add(tuple((v,z[v]) for v in W))
        assert admiss
        all_group_hist.append(list(ghist))
        r=sum(R>>v&1 for v in W);u=len(W)-r
        if not optional or H==0 or H==len(W):
            m0=b+(H==len(W) and H>0)
            determined.append((m0,r,u))
        else:flex.append((b,H,r,u,admiss))
    reconstructed=set()
    for tuples in product(*all_group_hist):
        z=[None]*q
        for part in tuples:
            for v,x in part:z[v]=x
        reconstructed.add(tuple(z))
    assert reconstructed==opt,(g,s,reconstructed,opt)
    return l,determined,flex,R

def clique_test(l,T):
    if any(x>T for x in l):return False
    D=[T-x for x in l];q=len(l);X=1
    for r in range(T+1):
        if X==q:return True
        E=sum(d<=r for d in D)
        if X<=E:return False
        X=min(q,2*X-E)
    return False

def independent_test(det,flex,R,q,T):
    nr=R.bit_count();nu=q-nr
    if any(T-b<=0 and r+u for b,r,u in det):return False
    groups={}
    for b,H,r,u,A in flex:
        h=T-b-1
        if h<=0:return False
        assert h not in groups
        groups[h]=(H,r,u,A)
    def expir(t,z):
        a=sum(r for b,r,u in det if T-b<=t)+sum(r for h,(H,r,u,A) in groups.items() if h<t)
        b=sum(u for b,r,u in det if T-b<=t)+sum(u for h,(H,r,u,A) in groups.items() if h<t)
        H=groups[t][0] if t in groups else 0
        return a+z,b+H-z
    F={(0,0,0)}
    for t in range(1,T+1):
        Z=groups[t][3] if t in groups else {0};new=set()
        for a,b,z in F:
            e1,e2=expir(t-1,z);active=a+b-e1-e2
            for zz in Z:
                e1,e2=expir(t,zz)
                for aa in range(max(a,e1),nr+1):
                    for bb in range(max(b,e2),nu+1):
                        if aa-a+bb-b<=active+(aa>a):
                            new.add((aa,bb,zz))
        F=new
    return any(a==nr and b==nu for a,b,z in F)

def run():
    cases=graphs=0
    for n in range(1,8):
        for q in range(1,n+1):
            i=n-q
            for mask in range(1<<(q*i)):
                g=graph(q,i,mask)
                if not connected(g):continue
                graphs+=1;B=brute_all(g)
                for s,T in enumerate(B):
                    l,det,flex,R=face(g,q,s)
                    for t in set([T,max(0,T-1)]):
                        actual=clique_test(l,t) if s<q else independent_test(det,flex,R,q,t)
                        assert actual==(t>=T),(g,s,T,t,actual,l,det,flex,R)
                        cases+=1
        print(f"Through n={n}: {graphs} split presentations, {cases} source/deadline comparisons",flush=True)
    print("ALL EXACT CHECKS PASSED")

if __name__=='__main__':run()

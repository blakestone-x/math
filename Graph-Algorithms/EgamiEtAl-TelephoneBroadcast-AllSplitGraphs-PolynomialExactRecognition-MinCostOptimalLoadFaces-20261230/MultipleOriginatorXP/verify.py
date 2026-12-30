"""Exhaustive small split graphs: arbitrary nonempty initial source sets.
Independent brute informed masks vs min-cost-face multi-eligibility count DP.
"""
from itertools import product
from collections import defaultdict
from single_reference import bits, graph, connected, Flow

def brute_sets(g):
    n=len(g);full=(1<<n)-1;d={full:0}
    for X in range(full-1,0,-1):
        can={0}
        for v in bits(X):
            neigh=g[v]&~X
            can|={z|1<<w for z in can for w in bits(neigh&~z)}
        d[X]=1+min(d[X|z] for z in can if z)
    return d

def face(g,q,O):
    n=len(g);L=[v for v in range(q,n) if not(O>>v&1)]
    ext=[v for v in range(q,n) if O>>v&1];r=len(ext)
    # Class 0 = initially informed clique, noninitial classes 1+(eligibility mask).
    typ=[0 if O>>v&1 else 1+sum(1<<i for i,s in enumerate(ext) if g[s]>>v&1) for v in range(q)]
    d=1+(1<<r);size=tuple(typ.count(j) for j in range(d))
    m=len(L);source=m+q;sink=source+1;f=Flow(sink+1)
    leaves=[];slots=[]
    for a,v in enumerate(L):
        f.add(source,a,0)
        leaves.append([(w,f.add(a,m+w,0)) for w in bits(g[v])])
    for w in range(q):slots.append([f.add(m+w,sink,2*j-1) for j in range(1,m+1)])
    pi=f.send(source,sink,m)
    def rc(edge):
        u,e=edge;return e[1]+pi[u]-pi[e[0]]
    l=[sum(not e[1][2] for e in z) for z in slots];cost=sum(x*x for x in l)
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
    det=[];flex=[];all_group_hist=[]
    for p,W in G.items():
        w=W[0];b=sum(rc(e)<0 for e in slots[w]);optional=any(rc(e)==0 for e in slots[w])
        assert all(sum(rc(e)<0 for e in slots[v])==b and any(rc(e)==0 for e in slots[v])==optional for v in W)
        H=sum(fixed[v] for v in W)+len(free[p])-b*len(W)
        valid=set();ghist=set()
        for a in product(*free[p]):
            z={v:fixed[v]+a.count(v) for v in W}
            if not all(b<=x<=b+optional for x in z.values()):continue
            valid.add(tuple(sum(z[v]-b for v in W if typ[v]==j) for j in range(d)))
            ghist.add(tuple((v,z[v]) for v in W))
        assert valid
        all_group_hist.append(list(ghist))
        pop=tuple(sum(typ[v]==j for v in W) for j in range(d))
        if not optional or H==0 or H==len(W):
            det.append((b+(H==len(W) and H>0),pop))
        else:flex.append((b,pop,valid))
    reconstructed=set()
    for tuples in product(*all_group_hist):
        z=[None]*q
        for part in tuples:
            for v,x in part:z[v]=x
        reconstructed.add(tuple(z))
    assert reconstructed==opt
    return det,flex,size,r

def dp(det,flex,size,r,T):
    d=len(size);zero=(0,)*d
    if any(T-b<0 and sum(pop) or T-b==0 and sum(pop[1:]) for b,pop in det):return False
    groups={}
    for b,pop,Z in flex:
        h=T-b-1
        if h<0:return False
        if h==0:Z={z for z in Z if not any(z[1:])}
        if not Z:return False
        assert h not in groups
        groups[h]=(pop,Z)
    def expir(t,z):
        return tuple(sum(pop[j] for b,pop in det if T-b<=t)+sum(pop[j] for h,(pop,Z) in groups.items() if h<t)+z[j] for j in range(d))
    def choices(t):return groups[t][1] if t in groups else {zero}
    F={(zero[1:],z) for z in choices(0) if not any(expir(0,z)[1:])}
    def match(delta):
        # Exact small external-origin maximum matching by recursive search
        # over actual origins, each choosing one available eligible class or idle.
        best=0
        def rec(i,used,z):
            nonlocal best
            if i==r:best=max(best,used);return
            rec(i+1,used,z)
            for A in range(1<<r):
                if A>>i&1 and z[A]:
                    zz=list(z);zz[A]-=1
                    rec(i+1,used+1,tuple(zz))
        rec(0,0,delta);return best
    for t in range(1,T+1):
        new=set()
        for y,z in F:
            active=size[0]+sum(y)-sum(expir(t-1,z))
            for zz in choices(t):
                e=expir(t,zz)
                for yy in product(*(range(max(y[A],e[A+1]),size[A+1]+1) for A in range(1<<r))):
                    delta=tuple(b-a for a,b in zip(y,yy))
                    if sum(delta)<=active+match(delta):new.add((yy,zz))
        F=new
    return any(y==size[1:] for y,z in F)

def run():
    graphs=cases=0
    for n in range(1,7):
        for q in range(1,n+1):
            for m in range(1<<(q*(n-q))):
                g=graph(q,n-q,m)
                if not connected(g):continue
                graphs+=1;B=brute_sets(g)
                for O,T in B.items():
                    det,flex,size,r=face(g,q,O)
                    for t in set([T,max(0,T-1)]):
                        got=dp(det,flex,size,r,t)
                        assert got==(t>=T),(g,O,T,t,got,det,flex,size)
                        cases+=1
        print(f"Through n={n}: {graphs} split presentations, {cases} originator-set/deadline checks",flush=True)
    print("ALL EXACT CHECKS PASSED")

if __name__=="__main__":run()

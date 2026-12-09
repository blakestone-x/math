#!/usr/bin/env python3
"""Local v14, delta=8 exterior certificate. No seed markings enumerated."""
import collections, functools, itertools, json, hashlib, time, sys

def Eof(a):
    return [(i,j) for i,row in enumerate(a) for j in range(i+1,len(a)) if row>>j&1]
def add(a,u,v):
    a[u]|=1<<v;a[v]|=1<<u
def rem(a,u,v):
    a[u]^=1<<v;a[v]^=1<<u
def bits(z):
    while z:
        x=z&-z;z-=x;yield x.bit_length()-1
def near(a,u,k=4):
    seen=front=1<<u
    for _ in range(k):
        nxt=0
        for v in bits(front): nxt|=a[v]
        front=nxt&~seen
        if not front:break
        seen|=front
    return seen

def canon(a):
    n=len(a)
    # Equivariant color refinement limits permutations; exact adjacency is the key.
    color=[z.bit_count() for z in a]
    while True:
        ms=[sum(1<<j for j in range(n) if color[j]==c) for c in sorted(set(color))]
        codes=[(color[i],tuple((a[i]&m).bit_count() for m in ms)) for i in range(n)]
        ids={v:i for i,v in enumerate(sorted(set(codes)))}
        cc=[ids[k] for k in codes]
        if len(set(cc))==len(set(color)):break
        color=cc
    groups=[[i for i in range(n) if cc[i]==j] for j in range(len(set(cc)))]
    reps=[]
    for g in groups:
        # A cell of pairwise twins can be fixed (every permutation is an automorphism).
        twin=all((a[u]&~(1<<v))==(a[v]&~(1<<u)) for u,v in itertools.combinations(g,2))
        reps.append([tuple(g)] if twin else itertools.permutations(g))
    es=[(i,j) for i in range(n) for j in range(i+1,n)]
    best=None
    for p in itertools.product(*reps):
        order=sum(p,());key=0
        for i,j in es:key=(key<<1)|((a[order[i]]>>order[j])&1)
        if best is None or key<best:best=key
    return best or 0

def from_key(n,k):
    a=[0]*n
    for i,j in reversed([(i,j) for i in range(n) for j in range(i+1,n)]):
        if k&1:add(a,i,j)
        k>>=1
    return tuple(a)

def cat(n):
    out={0:[()]}
    for v in range(1,n+1):
        keys=set()
        for a in out[v-1]:
            ok=[i for i in range(v-1) if a[i].bit_count()<3]
            close=[near(a,i,3) for i in range(v-1)]
            for z in range(min(3,len(ok))+1):
                for U in itertools.combinations(ok,z):
                    if any(close[i]>>j&1 for i,j in itertools.combinations(U,2)):continue
                    b=list(a)+[0]
                    for i in U:add(b,i,v-1)
                    keys.add(canon(b))
        out[v]=[from_key(v,k) for k in sorted(keys)]
    return out

def acceptable(a,cut,S,cross):
    seen=0; bad=0; block=-1
    for u in bits(S):
        if seen>>u&1: continue
        visited=0;todo=1<<u
        while todo:
            bit=todo&-todo;todo-=bit
            v=bit.bit_length()-1;visited|=bit;todo|=a[v]&S&~visited
        seen|=visited
        on=sum(cut[v] for v in bits(visited))
        if on>1:
            if cross or on>2 or bad:return None
            bad=1;block=next(v for v in bits(visited) if cut[v])
        if visited.bit_count()>=7:
            # Independent of component count: forbid any 7- or 8-cycle.
            for start in bits(visited):
                elig=visited&~((1<<(start+1))-1)
                def cyc(x,remaining,depth):
                    if depth>=7 and (a[x]>>start&1):return True
                    for y in bits(a[x]&remaining):
                        if cyc(y,remaining^(1<<y),depth+1):return True
                    return False
                if cyc(start,elig,1):return None
    return block

def witness(a,cut):
    E=Eof(a); U=[(1<<i)|(1<<j) for i,j in E]
    def pick(i,S,L,k,cross):
        if not k:
            r=acceptable(a,cut,S,cross>=0)
            return None if r is None else (cross,r,L)
        for j in range(i,len(U)-k+1):
            if not U[j]&S:
                w=pick(j+1,S|U[j],L+(j,),k-1,cross)
                if w is not None:return w
        return None
    for p in sorted([i for i,c in enumerate(cut) if c==1],key=lambda p:sum(cut[v]==0 for v in bits(a[p]))):
        w=pick(0,1<<p,(),3,p)
        if w is not None:return w
    return pick(0,0,(),4,-1)

def audit(a,cut,w):
    # Independent edge-list DFS, component slot counts, and literal witness test.
    E=Eof(a);cross,block,L=w
    assert len(set(L))==len(L) and len(L)+(cross>=0)==4
    V=[v for j in L for v in E[j]]
    assert len(set(V))==len(V)
    if cross>=0:
        assert cut[cross]==1 and cross not in V and block==-1
        V.append(cross)
    if block>=0:assert block in V and cut[block]>0
    V=set(V); J=[(u,v) for u,v in E if u in V and v in V]
    parent={u:u for u in V}
    def root(u):
        while parent[u]!=u:u=parent[u]
        return u
    for a,b in J:parent[root(a)]=root(b)
    C=collections.Counter()
    for v in V:C[root(v)]+=cut[v]-(v==block)
    assert all(k<=1 for k in C.values())
    for i,(u,v) in enumerate(J):
        N={x:[] for x in V}
        for x,y in J[i+1:]:N[x].append(y);N[y].append(x)
        def paths(x,seen,k):
            if x==v:
                assert k+1==6
                return
            for y in N[x]:
                if y not in seen:paths(y,seen|{y},k+1)
        paths(u,{u},0)

def generate(N,P,deg,guard):
    n=len(N);b=len(P)
    a=list(N)+[z<<n for z in P]
    req=[3-z.bit_count() for z in N]
    ports=[(deg[i]-P[i].bit_count(),i) for i in range(b)]
    if any(r<0 for r,i in ports):return
    ports.sort(key=lambda ri:(-ri[0],0 if P[ri[1]]==0 else 1,ri[1]))
    assert sum(req)==sum(r for r,i in ports)
    def dfs(t,last2,last1):
        guard[0]+=1
        assert guard[0]<=12000000
        if t==len(ports):
            assert not any(req)
            yield tuple(a)
            return
        r,i=ports[t];j=n+i
        ulist=[u for u in range(n) if req[u]]
        for V in itertools.combinations(ulist,r):
            if not P[i] and r==2 and V<=last2:continue
            if not P[i] and r==1 and V<last1:continue
            if r==2 and near(a,V[0],3)>>V[1]&1:continue
            if any(near(a,j)>>u&1 for u in V):continue
            for u in V:add(a,j,u);req[u]-=1
            yield from dfs(t+1,V if (not P[i] and r==2) else last2,V if (not P[i] and r==1) else last1)
            for u in V:rem(a,j,u);req[u]+=1
    yield from dfs(0,(),())

def main():
    C=cat(9); print("small catalog",[(n,len(C[n])) for n in C],flush=True)
    maxEP={5:0,6:2,7:3,8:5}; aggregate=collections.Counter()
    for b in map(int,sys.argv[1:]):
        seen=0; guard=[0]; SHA=hashlib.sha256()
        n=14-b
        for ep in range(maxEP[b]+1):
            reps=[P for P in C[b] if len(Eof(P))==ep and max(x.bit_count() for x in P)<=2]
            Ns=[N for N in C[n] if len(Eof(N))==25-3*b+ep]
            stats=collections.Counter()
            for N in Ns:
                for P in reps:
                    degs=[]
                    if b==8:degs=[[2]*8]
                    elif b==7:
                        for p in range(b):
                            d=[2]*b;d[p]=1;degs.append(d)
                    elif b==5:
                        for S in itertools.combinations(range(b),3):
                            d=[2]*b
                            for v in S:d[v]=1
                            degs.append(d)
                        for p,q in itertools.permutations(range(b),2):
                            d=[2]*b;d[p]=0;d[q]=1;degs.append(d)
                    else:
                        for p in range(b):
                            d=[2]*b;d[p]=0;degs.append(d)
                        for p,q in itertools.combinations(range(b),2):
                            d=[2]*b;d[p]=d[q]=1;degs.append(d)
                    for d in degs:
                        cut=[0]*n+[3-z for z in d]
                        assert sum(cut)==8
                        for a in generate(N,P,d,guard):
                            seen+=1
                            assert seen<=250000
                            assert len(Eof(a))==17 and all(a[i].bit_count()==3-cut[i] for i in range(14))
                            for x,y in Eof(a):
                                L=list(a);rem(L,x,y)
                                assert near(L,x,4)>>y&1 == 0
                            w=witness(a,cut)
                            if w is None:
                                print("UNRESOLVED",b,ep,Eof(a),cut,flush=True)
                                raise SystemExit(13)
                            audit(a,cut,w)
                            SHA.update((str((Eof(a),cut,w))+"\n").encode())
                            stats["cross" if w[0]>=0 else "block"]+=1
            print("stage",b,ep,len(Ns),len(reps),dict(stats),guard[0],flush=True)
            aggregate.update(stats)
        print("DONE",b,seen,SHA.hexdigest(),guard[0],flush=True)
    print("AGG",dict(aggregate),flush=True)

if __name__=="__main__":main()

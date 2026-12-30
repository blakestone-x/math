from random import Random
from itertools import combinations
R=Random(834)
INF=10**9
counts={'prunes':0,'dominates':0,'joins':0,'states':0}
def solve(n,E,B,t):
    if t>=2 and any((B>>u&1) and (B>>v&1) for u,v in E):return INF
    # Build an elimination-tree TD (arbitrary order).
    order=R.sample(list(range(n)),n);r={v:i for i,v in enumerate(order)}
    A=[set() for _ in range(n)]
    for u,v in E:A[u].add(v);A[v].add(u)
    bags={}; children={v:[] for v in range(-1,n)}; here={v:[] for v in range(-1,n)}
    for v in order:
        later=[u for u in A[v] if r[u]>r[v]]
        bags[v]=set(later)|{v}
        par=min(later,key=lambda u:r[u]) if later else -1
        children[par].append(v)
        for u,z in combinations(later,2):A[u].add(z);A[z].add(u)
    bags[-1]=set()
    for u,v in E:here[min((u,v),key=lambda u:r[u])].append((u,v))
    def masks(W):
        arr=[0]
        for v in W:arr+=[m|(1<<v) for m in arr]
        return arr
    def insert(out,W,Y,j,raw):
        if j+Y.bit_count()>t:return
        ms=masks(W); full=sum(1<<v for v in W)&~Y
        base=raw[full]
        if base>=INF:return
        ds=[]
        for m in ms:
            z=raw.get(m,INF)
            if z<INF and z-base>len(W):counts['prunes']+=1
            ds.append(z-base if z<INF and z-base<=len(W) else INF)
        key=(Y,j,tuple(ds))
        if key in out and out[key]!=base:counts['dominates']+=1
        out[key]=max(out.get(key,-1),base)
    def values(W,key,base):
        return {m:(base+d if d<INF else INF) for m,d in zip(masks(W),key[2])}
    def change(W,D,v,kind):
        Z=tuple(sorted(set(W)|{v} if kind=='intro' else set(W)-{v}));out={}
        for key,base in D.items():
            Y,j,_=key;old=values(W,key,base)
            if kind=='intro':
                for f in (0,1) if B>>v&1 else (0,):
                    Y2=Y|(f<<v)
                    raw={m:old[m&~(1<<v)] if not m&Y2 else INF for m in masks(Z)}
                    insert(out,Z,Y2,j,raw)
            else:
                Y2=Y&~(1<<v); j2=j+(Y>>v&1)
                raw={m:(min(old[m],1+old[m|(1<<v)]) if not Y>>v&1 else old[m]) if not m&Y2 else INF for m in masks(Z)}
                insert(out,Z,Y2,j2,raw)
        return Z,out
    def join(W,D,Q):
        out={}
        for key,base in D.items():
            Y,j,d=key
            for key2,base2 in Q.items():
                Y2,j2,d2=key2
                if Y!=Y2 or j+j2+Y.bit_count()>t:continue
                counts['joins']+=1
                raw={m:base+base2+x+y if x<INF and y<INF else INF for m,x,y in zip(masks(W),d,d2)}
                insert(out,W,Y,j+j2,raw)
        return out
    def rec(v):
        W=();D={(0,0,(0,)):0}
        for x in sorted(bags[v]):W,D=change(W,D,x,'intro')
        for u in children[v]:
            Z,Q=rec(u)
            for x in sorted(set(Z)-set(W)):Z,Q=change(Z,Q,x,'forget')
            for x in sorted(set(W)-set(Z)):Z,Q=change(Z,Q,x,'intro')
            assert W==Z
            D=join(W,D,Q)
        for u,z in here[v]:
            out={}
            for key,base in D.items():
                Y,j,_=key
                if Y>>u&1 and Y>>z&1:continue
                old=values(W,key,base)
                raw={m:old[m] if (m>>u&1 or m>>z&1) else INF for m in masks(W)}
                insert(out,W,Y,j,raw)
            D=out
        counts['states']+=len(D)
        return W,D
    W,D=rec(-1);assert W==()
    return max(D.values())
def brute(n,E,B,t):
    covers=[m for m in range(1<<n) if all((m>>u&1)or(m>>v&1)for u,v in E)]
    return max(min((c.bit_count() for c in covers if not c&x),default=INF)
               for x in range(1<<n) if x&~B==0 and x.bit_count()<=t)
cases=0
for n in range(0,9):
    for q in range(52):
        E=[e for e in combinations(range(n),2) if R.random()<0.32]
        B=R.randrange(1<<n)
        for t in set([0,1,n//2,R.randrange(n+1)]):
            a=solve(n,E,B,t);b=brute(n,E,B,t)
            assert a==b,(n,E,B,t,a,b)
            cases+=1
print(cases,'exact outer DP vs brute comparisons passed;',counts)

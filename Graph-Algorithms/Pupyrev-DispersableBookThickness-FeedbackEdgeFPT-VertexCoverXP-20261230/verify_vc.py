from itertools import combinations,permutations,product
from collections import Counter
from functools import lru_cache
from random import Random
R=Random(231230)
def alternates(a,b,c,d):
    a,b=sorted((a,b));c,d=sorted((c,d))
    return a<c<b<d or c<a<d<b
def brute(n,E,k):
    if not E:return True
    if not k:return False
    if max(sum(v in e for e in E) for v in range(n))>k:return False
    for order in permutations(range(n)):
        p={x:i for i,x in enumerate(order)}
        X=[set() for _ in E]
        for i,j in combinations(range(len(E)),2):
            a,b=E[i];c,d=E[j]
            if len({a,b,c,d})<4 or alternates(p[a],p[b],p[c],p[d]):
                X[i].add(j);X[j].add(i)
        col={}
        def f():
            if len(col)==len(E):return True
            i=max((i for i in range(len(E)) if i not in col),key=lambda i:(len({col[j] for j in X[i] if j in col}),len(X[i])))
            forbidden={col[j] for j in X[i] if j in col}
            for c in range(min(k,1+max(col.values(),default=-1)+1)):
                if c in forbidden:continue
                col[i]=c
                if f():return True
                del col[i]
            return False
        if f():return True
    return False
def dp(n,E,k):
    if not E:return True
    if max(sum(v in e for e in E) for v in range(n))>k:return False
    C=next(C for sz in range(n+1) for C in combinations(range(n),sz) if all(a in C or b in C for a,b in E))
    I=tuple(v for v in range(n) if v not in C)
    for corder in permutations(C):
        t=len(C); index={v:j for j,v in enumerate(corder)}
        # use scaled symbolic endpoints: cover positions (2i+1,0), leaves (2gap,occurrence)
        internal=tuple(sorted((min(index[a],index[b]),max(index[a],index[b])) for a,b in E if a in C and b in C))
        types=Counter(tuple(sorted(index[c] for c in C if tuple(sorted((c,v))) in E)) for v in I)
        types.pop((),None); names=tuple(sorted(types));counts=tuple(types[a] for a in names)
        CP=lambda c:(2*c+1,0)
        def legal(page,c,g):
            edges,old=page
            if any(c in e for e in edges) or any(c==d for _,d in old):return False
            x=(2*g,len(old))
            for a,b in edges:
                if alternates(CP(c),x,CP(a),CP(b)):return False
            for j,(h,d) in enumerate(old):
                if alternates(CP(c),x,CP(d),(2*h,j)):return False
            return True
        init=set()
        def build(i,pages):
            if i==len(internal):init.add(tuple(sorted(pages)));return
            a,b=internal[i]
            for p,pg in enumerate(pages):
                if any(a in e or b in e or alternates(a,b,*e) for e in pg[0]):continue
                q=list(pages);q[p]=(pg[0]+((a,b),),())
                build(i+1,q)
        build(0,[((),())]*k)
        @lru_cache(None)
        def run(g,remain,pages):
            if not any(remain):return True
            if g<t and run(g+1,remain,pages):return True
            for j,T in enumerate(names):
                if not remain[j]:continue
                choices=[[p for p,pg in enumerate(pages) if legal(pg,c,g)] for c in T]
                qrem=list(remain);qrem[j]-=1
                for ids in product(*choices):
                    if len(set(ids))<len(ids):continue
                    q=list(pages)
                    for c,p in zip(T,ids):
                        ed,old=q[p];q[p]=(ed,old+((g,c),))
                    if run(g,tuple(qrem),tuple(sorted(q))):return True
            return False
        if any(run(0,counts,pages) for pages in init):return True
    return False
cases=0
for n in range(2,7):
    allE=list(combinations(range(n),2))
    for _ in range(45):
        E=tuple(e for e in allE if R.random()<0.4)
        d=max([sum(v in e for e in E) for v in range(n)]+[0])
        for k in sorted({max(0,d-1),d,d+1}):
            assert dp(n,E,k)==brute(n,E,k),(n,E,k)
            cases+=1
print(f'{cases} anonymous-page DP vs exhaustive spine/order coloring comparisons passed')

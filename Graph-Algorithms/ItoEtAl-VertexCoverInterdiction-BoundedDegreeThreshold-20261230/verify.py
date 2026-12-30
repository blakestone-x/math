from itertools import combinations
from functools import lru_cache
from random import Random
R=Random(81230)
def all_masks(n):
    return range(1<<n)
def matches(n,edges,red=set(),weights=None):
    adj=[[] for _ in range(n)]
    for i,(u,v) in enumerate(edges):
        adj[u].append((v,i));adj[v].append((u,i))
    @lru_cache(None)
    def f(mask):
        if not mask:return {(0,0)} if weights is None else (0,0,0)
        lsb=mask&-mask;u=lsb.bit_length()-1;r=mask^lsb
        best=f(r)
        if weights is None:
            best=set(best)
            for v,i in adj[u]:
                if r>>v&1:
                    a,b=(0,1) if i in red else (1,0)
                    best|={(x+a,y+b) for x,y in f(r^(1<<v))}
        else:
            for v,i in adj[u]:
                if r>>v&1:
                    y=f(r^(1<<v))
                    best=max(best,tuple(a+b for a,b in zip(y,weights[i])))
        return best
    return f((1<<n)-1)
def build(n,E,B,onlypairs=False):
    cl={v:[v] for v in range(n)};groups=[];nn=n
    for v in B:
        d=sum(v in e for e in E)
        if d<2 or (onlypairs and d!=3):continue
        cl[v]+=list(range(nn,nn+d-1));nn+=d-1;groups.append(cl[v][1:])
    blue=[(a,b) for u,v in E for a in cl[u] for b in cl[v]]
    red=[]
    for g in groups:
        if len(g)==2:red.append(tuple(g))
        else:red.append((g[0],nn));nn+=1
    return nn,blue,red,groups
N=0;P=0
for run in range(250):
    l=R.randint(1,4);r=R.randint(1,4);n=l+r
    E=[(u,v) for u in range(l) for v in range(l,n) if R.random()<0.5]
    B=[]
    for v in R.sample(list(range(n)),n):
        if R.random()<0.65 and all(tuple(sorted((v,u))) not in E for u in B) and sum(v in e for e in E)<=3:B.append(v)
    covers=[m for m in all_masks(n) if all(m>>u&1 or m>>v&1 for u,v in E)]
    Bmask=sum(1<<v for v in B);terms=[x for x in all_masks(n) if x&~Bmask==0]
    nn,blue,red,groups=build(n,E,B)
    feasible=matches(nn,blue+red,set(range(len(blue),len(blue)+len(red))))
    for t in range(len(B)+1):
        for k in range(n):
            a=any(x.bit_count()<=t and all((x&c) for c in covers if c.bit_count()<=k) for x in terms)
            q=max(0,len(groups)-t)
            b=any(i>=k+1 and j>=q for i,j in feasible)
            assert a==b,(n,E,B,k,t,a,b)
            N+=1
    # deterministic one-sided pairing branch:
    B=[v for v in range(l) if R.random()<0.7 and sum(v in e for e in E)<=3]
    Bmask=sum(1<<v for v in B);terms=[x for x in all_masks(n) if x&~Bmask==0]
    tau=min(c.bit_count() for c in covers)
    nn,blue,red,groups=build(n,E,B)
    Rplus=max(b for b,r in matches(nn,blue))-tau
    pn,pblue,pred,pgroups=build(n,E,B,True)
    pur=[(int(u>=n)+int(v>=n),int(u<l)+int(v<l),int(u>=n)+int(v>=n)) for u,v in pblue]+[(2,0,0) for _ in pred]
    lex=matches(pn,pblue+pred,weights=pur);assert lex[0]==2*len(pgroups) and lex[1]==tau
    pp=lex[2]//2
    for t in range(len(B)+1):
        for k in range(n):
            a=any(x.bit_count()<=t and all((x&c) for c in covers if c.bit_count()<=k) for x in terms)
            ell=k+1-tau
            b=ell<=0 or (Rplus>=ell and ell<=2*t and pp>=ell-t)
            assert a==b,(n,E,B,k,t,a,b,Rplus,pp)
            P+=1
print(f'{N} arbitrary-side and {P} one-side exact brute comparisons passed')

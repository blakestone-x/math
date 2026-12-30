"""Exact verification diagnostic for weighted Hamming CCC kernel."""
from itertools import product, combinations
import random
def pairs(vs):return combinations(vs,2)
def edge(i,j):return (i,j) if i<j else (j,i)
def opt(V,lab,wt,L):
    n=len(V);a=[0]*(1<<n);f=[0]+[10**30]*((1<<n)-1)
    subsets=[tuple(V[i] for i in range(n) if S>>i&1) for S in range(1<<n)]
    for mask,S in enumerate(subsets):
        if len(S)<2:continue
        W=sum(wt[edge(u,v)] for u,v in pairs(S));p={}
        for u,v in pairs(S):
            e=edge(u,v);c=lab[e]
            if c:p[c]=p.get(c,0)+wt[e]
        a[mask]=W-max(p.values(),default=0)
    for mask in range(1,1<<n):
        bit=mask&-mask;rest=mask^bit;sub=rest
        while True:
            B=sub|bit;O=mask^B
            cut=sum(wt[edge(u,v)] for u in subsets[B] for v in subsets[O] if lab[edge(u,v)])
            f[mask]=min(f[mask],a[B]+cut+f[O])
            if not sub:break
            sub=(sub-1)&rest
    return f[-1]
def reduce(V,lab,wt):
    # only exact optimum-preserving rules, no YES/NO cutoffs.
    V=set(V);steps=cl=0;decrement=0;eq=0;two=0
    while True:
        # current connected components
        remain=set(V);removed=False
        while remain:
            x=remain.pop();C={x};todo=[x]
            while todo:
                u=todo.pop()
                for v in list(remain):
                    if lab[edge(u,v)]:
                        remain.remove(v);C.add(v);todo.append(v)
            if len(C)<=1 or (len({lab[edge(u,v)] for u,v in pairs(sorted(C))})==1 and all(lab[edge(u,v)] for u,v in pairs(sorted(C)))):
                V-=C;cl+=1;removed=True
        if removed:continue
        # current twin equivalence classes
        remain=set(V)
        while remain:
            u=remain.pop()
            C={u}|{v for v in remain if lab[edge(u,v)] and all(lab[edge(u,x)]==lab[edge(v,x)] for x in V-{u,v})}
            remain-=C
            if len(C)<2:continue
            c=lab[edge(*sorted(C)[:2])]
            if any(lab[edge(u,x)] not in (0,c) for x in V-{u}):continue
            W=C|{x for x in V-C if lab[edge(u,x)]}
            local=sum(wt[edge(x,y)] for x,y in pairs(sorted(W)) if lab[edge(x,y)]!=c)+sum(wt[edge(x,y)] for x in W for y in V-W if lab[edge(x,y)])
            assert W!=C and local>0
            if len(C)>=local:
                decrement+=local;V-=W;steps+=1;eq+=local==len(C);two+=len(C)==2
                removed=True;break
        if not removed:break
    return V,decrement,steps,cl,eq,two
def main():
    rng=random.Random(20261230);total=forced=free=equals=s2=0;shrink=0
    def test(n,labels,weights,L):
        nonlocal total,forced,free,equals,s2,shrink
        V=tuple(range(n));ps=list(pairs(V));lab=dict(zip(ps,labels));wt=dict(zip(ps,weights))
        a=opt(V,lab,wt,L)
        R,d,t,c,e,h=reduce(V,lab,wt)
        b=opt(tuple(sorted(R)),lab,wt,L)
        assert a==d+b
        assert len(R)<=4*b
        total+=1;forced+=t;free+=c;equals+=e;s2+=h;shrink+=(len(R)<n)
    for n in range(1,5):
        m=n*(n-1)//2
        for labels in product(range(3),repeat=m):test(n,labels,[1]*m,2)
    for _ in range(1400):
        n=rng.randrange(4,9);m=n*(n-1)//2
        labels=[rng.randrange(3) for _ in range(m)]
        weights=[rng.randrange(1,6) for _ in range(m)]
        # Generate many pure twins with nonuniform weights; some add a canonical cost-one error.
        if rng.random()<.7:
            V=list(range(n));ps=list(pairs(V));D=dict(zip(ps,labels))
            s=rng.randrange(2,n);C=set(range(s));color=rng.randrange(1,3)
            for u,v in pairs(range(s)):D[u,v]=color
            for v in range(s,n):
                c=rng.choice([0,color])
                for u in C:D[edge(u,v)]=c
            if rng.random()<.55:
                W=C|{v for v in range(s,n) if D[0,v]}
                for u,v in ps:
                    if u in W and v in W:D[u,v]=color
                    elif (u in W)!=(v in W):D[u,v]=0
                candidates=[e for e in ps if (e[0] in W or e[1] in W) and not (e[0] in C or e[1] in C)]
                if candidates:
                    e=rng.choice(candidates);D[e]=(D[e]+1)%3
                    weights[ps.index(e)]=rng.randrange(1,min(s,4)+1)
            labels=[D[e] for e in ps]
        test(n,labels,weights,2)
    # Distinct color labels beyond two and large pair weights.
    for _ in range(180):
        n=rng.randrange(4,8);m=n*(n-1)//2
        test(n,[rng.randrange(5) for _ in range(m)],[rng.choice([1,2,7,10000,10**6]) for _ in range(m)],4)
    print("exact colored weighted instances:",total,"strict vertex reductions:",shrink)
    print("canonical forced-clique reductions:",forced,"zero-cost component removals:",free)
    print("equality-threshold forces:",equals,"size-two twin forces:",s2)
if __name__=='__main__':main()

"""Two-k closed-neighborhood reductions, exact optimum and size diagnostic."""
from verify import opt,pairs,edge
from itertools import product
import random
BIG=10**12
def reduce_two(V,lab,wt,weighted):
    V=set(V);lab=lab.copy();wt=wt.copy();offset=0;isolations=merges=0;eq=0;color_def=0;cut_mixed=0
    nextid=max(V,default=-1)+1
    while True:
        # Remove good isolated components, including singletons.
        left=set(V);removed=False
        while left:
            u=left.pop();C={u};stack=[u]
            while stack:
                x=stack.pop()
                for y in list(left):
                    if lab[edge(x,y)]:
                        left.remove(y);C.add(y);stack.append(y)
            if len(C)==1 or (len({lab[edge(a,b)] for a,b in pairs(sorted(C))})==1 and all(lab[edge(a,b)] for a,b in pairs(sorted(C)))):
                V-=C;removed=True
        if removed:continue
        for v in sorted(V):
            Ns={u for u in V-{v} if lab[edge(u,v)]}
            if not Ns:continue
            cs={lab[edge(u,v)] for u in Ns}
            if len(cs)!=1:continue
            c=next(iter(cs));W=Ns|{v};O=V-W;m=len(W)
            delta=sum(wt[edge(a,b)] for a,b in pairs(sorted(W)) if lab[edge(a,b)]!=c)
            gamma=sum(wt[edge(a,b)] for a in W for b in O if lab[edge(a,b)])
            if 2*delta+gamma>m-1:continue
            eq+=2*delta+gamma==m-1
            color_def+=any(lab[edge(a,b)] not in (0,c) for a,b in pairs(sorted(W)))
            cut_mixed+=any(lab[edge(a,b)] not in (0,c) for a in W for b in O)
            D={b:sum(wt[edge(a,b)] for a in W if lab[edge(a,b)]) for b in O}
            A={b:sum(wt[edge(a,b)] for a in W if lab[edge(a,b)]!=c) for b in O}
            bs=[b for b in O if A[b]<D[b]]
            assert len(bs)<=1
            if not bs:
                offset+=delta+gamma;V=O;isolations+=1;removed=True;break
            x=bs[0];r=D[x]-A[x]
            assert 1<=r<m
            offset+=delta+gamma-r
            R=set(range(nextid,nextid+(1 if weighted else r)));nextid+=len(R)
            for a,b in pairs(sorted(R)):lab[edge(a,b)]=c;wt[edge(a,b)]=1
            for a in R:
                for b in O:
                    e=edge(a,b);lab[e]=c if b==x else 0
                    wt[e]=r if weighted and b==x else BIG if weighted else 1
            V=O|R;merges+=1;removed=True;break
        if not removed:break
    return sorted(V),lab,wt,offset,isolations,merges,eq,color_def,cut_mixed
def main():
    rng=random.Random(20261230)
    counts=[0]*9
    def test(n,ls,ws,weighted):
        V=list(range(n));ps=list(pairs(V));lab=dict(zip(ps,ls));wt=dict(zip(ps,ws))
        q=opt(V,lab,wt,3)
        R,l,w,h,a,b,e,f,g=reduce_two(V,lab,wt,weighted)
        qq=opt(R,l,w,3)
        assert q==h+qq, (V,ls,ws,weighted,q,h,qq,R)
        assert len(R)<=2*qq
        counts[0]+=1;counts[1]+=weighted;counts[2]+=len(R)<n;counts[3]+=a;counts[4]+=b;counts[5]+=e;counts[6]+=f;counts[7]+=g
        counts[8]+=weighted and b>0
    for n in range(1,5):
        m=n*(n-1)//2
        for ls in product(range(3),repeat=m):test(n,ls,[1]*m,False)
    for _ in range(2100):
        n=rng.randrange(4,9);ps=list(pairs(range(n)));m=len(ps);weighted=rng.random()<.55
        ls=[rng.randrange(4) for _ in ps];ws=[rng.randrange(1,9) if weighted else 1 for e in ps]
        if rng.random()<.75:
            d=dict(zip(ps,ls));w=dict(zip(ps,ws))
            s=rng.randrange(2,n);W=set(range(s));O=set(range(n))-W;c=rng.randrange(1,4)
            for a,b in ps:
                if a in W and b in W:d[a,b]=c
                elif (a in W)!=(b in W):d[a,b]=0
            # Pure v=0. Create random internal defect and sparse cross, often beneficial.
            I=[e for e in ps if e[0] in W and e[1] in W and e[0]!=0]
            if I and rng.random()<.35:
                e=rng.choice(I);d[e]=rng.choice([z for z in range(4) if z!=c]);w[e]=1
            if O:
                x=rng.choice(sorted(O));cand=[a for a in W if a!=0]
                for a in rng.sample(cand,rng.randrange(1,len(cand)+1)):
                    e=edge(a,x);d[e]=rng.choice([c,c,c,(c%3)+1]);w[e]=1
                if weighted:
                    for a in W-{0}:w[edge(a,x)]=1
                    w[edge(0,x)]=1
            ls=[d[e] for e in ps];ws=[w[e] for e in ps]
        test(n,ls,ws,weighted)
    print("exact CCC instances:",counts[0],"weighted cases:",counts[1],"strict reductions:",counts[2])
    print("isolated neighborhood rules:",counts[3],"replacement rules:",counts[4],"boundary equalities:",counts[5])
    print("wrong-color internal deficiency rules:",counts[6],"mixed-color boundary rules:",counts[7],"weighted replacement cases:",counts[8])
if __name__=='__main__':main()

"""Independent reverse test using full occurrence classes in finite hosts.
Run Python 3.10+ with assertions enabled.
"""
from collections import Counter,defaultdict
from fractions import Fraction as Q
from itertools import combinations,permutations
from math import comb,factorial as fac


def subsets(X):
    for k in range(len(X)+1):
        yield from combinations(X,k)


def ff(n,s):
    return fac(n)//fac(n-s)


def cut(word,S,F):
    out=[]
    gap=False
    for i in word:
        if i in S:
            if gap or not out:
                out.append([])
                gap=False
            out[-1].append(i)
        elif i in F:
            gap=True
    return tuple(tuple(group) for group in out)


def template(X,maps,order):
    F=set(X)
    for Y in maps:
        F.intersection_update(i for i,j in zip(X,Y) if i==j)
    S=set(X)
    for Y in maps:
        S.update(Y)
    S-=F
    u=len(S)
    name=dict(zip(sorted(S),range(u)))
    def rename(runs):
        return tuple(tuple(name[i] for i in run) for run in runs)
    T=(tuple(name[i] for i in X if i in S),
       rename(cut(sorted(S|F),S,F)),rename(cut(order,S,F)))
    return T,u-len(T[1])-len(T[2]),S


def collect():
    types={}
    totals=Counter()
    for n in range(1,6):
        labels=tuple(range(n))
        bylayer=Counter()
        for pi in permutations(labels):
            order=sorted(labels,key=pi.__getitem__)
            grouped=defaultdict(list)
            for X in subsets(labels):
                key=(len(X),tuple(pi[i]<pi[j] for i,j in combinations(X,2)))
                grouped[key].append(X)
            for G in grouped.values():
                for X in G:
                    totals["masks"]+=1
                    k=len(X)
                    full,d,moving=template(X,G,order)
                    assert d>=0 and len(moving)<=2*(d+len(G).bit_length()-1)
                    # Count every planted active set S, not only the full one.
                    for active in subsets(labels):
                        totals["candidate placements"]+=1
                        S=set(active)
                        local=[Y for Y in G if all((x==y) or (x in S and y in S)
                                                    for x,y in zip(X,Y))]
                        T,d0,used=template(X,local,order)
                        if used!=S:
                            continue
                        totals["retained placements"]+=1
                        bylayer[k,T]+=1
                        u=len(S)
                        assert d0>=0 and u<=2*(d0+len(local).bit_length()-1)
                        if len(local)==len(G):
                            assert T==full and S==moving
                        if d0==1 and u in (3,4):
                            b=u-len(T[0])
                            h1=sum(sum(x!=y for x,y in zip(X,Y))==1 for Y in local)
                            data=(u,b,len(local),h1)
                            assert types.setdefault(T,data)==data
                        for Y in G:
                            if any((x in S)!=(y in S) for x,y in zip(X,Y)):
                                totals["crossing extensions"]+=1
                                assert template(X,local+[Y],order)[1]>=d0+1
        for (k,T),freq in bylayer.items():
            a,v,w=map(len,T)
            u=sum(map(len,T[1]))
            b=u-a
            f=k-a
            target=Q(ff(k,a)*ff(n-k,b)*fac(f)**2*comb(f+1,v)*comb(f+1,w),
                     fac(f+u)**2)
            assert Q(freq,fac(n)*comb(n,k))==target
            totals["exact planting frequencies"]+=1
    table=Counter()
    for T,key in types.items():
        table[key]+=Q(1,fac(len(T[1]))*fac(len(T[2])))
    assert table=={(3,2,3,2):18,(3,1,3,1):4,(3,1,3,2):2,
                   (4,2,3,1):16,(4,2,3,2):8,(4,2,4,2):32}
    for k,v in sorted(totals.items()):
        print(k,v)
    print("distinct exceptional templates",len(types))
    for key,val in sorted(table.items()):
        print(key,val)
    return table


def test(table,p):
    # Finite-product derivative of the exact separated count at 1/n=0.
    q=1-p
    x=q/p
    def logdef(s):
        # H_s = ff(k,s)*ff(l,s)/s! *
        #       (2^s*ff(k-s+1,s)/ff(k+s,2s))^2.
        return sum(i/p+i/q+2*(i+s-1)/p for i in range(s)) + sum(
                       2*(s-i)/p for i in range(2*s))
    B=logdef(1)
    A=(logdef(2)-2*B)/2
    assert all(logdef(s)==A*s*(s-1)+B*s for s in range(20))
    rate=4*x
    sq=A*rate**2
    lin=B*rate
    D=Counter({1:lin-sq,2:2*sq-lin,4:-sq})
    for (_,b,m,h),weight in table.items():
        coef=weight*x**b/p
        D[m]+=coef
        D[1]+=(h-1)*coef
        D[2]-=h*coef
    assert sum(D.values())==0
    assert D=={1:(2*x+2*x*x)/p,2:-20*x*x/p,3:(6*x+42*x*x)/p,4:-(8*x+24*x*x)/p}
    assert sum(v/b for b,v in D.items())==2*q/p**2
    D[1]+=8*q/p**3-4*q/p**2
    D[2]+=4*q/p**2-16*q/p**3
    D[4]+=8*q/p**3
    assert sum(D.values())==0
    assert sum(v/b for b,v in D.items())==2*q/p**3
    if p==Q(1,2):
        assert D=={1:32,2:-96,3:96,4:-32}
        print("fair Bernoulli correction",*sorted(D.items()))


if __name__=="__main__":
    assert __debug__
    tbl=collect()
    for i in range(1,50):
        test(tbl,Q(i,50))
    print("rational parameter tests",49)

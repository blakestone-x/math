"""Finite structural diagnostics for the induced-edge transfer.
No geometric realizability or theorem by enumeration is assumed.
"""
from itertools import product,combinations
from collections import Counter
from functools import lru_cache


def words(k):
    return [''.join(v) for j in range(k+1) for v in product('XY',repeat=j)]


def graph(sig,out):
    h=len(sig)
    rows=[[] for _ in range(2*h)]
    edges=[]
    blocks=[]
    hidden=set()
    slim=[]
    for j,w in enumerate(sig):
        u=len(edges)
        A,B=rows[j],rows[j+h]
        a=b=0
        for c in ' '+w:
            if c=='X':a+=1
            if c=='Y':b+=1
            if len(A)==a:A.append((j,0,a))
            if len(B)==b:B.append((j,1,b))
            edges.append((A[-1],B[-1]))
        blocks.append((u,len(edges)-1))
        for i in range(1,len(w)):
            if w[i-1]==w[i]:
                hidden.add(edges[u+i][int(w[i]=='Y')])
        slim.append(1+sum(i==0 or c!=w[i-1] for i,c in enumerate(w)))
    active=sum(rows,[])
    keep=[v for v in active if v not in hidden]
    assert len(keep)==h+sum(slim)
    E=len(edges)
    adj={v:{v} for v in active}
    for x,y in edges:
        adj[x].add(y)
        adj[y].add(x)
    bad=[]
    for x,y in edges:
        nb=adj[x]|adj[y]
        bad.append(sum(1<<j for j,(a,b) in enumerate(edges) if a in nb or b in nb))
    @lru_cache(None)
    def best(S):
        if not S:return 0
        j=(S&-S).bit_length()-1
        return max(best(S^(1<<j)),(1<<j)|best(S&~bad[j]),key=int.bit_count)
    allbits=(1<<E)-1
    rho=best(allbits).bit_count()
    if h==3:assert (rho>=4)==(max(slim)>=4)
    assert rho==sum(best((1<<(v+1))-(1<<u)).bit_count() for u,v in blocks)
    for (u,v),t in zip(blocks,slim):
        r=best((1<<(v+1))-(1<<u)).bit_count()
        assert (t<=3)==(r==1)
        assert t<=3*r and (t==1 or 2*r<=t)
        for i in {u,v}:
            assert all(bad[p]&(1<<q) for p,q in combinations(
                [z for z in range(E) if bad[i]&(1<<z)],2))
    if rho<4:return
    out['diagrams',h]+=1
    if any(c in s for s in sig for c in ('XX','YY')):out['hidden',h]+=1
    if h==1:assert slim[0]>=8

    def force(indices):
        rem=allbits
        ans=0
        for i in set(indices):
            assert rem&(1<<i)
            rem&=~bad[i]
            ans|=1<<i
        ans|=best(rem)
        assert ans.bit_count()==rho
        return {v for j,e in enumerate(edges) if ans&(1<<j) for v in e}

    tables=[]
    for j,(a,b) in enumerate(blocks):
        tables.append(force([blocks[j-1][1],a]))
        if slim[j]<=2:
            i,k=blocks[j-1][1],blocks[(j+1)%h][0]
            assert h>=2 and i!=k
            if h==2:assert slim[1-j]>=6
            for m in {a,b}:
                force([i,m,k])
                out['joint',h]+=1

    def between(A,x,y):
        n=len(A);a=A.index(x);b=A.index(y)
        return (A+A)[a+1:b+(n if b<a else 0)]
    def apart(x,y):
        return x!=y and bool(between(keep,x,y)) and bool(between(keep,y,x))
    def checkM(V):
        for x,y in edges:
            assert all(sum(v in V for v in between(active,a,b))>=rho-1
                       for a,b in ((x,y),(y,x)))
        for i,x in enumerate(keep):
            for step in (1,2):
                y=keep[(i+step)%len(keep)]
                count=sum(v in V for v in between(active,x,y))
                assert count < rho-1-int(x in V and y in V)-int(step==1)
        for x in active:
            ns=adj[x]-{x}
            if len(ns)>=2:
                for a,b in combinations(ns,2):
                    count=min(sum(v in V for v in between(active,u,w))
                              for u,w in ((a,b),(b,a)))
                    assert count < rho-2-int(a in V and b in V)
    checkM(tables[0])

    for r in range(2*h):
        # See each jump from both rows and both directions.
        T,P=rows[r-1][-1],rows[r][0]
        Tp,U=rows[(r+h-1)%(2*h)][-1],rows[(r+h)%(2*h)][0]
        assert apart(T,U) and apart(P,Tp)
        for t,p,a,u,inc in ((T,P,Tp,U,1),(P,T,U,Tp,-1)):
            if len(adj[p])!=2 or len(adj[u])<=2:continue
            V=tables[(r%h)]
            assert {t,p,a,u}<=V
            b=keep[::inc]
            x=b.index(p)
            assert b[x-1]==t
            Q,R=(b+b)[x+1:x+3]
            assert u in adj[Q] and apart(Q,a) and apart(Q,t)
            load=sum(v in V for v in between(active[::inc],t,R))
            assert load<rho-1-int(t in V and R in V)
            assert len({t,p,Q,R,a,u})==6
            out['terminal',h]+=1
            if h==1:
                out['parallel' if len(adj[t])==2 else 'opposed',h]+=1
    best.cache_clear()


def run():
    out=Counter()
    for sizes in ((13,),(6,5),(4,3,2)):
        for sig in product(*(words(s) for s in sizes)):
            out['tested',len(sig)]+=1
            graph(sig,out)
    for h in (1,2,3):
        for label in ('tested','diagrams','hidden','terminal','joint','parallel','opposed'):
            if out[label,h]:print(h,label,out[label,h])


if __name__=='__main__':run()

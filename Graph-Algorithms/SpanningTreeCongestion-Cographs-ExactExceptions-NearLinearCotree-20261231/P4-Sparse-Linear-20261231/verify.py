"""Generate reduced cotrees by unordered child multisets. Output for exact.cpp."""
import sys
from collections import Counter
from itertools import combinations
from solve import solve,best_quasi,example,special
import baseline
import cotree
from solve import matching

def shapes(N):
    # A leaf is (). Subtrees on m leaves are indexed by (m, index).
    L=[[],[()]]
    def choose(left,first):
        if not left:
            yield ()
            return
        for m in range(first[0],min(left,len(L)-1)+1):
            for i in range(first[1] if m==first[0] else 0,len(L[m])):
                for rest in choose(left-m,(m,i)):
                    yield (L[m][i],)+rest
    for n in range(2,N+1): L.append(list(choose(n,(1,0))))
    return L

def graph(shape):
    g=[]
    def visit(t,join):
        start=len(g)
        if not t: g.append(set())
        for child in t:
            split=len(g)
            visit(child,not join)
            if join:
                for x in range(start,split):
                    for y in range(split,len(g)):
                        g[x].add(y)
                        g[y].add(x)
    visit(shape,True)
    return g

def loads(g,T):
    # Route original edges one at a time, without invoking the cut formula.
    n=len(g)
    h=[[] for _ in g]
    assert len(T)==n-1
    for i,(x,y) in enumerate(T):
        assert x in g[y] and y in g[x]
        h[x].append((y,i))
        h[y].append((x,i))
    counts=[0]*len(T)
    for x in range(n):
        paths={x:()}
        q=[x]
        for y in q:
            for z,e in h[y]:
                if z not in paths:
                    q.append(z)
                    paths[z]=paths[y]+(e,)
        if len(paths)!=n: return None
        for y in g[x]:
            if y>x:
                for e in paths[y]: counts[e]+=1
    return counts

def quasi(n,T):
    h=[set() for _ in range(n)]
    for x,y in T: h[x].add(y);h[y].add(x)
    for r in range(n):
        if all(len(h[x])<=2 for x in range(n) if x!=r):
            if len({r}|h[r]|set().union(*(h[x] for x in h[r])))==n: return True
    return False

def six():
    g=example()
    E=[(x,y) for x in range(6) for y in g[x] if x<y]
    data=Counter()
    for T in combinations(E,5):
        c=loads(g,T)
        if c is not None: data[max(c),quasi(6,T)]+=1
    assert sum(data.values())==128 and min(k for k,q in data)==4
    assert min(k for k,q in data if q)==5
    print('six vertices (load, quasi-star):',sorted(data.items()),file=sys.stderr)
    T=[(0,1),(0,4),(0,5),(2,3),(2,4)]
    assert loads(g,T)==[3,4,4,3,4]

if __name__=='__main__':
    six()
    L=shapes(int(sys.argv[1]))
    print('n graphs special strict_gap maximum_gap',file=sys.stderr)
    thresholds=0
    decisions=0
    for n in range(int(sys.argv[2]) if len(sys.argv)>2 else 1,len(L)):
        cases=hits=gap=0
        for t in L[n]:
            g=graph(t)
            assert len(g)==n
            k,T=solve(g)
            assert baseline.solve(g)[0]==k
            newk,newT=cotree.optimum(t)
            assert newk==k
            loads_new=loads(g,newT)
            assert loads_new is not None and max(loads_new,default=0)==k
            root,degree=cotree.prepare(t)
            assert degree==list(map(len,g))
            checks=range(max(degree),2*n+1) if n<=9 else sorted({max(degree),max(k-1,max(degree)),max(k,max(degree))})
            for a in checks:
                cs=cotree.centers(root,degree,a)
                assert sorted(cs)==[r for r in range(n) if matching(g,r,a) is not None],(t,a)
                thresholds+=1
                decisions+=n
            c=loads(g,T)
            assert c is not None and max(c,default=0)==k
            if special(g):
                cases+=1
                b,Q=best_quasi(g)
                assert baseline.best_quasi(g)[0]==b
                assert quasi(n,Q) and max(loads(g,Q))==b>=k
                (u,v),_=special(g)
                assert b-k==min(len(g[x])-2 for x in range(n) if x not in (u,v))
                hits+=b>k
                gap=max(gap,b-k)
            else:
                assert quasi(n,T)
            print(n,k,*(sum(1<<y for y in a) for a in g))
        print(n,len(L[n]),cases,hits,gap,file=sys.stderr)
    print("thresholds",thresholds,"center decisions",decisions,file=sys.stderr)

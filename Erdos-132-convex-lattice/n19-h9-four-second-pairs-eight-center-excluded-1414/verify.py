"""A necessary subgraph of the minimum pairs, with metric path cutoffs."""
import sys
from collections import Counter
from fractions import Fraction as F
from itertools import combinations, combinations_with_replacement

H=range(9)
C=set(range(8))
T=8
Y=range(9,18)
J0={(0,7)}|{(i,i+1) for i in range(7)}
sidesY={(9,17)}|{(j,j+1) for j in range(9,17)}
edges=list(combinations(H,2))

def pair(i,j):return min(i,j),max(i,j)
def word(*v):return ''.join(map(str,v))
def show(E):return ''.join(word(*k) for k in sorted(E)) or '-'

def scalar():
    def coslow(x):return 1-x*x/2+x**4/24-x**6/720
    d=F('1.143')
    assert coslow(F('.5055'))>1/d
    assert coslow(F('.3555'))>(d+1)/(2*d)
    assert F('1.011')+3*F('.711')>F(22,7)
    for d,w,k in [(F('1.143'),F('.163'),7),(F('1.18'),F('.21'),5)]:
        assert d*d-1 < w*w+F('1.732')*w
        assert d>k*w and 1>(k-1)*w
    d=F('1.14')
    assert coslow(F('.5'))>1/d
    assert 3+2*(d-1)/d>F(22,7)
    assert 1-F('.21')**2/4>1/F('1.01')**2
    assert d>8*F('1.01')*(d-1) and 1>7*F('1.01')*(d-1)

def graphs(G,tail):
    N=[{u+v-i for u,v in G if i in (u,v)} for i in H]
    if all(N[i] for i in C):
        if all(x==T for i in H for x in sorted(N[i],key=lambda v:(v-i)%9)[1:-1]):
            yield set(G),N
    for k,(i,j) in enumerate(tail):
        if len((N[i]|{j})&C)>2 or len((N[j]|{i})&C)>2:continue
        after=[(u,v) for u,v in tail[k+1:]
               if {u,v}&{i,j} or (i<u<j)!=(i<v<j)]
        yield from graphs(G+((i,j),),after)

def sparse_four(G):
    for L in combinations(sorted(G),4):
        V={x for e in L for x in e}
        if len(V)==8 and sum(i in V and j in V for i,j in G)<=7:return True
    return False

def subsets(xs):
    for k in range(len(xs)+1):yield from combinations(sorted(xs),k)

def paths(E,d,neighbors):
    # Distances in number of edges must be >=d for D, >=d-1 for spokes.
    g=[0]*18
    for a,b in E:
        g[a]|=1<<b
        g[b]|=1<<a
    for i,dia,unit in neighbors:
        seen=layer=1<<i
        for t in range(1,d):
            out=0
            while layer:
                bit=layer&-layer
                out|=g[bit.bit_length()-1]
                layer-=bit
            layer=out&~seen
            if not layer:break
            if layer&dia or (t<d-1 and layer&unit):return False
            seen|=layer
    return True

def layouts(N,gap):
    for a,b in combinations_with_replacement(sorted(C),2):
        irregular={a,b,*gap}
        sites=[]
        for i in sorted(C):
            e=pair(i,(i+1)%8)
            if i==a:sites.append({i})
            if i==b:sites.append({i})
            if e!=gap:sites.append(set(e))
        assert len(sites)==9
        adj={i:pair(j,9+(j-8)%9) for j in Y
             for i in sites[j-9]&sites[(j-8)%9] if i not in irregular}
        assert set(adj)==C-irregular and len(set(adj.values()))==len(adj)
        neighbors=[(i,sum(1<<v for v in N[i]),sum(1<<j for j in Y if i in sites[j-9]))
                   for i in H]
        yield a,b,sites,adj,neighbors

def ledger(G,N,B,gap,stats):
    X={i for i in B if tuple(sorted(N[i]&C))!=gap}
    if not X:return
    A={i for i in H if N[i]}
    inactive=not N[T]
    stats['rows',inactive]+=1
    end={i for i in C if not N[i]<=B}
    share={pair(i,j) for i,j in combinations(sorted(A),2)
           if j not in N[i] and all(x in N[y] for x in N[i] for y in N[j])}
    hinges=[(i,j) for i,j in edges if j-i in (1,8) and N[i]==N[j] and len(N[i])==1]
    generic=8 if sparse_four(G) else 6
    credit=3 if inactive else 0
    table=list(layouts(N,gap))
    for M in subsets(hinges):
        d=generic
        if inactive and len(M)==2:
            assert len(G)==5 and len(B)==2 and all(len(N[i])==1 for i in C-B)
            assert all(tuple(sorted(N[i])) in M for i in B)
            d=9
        low={i for i in X if tuple(sorted(N[i]&C)) in M}
        eligible=(A-B)|(low or B)
        allowed={i:{c for c in C if c!=i and pair(i,c) not in M
                    and all(c in N[i] or c in N[v] for v in N[i])}
                 for i in eligible}
        for a,b,sites,adj,neighbors in table:
            stats['layouts',d]+=1
            options=[]
            for i in sorted(eligible):
                W=[j for j in Y if sites[j-9]<=allowed[i]
                   and (i not in X or sites[j-9]==N[i]&C)]
                if W:options.append((i,W))
            options.sort(key=lambda t:len(t[1]))
            def assign(t,L,lost):
                upper=len(M)+len(L)+len(options)-t+9-len(lost)+credit+3+bool(share)
                if upper<20:return
                if t==len(options):
                    yield L,lost
                    return
                i,W=options[t]
                yield from assign(t+1,L,lost)
                more=lost|(N[i]&X&set(adj)) if i in B else lost
                for j in W:
                    if any(v==j and pair(u,i) not in share for u,v in L):continue
                    yield from assign(t+1,L+[(i,j)],more)
            for L,lost in assign(0,[],end&set(adj)):
                available=A-X-{i for i,j in L}
                bonus=[e for e in sorted(share) if set(e)<=available]
                order=sorted(sidesY-{adj[i] for i in lost})
                need=20-len(M)-len(L)-credit-3-bool(bonus)
                for k in range(max(0,need),len(order)+1):
                    for R in combinations(order,k):
                        E=list(M)+L+list(R)
                        stats['path trials',d]+=1
                        if not paths(E,d,neighbors):continue
                        yield M,a,b,L,R

def main():
    scalar()
    stats=Counter()
    rows=Counter()
    for G,N in graphs((),edges):
        B={i for i in H if len(N[i]&C)==2}
        if not B:continue
        assert not G&J0 and all(tuple(sorted(N[i]&C)) in J0 for i in B)
        for gap in sorted(J0):
            for M,a,b,L,R in ledger(G,N,B,gap,stats):
                assert not N[T] and not M and len(L)==8 and len(R)==6
                assert all(sum(len(N[i])==2 for i in n)==1 for n in N[:8])
                for i,j in G:
                    if i not in B or j not in B:continue
                    u,=N[i]-{j}
                    v,=N[j]-{i}
                    assert dict(L)[u]==dict(L)[v]
                rows[show(G),word(*gap)]+=1
                if '--ledger' in sys.argv:
                    print(show(G),word(*gap),word(a,b),L,R)
    for k in sorted(stats):print(*k,stats[k])
    for (g,h),n in sorted(rows.items()):print(g,h,n)
    print('two paths with shared end neighbors',sum(rows.values()))
    assert len(rows)==8 and set(rows.values())=={3}
if __name__=='__main__':main()

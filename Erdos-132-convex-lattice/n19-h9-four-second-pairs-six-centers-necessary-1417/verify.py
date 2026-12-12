"""A necessary subgraph of the minimum pairs, with metric path cutoffs."""
import sys
from collections import Counter
from itertools import combinations, combinations_with_replacement

H=range(9)
C=set(H)
J0={(0,8)}|{(i,i+1) for i in range(8)}
edges=list(combinations(H,2))

def pair(i,j):return min(i,j),max(i,j)
def word(*v):return ''.join(map(str,v))
def show(E):return ''.join(word(*k) for k in sorted(E)) or '-'

def graphs(G,tail):
    N=[{u+v-i for u,v in G if i in (u,v)} for i in H]
    if all(N[i] for i in C):
        if all(sorted(G)<=sorted(pair((i*t+p)%9,(j*t+p)%9) for i,j in G) for p in H for t in (-1,1)):
            yield set(G),N
    for k,(i,j) in enumerate(tail):
        if len(N[i])>=2 or len(N[j])>=2:continue
        after=[(u,v) for u,v in tail[k+1:]
               if {u,v}&{i,j} or (i<u<j)!=(i<v<j)]
        yield from graphs(G+((i,j),),after)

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

def layouts(N,gaps,y,singles):
    Y=range(9,9+y)
    for ab in combinations_with_replacement(H,singles):
        irregular=set(ab)|{i for g in gaps for i in g}
        sites=[]
        for i in H:
            e=pair(i,(i+1)%9)
            for _ in range(ab.count(i)):sites.append({i})
            if e not in gaps:sites.append(set(e))
        assert len(sites)==y
        adj={i:pair(j,9+(j-8)%y) for j in Y
             for i in sites[j-9]&sites[(j-8)%y] if i not in irregular}
        assert set(adj)==C-irregular and len(set(adj.values()))==len(adj)
        neighbors=[(i,sum(1<<v for v in N[i]),sum(1<<j for j in Y if i in sites[j-9]))
                   for i in H]
        yield ab,sites,adj,neighbors

def ledger(G,N,B,gaps,stats,y):
    Y=range(9,9+y)
    sidesY={pair(j,9+(j-8)%y) for j in Y}
    t=10-y
    X={i for i in B if tuple(sorted(N[i])) not in gaps}
    if not X:return
    stats['rows']+=1
    end={i for i in C if not N[i]<=B}
    share={pair(i,j) for i,j in combinations(H,2)
           if j not in N[i] and all(x in N[v] for x in N[i] for v in N[j])}
    hinges=[(i,j) for i,j in edges if j-i in (1,8) and N[i]==N[j] and len(N[i])==1]
    credit=3*t+t*(t-1)//2
    table=list(layouts(N,gaps,y,y-9+len(gaps)))
    for M in subsets(hinges):
        low={i for i in X if tuple(sorted(N[i])) in M}
        eligible=(C-B)|(low or B)
        allowed={i:{c for c in C if c!=i and pair(i,c) not in M
                    and all(c in N[i] or c in N[v] for v in N[i])}
                 for i in eligible}
        for ab,sites,adj,neighbors in table:
            stats['layouts']+=1
            options=[]
            for i in sorted(eligible):
                W=[j for j in Y if sites[j-9]<=allowed[i]
                   and (i not in X or sites[j-9]==N[i])]
                if W:options.append((i,W))
            options.sort(key=lambda t:len(t[1]))
            def assign(idx,L,lost):
                upper=len(M)+len(L)+len(options)-idx+y-len(lost)+credit+t
                if upper<20:return
                if idx==len(options):
                    yield L,lost
                    return
                i,W=options[idx]
                yield from assign(idx+1,L,lost)
                more=lost|(N[i]&X&set(adj)) if i in B else lost
                for j in W:
                    if any(v==j and pair(u,i) not in share for u,v in L):continue
                    yield from assign(idx+1,L+[(i,j)],more)
            for L,lost in assign(0,[],end&set(adj)):
                available=C-X-{i for i,j in L}
                bonus=[e for e in sorted(share) if set(e)<=available]
                order=sorted(sidesY-{adj[i] for i in lost})
                need=20-len(M)-len(L)-credit-bool(bonus)-(t==2 and any(not set(u)&set(v) for u,v in combinations(bonus,2)))
                for k in range(max(0,need),len(order)+1):
                    for R in combinations(order,k):
                        E=list(M)+L+list(R)
                        stats['path trials']+=1
                        if not paths(E,6,neighbors):continue
                        yield M,ab,L,R

def hull(v):return set(combinations(sorted(v),2))
def ordered(v,s):
    u=[s*(i-v[0])%9 for i in v]
    return u==sorted(u) and len(u)==len(set(u))

def diagonal(e,f,G,need):
    if set(e)&set(f):return True
    a,b,c,d=sorted(e+f)
    diag={(a,c),(b,d)}
    return e in diag or len(diag&G)>=need

def marks(G,N):
    cand=[e for e in edges if e not in G and all(diagonal(e,f,G,2) for f in G)]
    for four in combinations(cand,4):
        if not all(diagonal(e,f,G,1) for e,f in combinations(four,2)):continue
        M=set(four)
        for i in H:
            hits={sum(e)-i for e in M if i in e}
            L=sorted(hits|N[i],key=lambda j:(j-i)%9)
            if any(j in hits for j in L[1:-1]):break
        else:yield M

def tests(G,M,J):
    for s in (1,-1):
        for B in H:
            A,P,U=((B+s*t)%9 for t in (-1,1,2))
            for F in H:
                Q=(F+s)%9
                D={pair(B,F),pair(P,Q)}
                if not D<=G or pair(B,Q) not in M:continue
                v=(A,B,P,F,Q)
                h=hull(v)
                single={pair(B,Q)}
                full=single|{pair(P,F)}
                if ordered(v,s) and h&G==D and {pair(A,B),pair(B,P),pair(F,Q)}<=J:
                    E,R=(F-s)%9,(Q+s)%9
                    if h&M in (single,single|{pair(A,F)}):
                        for i,j in ((P,U),(F,E)):
                            if j not in v and pair(i,j) in J:
                                yield 'single',word(*v),word(i,j)
                    if h&M in (full,full|{pair(A,F)}):
                        for i,j in ((A,(A-s)%9),(P,U),(F,E),(Q,R)):
                            if j not in v and pair(i,j) in J:
                                yield 'opposed',word(*v),word(i,j)
                if not full<=M:continue
                v=(B,P,F,Q,A,U)
                h=hull(v)
                if ordered((A,B,P,U,F,Q),s) and h&G==D and h&M in (full,full|{pair(A,F)},full|{pair(U,Q)}):
                    if {pair(A,B),pair(B,P),pair(P,U)}<=J:
                        for i,j in ((A,(A-s)%9),(U,(U+s)%9)):
                            if j not in v and pair(i,j) in J:
                                yield 'joint',word(*v),word(i,j)
                if pair(F,Q) not in J:continue
                R,V=(Q+s)%9,(Q+2*s)%9
                for X in H:
                    if not ordered((B,P,X,F,Q),s):continue
                    v=(B,P,F,Q,X)
                    h=hull(v)
                    if h&G!=D|{pair(B,X)} or h&M!=full:continue
                    if pair(B,P) in J:
                        for i,j in ((P,U),(Q,R)):
                            if j not in v and pair(i,j) in J:
                                yield ('armP' if i==P else 'armQ'),word(*v),word(i,j)
                    if not ordered((B,P,X,F,Q,R),s) or V in v:continue
                    h=hull(v+(R,))
                    if h&G==D|{pair(B,X)} and h&M in (full,full|{pair(R,P)}):
                        if {pair(Q,R),pair(R,V)}<=J:yield 'wing',word(*v,R),word(R,V)

def pack(G,N):
    return any(len(U:={x for e in E for x in e})==8 and all(len(N[i]&U)==1 for i in U)
               for E in combinations(G,4))

def cases():
    order=('single','joint','armQ','armP','wing','opposed')
    stats=Counter()
    for G,N in graphs((),edges):
        F={tuple(sorted(n)) for n in N if len(n)==2}
        if len(F)>2:continue
        assert show(G)=='0405162738' and F=={(4,5)}
        for gap in combinations(sorted(J0-F),2-len(F)):
            J=J0-F-set(gap)
            for M in marks(G,N):
                choices=list(tests(G,M,J))
                assert choices
                w=min(choices,key=lambda t:order.index(t[0]))
                if w[0]=='opposed':assert pack(G,N)
                stats[w[0]]+=1
                if '--ledger' in sys.argv:print(show(G),show(J0-J),show(M),*w)
    print('seven retained junctions',sum(stats.values()),sorted(stats.items()))
    assert sum(stats.values())==560

def main():
    cases()
    for y,holes in ((9,2),(9,1),(9,0),(8,1)):
        stats=Counter()
        for G,N in graphs((),edges):
            B={i for i in H if len(N[i])==2}
            assert B
            assert not G&J0 and all(tuple(sorted(N[i])) in J0 for i in B)
            for gaps in combinations(sorted(J0),holes):
                for M,ab,L,R in ledger(G,N,B,gaps,stats,y):
                    stats['survivors']+=1
                    print('last case',show(G),show(gaps),word(*ab),show(M),L,R)
                    assert show(G)=='030415162728' and show(M)=='345678'
                    assert y==9 and len(R)==9 and len(L)==5
                    assert any(u in dict(L) and v in dict(L) for u,v in G)
        print('s t j',y+9-holes,10-y,9-holes,'rows layouts trials survivors',
              *(stats[x] for x in ['rows','layouts','path trials','survivors']))
        assert stats['survivors']==int((y,holes)==(9,2))
if __name__=='__main__':main()

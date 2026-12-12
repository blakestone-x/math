"""Minimum assignments with one unsupported site, eight centers and five junctions."""
from collections import Counter
from itertools import combinations, combinations_with_replacement
import sys
from functools import lru_cache

H=range(9)
C=set(range(8))
T=8
Y=range(9,18)
sides={(9,17)}|{(v,v+1) for v in range(9,17)}
J0={(0,7)}|{(i,i+1) for i in range(7)}
pairs=list(combinations(H,2))

def pair(i,j):return min(i,j),max(i,j)
def show(E):return ''.join(str(i)+str(j) for i,j in sorted(E)) or '-'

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

def subsets(pool,start=0):
    for n in range(max(start,0),len(pool)+1):
        yield from combinations(sorted(pool),n)

def packed(G):
    for k,limit in ((3,3),(4,7)):
        for edges in combinations(G,k):
            ends={v for edge in edges for v in edge}
            if len(ends)==2*k and sum(a in ends and b in ends for a,b in G)<=limit:return True
    return False

@lru_cache(None)
def layout(gaps,abc):
    entries=[]
    for i in sorted(C):
        for _ in range(abc.count(i)):entries.append({i})
        ij=pair(i,(i+1)%8)
        if ij not in gaps:entries.append(set(ij))
    if set().union(*entries)!=C:return None,None
    S=dict(zip(Y,entries))
    assert len(S)==9
    touch={e:S[e[0]]&S[e[1]] for e in sides}
    cuts=[e for e,d in touch.items() if not d]
    assert len(cuts)==3
    for a,b in cuts:
        gg,=[g for g in gaps if set(g)<=S[a]|S[b]]
        touch[(a,b)]=set(gg)
    on={i:{e for e in sides if i in touch[e]} for i in C}
    assert all(len(on[i])==1+abc.count(i) for i in C)
    return S,on

def mixed(options,need,L):
    if len(L)+len(options)<need:return
    if not options:
        yield L
        return
    i,targets=options[0]
    yield from mixed(options[1:],need,L)
    for j in targets:
        if j not in L.values():yield from mixed(options[1:],need,{**L,i:j})

def paths(E,d,neighbors):
    # Distances in number of edges must be >=d for D, >=d-1 for spokes.
    g=[0]*19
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


edges=pairs
def word(*v):return ''.join(map(str,v))
def hull(v):return set(combinations(sorted(v),2))
def ordered(v,s):
    u=[s*(i-v[0])%9 for i in v]
    return u==sorted(u) and len(u)==len(set(u))

def diagonal(e,f,G,need):
    if set(e)&set(f):return True
    a,b,c,d=sorted(e+f)
    diag={(a,c),(b,d)}
    return e in diag or len(diag&G)>=need

def marks(G,N,J):
    cand=[e for e in edges if e not in G and all(diagonal(e,f,G,2) for f in G)]
    for markset in (a for k in range(6,11) for a in combinations(cand,k)):
        if not all(diagonal(e,f,G,1) for e,f in combinations(markset,2)):continue
        M=set(markset)
        for i in H:
            hits={sum(e)-i for e in M if i in e}
            L=sorted(hits|N[i],key=lambda j:(j-i)%9)
            if any(j!=T and j in hits for j in L[1:-1]):break
            if not N[i] and len(hits)>=2 and tuple(sorted(hits)) not in J0-J:break
            if N[i]=={T} and hits and not any(hits<=set(e) for e in J0-J):break
        else:yield M

def tests(G,M,J):
    for s in (1,-1):
        for B in range(8):
            A,P,U=((B+s*t)%8 for t in (-1,1,2))
            for F in H:
                Qs=[(F+s)%9]
                if F!=T and (F+s)%8 not in Qs:Qs.append((F+s)%8)
                for Q in Qs:
                    D={pair(B,F),pair(P,Q)}
                    if not D<=G or pair(B,Q) not in M:continue
                    v=(A,B,P,F,Q)
                    h=hull(v)
                    single={pair(B,Q)}
                    full=single|{pair(P,F)}
                    if ordered(v,s) and h&G==D and {pair(A,B),pair(B,P),pair(F,Q)}<=J:
                        E,R=(F-s)%8,(Q+s)%8
                        if h&M in (single,single|{pair(A,F)}):
                            for i,j in ((P,U),(F,E)):
                                if j not in v and pair(i,j) in J:
                                    yield 'single',word(*v),word(i,j)
                        if h&M in (full,full|{pair(A,F)}):
                            for i,j in ((A,(A-s)%8),(P,U),(F,E),(Q,R)):
                                if j not in v and pair(i,j) in J:
                                    yield 'opposed',word(*v),word(i,j)
                    v=(B,P,U,F,Q)
                    h=hull(v)
                    E=(F-s)%8
                    if ordered(v,s) and h&G==D and h&M in (single,single|{pair(U,Q)}):
                        if E not in v and {pair(B,P),pair(P,U),pair(F,Q),pair(E,F)}<=J:
                            yield 'flip',word(*v),word(E,F)
                    if not full<=M:continue
                    v=(B,P,F,Q,A,U)
                    h=hull(v)
                    if ordered((A,B,P,U,F,Q),s) and h&G==D and h&M in (full,full|{pair(A,F)},full|{pair(U,Q)}):
                        if {pair(A,B),pair(B,P),pair(P,U)}<=J:
                            for i,j in ((A,(A-s)%8),(U,(U+s)%8)):
                                if j not in v and pair(i,j) in J:
                                    yield 'joint',word(*v),word(i,j)
                    if pair(F,Q) not in J:continue
                    R,V=(Q+s)%8,(Q+2*s)%8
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
    # T itself may be B or P in the wing chart.
    for s in (1,-1):
        for B in H:
            P=(B+s)%9
            if T not in (B,P):continue
            for F in C:
                Q,R,V=((F+s*t)%8 for t in (1,2,3))
                if not {pair(F,Q),pair(Q,R),pair(R,V)}<=J:continue
                for X in H:
                    v=(B,P,F,Q,X,R)
                    if not ordered((B,P,X,F,Q,R),s) or V in v:continue
                    h=hull(v)
                    full={pair(B,Q),pair(P,F)}
                    if h&G=={pair(B,F),pair(P,Q),pair(B,X)} and h&M in (full,full|{pair(R,P)}):
                        yield 'wing',word(*v),word(R,V)

def chains(N,path):
    if len(path)==5:
        yield path
        return
    if len(path)>1:
        follow=N[path[-1]]-set(path)
    elif len(path)==1:
        follow=N[path[0]]
    else:
        follow=C
    for v in sorted(follow):
        yield from chains(N,path+(v,))


@lru_cache(None)
def marking(diameters,gaps):
    G=set(diameters)
    N=[{sum(e)-i for e in G if i in e} for i in H]
    J=J0-set(gaps)
    rows=[]
    for U in marks(G,N,J):
        JJ=J
        prefix=''
        if not N[8] and sum(8 in e for e in U)==2:
            extra=tuple(sorted(sum(e)-8 for e in U if 8 in e))
            assert extra in gaps
            JJ=J|{extra}
            prefix='extra-'
        w=next((w for w in tests(G,U,JJ)
                if w[0] in ('single','armP','armQ','flip','wing')
                and not (prefix and '8' in ''.join(w[1:]))),None)
        rows.append((U,(prefix+w[0],*w[1:]) if w else None))
    return rows


def turns(N,U,S,L):
    pivots={i for i in L if len(N[i])==2}
    doubles={i for i in pivots if len(S[L[i]])==2}
    def rows(P):
        for i,j in combinations(sorted(P),2):
            if j in N[i]:
                a,=N[i]-{j}
                b,=N[j]-{i}
                yield (a,i,j,b)
    for a,i,j,b in rows(doubles):
        if pair(a,b) not in U:continue
        for x,k,l,y in rows(pivots):
            if k not in doubles or l not in doubles or pair(x,y) not in U:
                return 'turn',word(a,i,j,b),word(x,k,l,y)

def extend(N,S,J,U,M,L,R,d):
    E=list(M)+list(L.items())+list(R)
    neighbors=[(i,sum(1<<v for v in N[i]),
                sum(1<<j for j in Y if i in S[j])+
                sum(1<<(sum(e)-i) for e in U if i in e)) for i in H]
    if not paths(E,d,neighbors):return 'marked-path',
    if N[T]:return
    # A rhombus at a hinge forces every mixed pivot's flank into M.
    bar=any(len(N[i])==2 and tuple(sorted(N[i])) not in M for i in L)
    def rh(L1,R1):
        return bar and any(a in L1 and b in L1 and
            pair(L1[a],L1[b]) in R1 for a,b in M)
    if rh(L,R):return 'rhombus',
    hit={sum(e)-T for e in U if T in e}
    if not hit:return
    X={i for i in C if len(N[i])==2 and tuple(sorted(N[i])) in J}
    reason=0
    for a,b in sorted(sides-set(R)):
        if not hit<=S[a]|S[b]:continue
        if len(hit)==2 and S[a]&S[b]:continue
        reason=max(reason,1)
        for u in [None]+sorted(C-X-set(L)):
            if u!=None and not hit<=N[u]:continue
            for yy in subsets((a,b)):
                tt=[(T,t) for t in yy]+([] if u==None else [(T,u)])
                if len(tt)+len(E)<17:continue
                reason=max(reason,2)
                if not paths(E+tt,d,neighbors):continue
                reason=max(reason,3)
                if u!=None and rh({**L,u:T},set(R)|{(T,j) for j in yy}):continue
                return
    return ('position','too-few','path-T','rhombus-T')[reason],

def finish(G,N,U,M,S,L,R):
    for i in sorted(L):
        if tuple(sorted(S[L[i]])) not in M:continue
        for a,q in (tuple(sorted(S[L[i]])),tuple(sorted(S[L[i]],reverse=True))):
            for j,b in sorted(G|{(b,j) for j,b in G}):
                v=(i,j,q,a,b)
                if not any(ordered(v,sig) for sig in (1,-1)):continue
                if not any(c in ({i,j},{a,b}) for c in S.values()):continue
                if G&hull(v)!={pair(i,q),pair(i,a),pair(j,b)}:continue
                if U&hull(v)!={pair(i,b),pair(j,a)}:continue
                return ('hinge' if {i,j} in S.values() else 'opposite'),word(*v)
    if not N[8]:
        for i,j in R:
            if (i in L.values() and j in L.values() and
                len(S[i])==len(S[j])==2 and S[i]&S[j]):
                return 'share',i,j
        w=turns(N,U,S,L)
        if w:return w
        for v in chains(N,()):
            if not all(i in L and len(S[L[i]])==2 for i in v[1:4]):continue
            if pair(v[0],v[3]) not in U and pair(v[1],v[4]) not in U:continue
            for i in sorted(L):
                if len(S[L[i]])!=2:continue
                for y in Y:
                    if pair(L[i],y) in R and S[L[i]]&S[y]:
                        return 'rank',word(*v),i,y
    raise AssertionError((G,U,M,S,L,R))

def run():
    totals=Counter()
    final=Counter()
    for G,N in graphs((),pairs):
        A={i for i in H if N[i]}
        B={i for i in H if len(N[i]&C)==2}
        
        active=T in A
        flag='active' if active else 'inactive'
        def inc(tag):totals[flag,tag]+=1
        inc('graphs')
        small=packed(G)
        assert not G&J0
        flank={i:tuple(sorted(N[i]&C)) for i in B}
        assert set(flank.values())<=J0 and len(set(flank.values()))==len(B)
        hinges={e for e in pairs if e[1]-e[0] in (1,8)
                and N[e[0]]==N[e[1]] and len(N[e[0]])==1}
        for g in combinations(sorted(J0),3):
            X={i for i in B if flank[i] not in g}

            inc('gaps')
            for abc in combinations_with_replacement(sorted(C),4):
                S,on=layout(g,abc)
                if S is None:continue
                for M in subsets(hinges):
                    inc('layouts')
                    bound=17 if active else 14
                    low={i for i in X if flank[i] in M}
                    options=[]
                    for i in sorted(A):
                        if i in B and low and i not in low:continue
                        targets=[j for j in Y if S[j]<=N[i]
                                 and (i not in X or S[j]==N[i]&C)]
                        if targets:options.append((i,targets))
                    for L in mixed(options,bound-len(M)-9,{}):
                        ordinary=set(L)&B
                        charge=set()
                        for i in C:
                            loose=N[i]-B
                            turning=i in X and N[i]&ordinary
                            if i not in abc and (loose or turning):charge.add(i)
                            if abc.count(i)==1 and i in X and (len(loose)>=2 or
                                                loose&C and N[i]&ordinary&C):charge.add(i)
                        for R in subsets(sides,bound-len(M)-len(L)):
                            inc('trials')
                            loss=sides-set(R)
                            if any(not on[i]&loss for i in charge):continue
                            inc('span')
                            if any(len(N[i])==2 and flank[i] in M and
                                   all(u not in g[0]+g[1]+g[2] and u not in abc and not on[u]&loss for u in N[i])
                                   for i in ordinary&X):continue
                            inc('ends')
                            assert small
                            neighbors=[(i,sum(1<<v for v in N[i]),sum(1<<j for j in Y if i in S[j])) for i in H]
                            E=list(M)+list(L.items())+list(R)
                            d=8 if low else 7
                            inc('d'+str(d))
                            if not paths(E,d,neighbors):continue
                            inc('paths'+str(d))
                            if not active and len(E)==14:
                                found=False
                                for U in sorted(A-X-set(L)):
                                    for F in sorted(loss):
                                        if not any(S[j]<=N[U] for j in F):continue
                                        if not paths(E+[(T,U),(T,F[0]),(T,F[1])],d,neighbors):continue
                                        found=True
                                if not found:continue
                            inc(str(len(E)))
                            for U,w in marking(tuple(sorted(G)),g):
                                result=w or extend(N,S,J0-set(g),U,M,L,R,d) or finish(G,N,U,M,S,L,R)
                                final[result[0]]+=1
                                inc('marked')
                                if '--ledger' in sys.argv:
                                    print(flag,show(G),show(g),abc,show(U),show(M),sorted(L.items()),R,d,*result)
    for flag in ('active','inactive'):
        print(flag,sorted((k,v) for (f,k),v in totals.items() if f==flag))
    print('assignments',sum(final.values()),sorted(final.items()))
if __name__=='__main__':run()

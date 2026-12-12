"""Minimum assignments with three unsupported sites, eight centers and seven junctions."""
from collections import Counter
from itertools import combinations
import sys

H=range(9)
C=set(range(8))
T=8
Y=range(9,16)
sides={(9,15)}|{(v,v+1) for v in range(9,15)}
J0={(0,7)}|{(i,i+1) for i in range(7)}
pairs=list(combinations(H,2))

def pair(i,j):return min(i,j),max(i,j)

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

def layout(gap):
    entries=[]
    for i in sorted(C):
        ij=pair(i,(i+1)%8)
        if ij!=gap:entries.append(set(ij))
    S=dict(zip(Y,entries))
    assert len(S)==7 and set().union(*entries)==C
    touch={e:S[e[0]]&S[e[1]] for e in sides}
    cuts=[e for e,d in touch.items() if not d]
    assert len(cuts)==1
    (a,b),=cuts
    assert set(gap)<=S[a]|S[b]
    touch[cuts[0]]=set(gap)
    on={i:{e for e in sides if i in touch[e]} for i in C}
    assert all(len(on[i])==1 for i in C)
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

edges=pairs
def word(*v):return ''.join(map(str,v))
def show(E):return ''.join(word(*k) for k in sorted(E)) or '-'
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

def paths(N,path):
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
        yield from paths(N,path+(v,))

def handle(G,N,g,S,L,R):
    J=J0-{g}
    for U in marks(G,N,J):
        found=False
        for w in tests(G,U,J):
            if w[0] not in ('single','armP','armQ','wing','flip'):continue
            yield U,w
            found=True
            break
        if found:continue
        if not N[8] and sum(8 in e for e in U)==2:
            assert {sum(e)-8 for e in U if 8 in e}==set(g)
            for w in tests(G,U,J0):
                if w[0] not in ('single','armP','flip') or '8' in ''.join(w[1:]):continue
                yield U,('extra-'+w[0],*w[1:])
                found=True
                break
        if found:continue
        if not N[8]:
            for v in paths(N,()):
                if not set(v[1:4])<=set(L):continue
                if pair(v[0],v[3]) not in U and pair(v[1],v[4]) not in U:continue
                z=next(((i,y) for i in v[1:4] for y in Y
                        if pair(L[i],y) in R and S[L[i]]&S[y]),None)
                if z:
                    yield U,('rank',word(*v),*z)
                    found=True
                    break
        if not found:yield U,('open',)


def run():
    totals=Counter()
    for G,N in graphs((),pairs):
        A={i for i in H if N[i]}
        B={i for i in H if len(N[i]&C)==2}
        if not B:continue
        active=T in A
        flag='active' if active else 'inactive'
        def inc(tag):totals[flag,tag]+=1
        inc('graphs')
        assert packed(G)
        assert not G&J0
        flank={i:tuple(sorted(N[i]&C)) for i in B}
        assert set(flank.values())<=J0 and len(set(flank.values()))==len(B)
        hinges={e for e in pairs if e[1]-e[0] in (1,8)
                and N[e[0]]==N[e[1]] and len(N[e[0]])==1}
        for g in sorted(J0):
            X={i for i in B if flank[i]!=g}
            if not X:continue
            inc('gaps')
            S,on=layout(g)
            for M in subsets(hinges):
                inc('layouts')
                bound=10 if active else 8
                low={i for i in X if flank[i] in M}
                options=[]
                for i in sorted(X):
                    if low and i not in low:continue
                    targets=[j for j in Y if S[j]==N[i]&C]
                    assert len(targets)==1
                    options.append((i,targets))
                for L in mixed(options,bound-len(M)-7,{}):
                    charge={i for i in C if N[i]-B or (i in X and N[i]&set(L))}
                    for R in subsets(sides,bound-len(M)-len(L)):
                        inc('trials')
                        loss=sides-set(R)
                        if any(not on[i]&loss for i in charge):continue
                        inc('span')
                        for U,w in handle(G,N,g,S,L,R):
                            assert w[0]!='open',(G,g,L,R,U)
                            inc(w[0])
                            if '--ledger' in sys.argv:
                                print(flag,show(G),show([g]),show(U),show(M),sorted(L.items()),sorted(R),*w)
    for flag in ('active','inactive'):
        print(flag,sorted((k,v) for (f,k),v in totals.items() if f==flag))

if __name__=='__main__':run()

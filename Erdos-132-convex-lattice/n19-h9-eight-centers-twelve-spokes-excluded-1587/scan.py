"""Twelve spokes, four unsupported, T is a real junction."""
from collections import Counter
from itertools import combinations
import sys

H=range(9)
C=set(range(8))
T=8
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
    for markset in (a for k in range(8,11) for a in combinations(cand,k)):
        if not all(diagonal(e,f,G,1) for e,f in combinations(markset,2)):continue
        M=set(markset)
        for i in H:
            hits={sum(e)-i for e in M if i in e}
            L=sorted(hits|N[i],key=lambda j:(j-i)%9)
            if any(j!=T and j in hits for j in L[1:-1]):break
            if not N[i] and len(hits)>=2 and tuple(sorted(hits)) not in J0-J:break
            if N[i]=={T} and hits and not any(hits<=set(e) for e in J0-J):break
        else:yield M


def certificate(G,N,M,S,L,U):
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
    return None

def components(G):
    pool=set(C)
    out=[]
    while pool:
        u={min(pool)}
        while True:
            w=u|{j for e in G if u.intersection(e) for j in e}
            if u==w:break
            u=w
        assert sum(set(e)<=u for e in G)==len(u)-1
        pool-=u
        out.append(len(u))
    return tuple(sorted(out))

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
                    v=(B,P,U,F,Q)
                    h=hull(v)
                    E=(F-s)%8
                    if ordered(v,s) and h&G==D and h&M in (single,single|{pair(U,Q)}):
                        if E not in v and {pair(B,P),pair(P,U),pair(F,Q),pair(E,F)}<=J:
                            yield 'flip',word(*v),word(E,F)
                    if not full<=M:continue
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

def finish(G,N,U,M,S,L,R):
    z=certificate(G,N,M,S,L,U)
    if z:return z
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
                for y in S:
                    if pair(L[i],y) in R and S[L[i]]&S[y]:
                        return 'rank',word(*v),i,y
    J={tuple(sorted(d)) for d in S.values() if len(d)==2}
    for w in tests(G,U,J):
        if w[0] in ('single','armP','armQ','flip','wing') and '8' not in ''.join(w[1:]):
            return w
    return ('open',)


def pathcase(G,N,U):
    p=[min(i for i in C if len(N[i])==1)]
    while N[p[-1]]-set(p):
        j,=N[p[-1]]-set(p)
        p.append(j)
    assert len(p)==8
    std=(7,3,0,4,1,5,2,6)
    need={pair(p[i],p[i+k]) for k in (3,6) for i in range(8-k)}
    W={e for e in U if T not in e}
    assert W<=need and len(W)>=6
    if W==need:return ('regular',word(*p))
    k,i=next((k,i) for k in (3,6) for i in range(8-k) if pair(p[i],p[i+k]) not in W)
    if 2*i>7-k:
        p.reverse();i=7-k-i
    assert any(all(p[j]==(s*std[j]+b)%8 for j in C) for b in C for s in (-1,1))
    assert (k==3 and i in (0,1,2)) or (k==6 and i==0)
    return 'chart'+str(i if k==3 else 3),word(*p)

def run():
 c=Counter()
 for G,N in graphs((),pairs):
    if N[T]:continue
    c['graphs']+=1
    assert components(G)==(8,) or len(G)<7
    hinges=[e for e in pairs if e[1]-e[0] in (1,8) and N[e[0]]==N[e[1]] and len(N[e[0]])==1]
    B={i for i in C if len(N[i])==2}
    f={i:tuple(sorted(N[i])) for i in B}
    for U in marks(G,N,set()):
        hit={sum(e)-8 for e in U if 8 in e}
        if len(hit)!=2:continue
        c['marks']+=1
        if len(G)==7:
            w=pathcase(G,N,U)
            c[w[0]]+=1
            if '--ledger' in sys.argv:print(show(G),show(U),*w)
            continue
        for gap in sorted(J0):
            J=J0-{gap}
            if tuple(sorted(hit)) not in J or hit&set(gap):continue
            c['layout']+=1
            v=[pair(i,(i+1)%8) for i in range(8) if pair(i,(i+1)%8)!=gap]
            S={9+i:set(e) for i,e in enumerate(v)}
            X={i for i in B if f[i] in J}
            sides={(9,15)}|{(i,i+1) for i in range(9,15)}
            touched={e:(S[e[0]]&S[e[1]]) or set(gap) for e in sides}
            assert sorted(i for a in touched.values() for i in a)==sorted(C)
            for M in subsets(hinges):
              low={i for i in X if f[i] in M}
              for sources in subsets(low or X):
                L={i:9+v.index(f[i]) for i in sources}
                charge={i for i in C if N[i]-B or i in X and N[i]&set(sources)}
                good=[e for e in sorted(sides) if not touched[e]&charge]
                for rr in subsets(good,5-len(M)-len(L)):
                    c['total']+=1
                    w=finish(G,N,U,M,S,L,rr)
                    assert w[0]!='open',(G,U,S,M,L,rr)
                    c[w[0]]+=1
                    if '--ledger' in sys.argv:
                        print(show(G),show(U),show([gap]),show(M),sorted(L.items()),rr,*w)
 print(sorted(c.items()))

run()

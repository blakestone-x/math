"""At least six marks, eight centers and four occupied junctions."""
import sys
from itertools import combinations
from collections import Counter
H,C,T=range(9),range(8),8
edges=list(combinations(H,2))
J0={(0,7)}|{(i,i+1) for i in range(7)}
def pair(i,j):
    return min(i,j),max(i,j)
def cross(e,f):
    a,b=e
    c,d=f
    return a<c<b<d or c<a<d<b

def diameter_graphs(G,tail):
    N=[{a+b-i for a,b in G if i in (a,b)} for i in H]
    if all(N[i] for i in C):
        if all(x==T for i in H for x in
               sorted(N[i],key=lambda j:(j-i)%9)[1:-1]):
            yield set(G),N
    for k,e in enumerate(tail):
        a,b=e
        if len((N[a]|{b})-{T})>2 or len((N[b]|{a})-{T})>2:continue
        later=[f for f in tail[k+1:] if set(e)&set(f) or cross(e,f)]
        yield from diameter_graphs(G+[e],later)

def diagonal(e,f,G,need):
    if set(e)&set(f):return True
    a,b,c,d=sorted(e+f)
    diag={(a,c),(b,d)}
    return e in diag or len(diag&G)>=need

def word(*v):return ''.join(map(str,v))
def witness(G,M,J):
    n=8
    for edge in sorted(M):
        for B,Q in (edge,edge[::-1]):
            if T in edge:continue
            for s in (1,-1):
                A,P,F=(B-s)%n,(B+s)%n,(Q-s)%n
                vertices=(A,B,P,F,Q)
                if len(set(vertices))!=5:continue
                ordered=[((v-A)*s)%n for v in vertices]
                if sorted(ordered)!=ordered:continue
                hh={pair(i,j) for i,j in combinations(vertices,2)}
                if hh&G!={pair(B,F),pair(P,Q)}:continue
                if hh&M not in ({pair(B,Q)},{pair(B,Q),pair(A,F)}):continue
                if not {pair(A,B),pair(B,P),pair(F,Q)}<=J:continue
                for K,L in ((P,(P+s)%n),(F,(F-s)%n)):
                    if L in vertices or pair(K,L) not in J:continue
                    return 'single',word(*vertices),word(K,L)
    for B in C:
        for F in C:
            P,Q=(B+1)%n,(F+1)%n
            corners=(B,P,F,Q)
            S,U,E,R=(B-1)%n,(P+1)%n,(F-1)%n,(Q+1)%n
            if len(set(corners+(S,U)))!=6 or E in corners or R in corners or E==R:continue
            hh={pair(i,j) for i,j in combinations(corners,2)}
            if hh&G!={pair(B,F),pair(P,Q)} or hh&M!={pair(B,Q),pair(P,F)}:continue
            if not {pair(S,B),pair(B,P),pair(P,U)}<=J:continue
            if len({pair(E,F),pair(F,Q),pair(Q,R)}&J)<2:continue
            for k in (S,U):
                if k not in (E,R) and all(pair(k,i) not in G|M for i in corners):
                    return 'full',word(B,P,F,Q),word(k)
    return ('open',)

def qmarks(G):
    cand=[e for e in edges if e not in G and all(diagonal(e,f,G,2) for f in G)]
    for markset in (a for k in range(6,11) for a in combinations(cand,k)):
        if not all(diagonal(e,f,G,1) for e,f in combinations(markset,2)):continue
        M=set(markset)
        for i in H:
            L=sorted((sum(e)-i for e in G|M if i in e),key=lambda j:(j-i)%9)
            if any(j!=T and pair(i,j) in M for j in L[1:-1]):break
        else:yield M
def rows():
    for G,N in diameter_graphs([],edges):
        flanks={tuple(sorted(v-{T})) for v in N if len(v-{T})==2}
        if len(flanks)>4:continue
        M0=list(qmarks(G))
        for gaps in combinations(sorted(J0-flanks),4-len(flanks)):
            J=J0-flanks-set(gaps)
            for M in M0:
                if not N[T]:
                    hits={sum(e)-T for e in M if T in e}
                    if len(hits)>=2 and tuple(sorted(hits)) not in J0-J:continue
                yield G,N,J,M

def at(G,M,J):
    first=witness(G,M,J)
    if first[0]!='open':return first
    for B in C:
        for s in (1,-1):
            off=lambda i:(B+s*i)%8
            A,P,U=off(-1),off(1),off(2)
            for d in range(3,6):
                E,F,Q,R=(off(i) for i in (d-1,d,d+1,d+2))
                v=(A,B,P,F,Q)
                h=set(combinations(sorted(v),2))
                e={pair(B,F),pair(P,Q)}
                base={pair(B,Q),pair(P,F)}
                if not e<=G:continue
                if h&G==e and h&M in ({pair(B,Q)},{pair(B,Q),pair(A,F)}) and {pair(A,B),pair(B,P),pair(F,Q)}<=J:
                    for i,j in ((A,off(-2)),(Q,R)):
                        if j not in v and pair(i,j) in J:return 'side',word(*v),word(i,j)
                if base<=M:
                    sel=(B,P,F,Q,A,U)
                    h=set(combinations(sorted(sel),2))
                    if h&G==e and h&M in (base,base|{pair(A,F)},base|{pair(U,Q)}) and {pair(A,B),pair(B,P),pair(P,U)}<=J:
                        for i,j in ((A,off(-2)),(U,off(3))):
                            if j not in sel and pair(i,j) in J:return 'joint',word(*sel),word(i,j)
                    for X in H:
                        sel=(B,P,F,Q,X)
                        if len(set(sel))!=5 or not (s*(P-B))%9<(s*(X-B))%9<(s*(F-B))%9:continue
                        h=set(combinations(sorted(sel),2))
                        if h&G!=e|{pair(B,X)} or h&M!=base or pair(F,Q) not in J:continue
                        if pair(B,P) in J:
                            for k,l,lbl in ((Q,R,'armQ'),(P,U,'armP')):
                                if l not in sel and pair(k,l) in J:return lbl,word(*sel),word(k,l)
                        V=off(d+3)
                        if R not in sel and V not in sel and pair(Q,R) in J and pair(R,V) in J:
                            h=set(combinations(sorted(sel+(R,)),2))
                            if h&G==e|{pair(B,X)} and h&M in (base,base|{pair(R,P)}):return 'wing',word(*sel,R),word(R,V)
    return 'open',
def regular(G,M,J):
    for B in C:
        for s in (1,-1):
            off=lambda i:(B+s*i)%8
            A,P,U=off(-1),off(1),off(2)
            for d in range(3,6):
                E,F,Q,R=(off(i) for i in (d-1,d,d+1,d+2))
                v=(A,B,P,F,Q)
                h=set(combinations(sorted(v),2))
                e={pair(B,F),pair(P,Q)}
                base={pair(B,Q),pair(P,F)}
                if (h&G==e and h&M in (base,base|{pair(A,F)}) and {pair(A,B),pair(B,P)}<=J):
                    if pair(F,Q) in J:
                        for i,j in ((A,off(-2)),(P,U),(F,E),(Q,R)):
                            if j not in v and pair(i,j) in J:yield 'opposed',word(*v),word(i,j)
                    elif E not in v and pair(E,F) in J:
                        if R not in v and pair(Q,R) in J:yield 'gapQ',word(*v),word(E,F),word(Q,R)
                        if U not in v and pair(P,U) in J:yield 'gapP',word(*v),word(E,F),word(P,U)
                v=(B,P,U,F,Q)
                h=set(combinations(sorted(v),2))
                base={pair(B,Q)}
                if (h&G==e and h&M in (base,base|{pair(U,Q)}) and E not in v and {pair(B,P),pair(P,U),pair(F,Q),pair(E,F)}<=J):
                    yield 'flip',word(*v),word(E,F)

def caught(G,N,J,M):
    for i in C:
        if N[i]!={8}:continue
        hits={sum(e)-i for e in M if i in e}
        if hits and not any(hits<=set(e) for e in J0-J):return True
    return False


def show(e):
    return ''.join(word(*k) for k in sorted(e))

def profile(N):
    isolates=sum(not (v-{T}) for v in N[:8])
    pivots=sum(len(v-{T})==2 for v in N)
    return str(isolates)+str(pivots)+str(len(N[T]))

def hull(v):return set(combinations(sorted(v),2))
def ordered(v,s):
    u=[s*(i-v[0])%9 for i in v]
    return u==sorted(u) and len(u)==len(set(u))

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

def pack(G,N):
    return any(len(U:={x for e in E for x in e})==8 and all(len(N[i]&U)==1 for i in U)
               for E in combinations(G,4))

def finish(G,M,J):
    for s in (1,-1):
        for B in range(9):
            P=(B+s)%9
            for F in range(9):
                Q=(F+s)%9
                if not ordered((B,P,F,Q),s):continue
                D={pair(B,F),pair(P,Q)}
                base={pair(B,Q),pair(P,F)}
                if not D<=G or not base<=M:continue
                if 8 in (B,P):
                    S=(Q+s)%8
                    R=(S+s)%8
                    for V in range(9):
                        v=(B,P,F,Q,V,S)
                        if not ordered((B,P,V,F,Q,S),s) or R in v:continue
                        h=hull(v)
                        if h&G!=D|{pair(B,V)} or h&M not in (base,base|{pair(S,P)}):continue
                        if {pair(F,Q),pair(Q,S),pair(S,R)}<=J:
                            yield 'wing',word(*v),word(S,R)
                    continue
                A,U=(B-s)%8,(P+s)%8
                v=(B,P,F,Q,A,U)
                if ordered((A,B,P,U,F,Q),s):
                    h=hull(v)
                    if h&G==D and h&M in (base,base|{pair(A,F)},base|{pair(U,Q)}) and {pair(A,B),pair(B,P),pair(P,U)}<=J:
                        for i,j in ((A,(A-s)%8),(U,(U+s)%8)):
                            if j not in v and pair(i,j) in J:yield 'joint',word(*v),word(i,j)
                v=(B,P,F,Q,A)
                if not ordered((A,B,P,F,Q),s):continue
                h=hull(v)
                if h&G!=D or h&M not in (base,base|{pair(A,F)}):continue
                if not {pair(A,B),pair(B,P)}<=J:continue
                if Q==8 and U not in v and pair(P,U) in J:
                    for E in range(8):
                        if E not in v and pair(F,E) in J:
                            yield 'gapP',word(*v),word(F,E),word(P,U)
                for K in (F,Q):
                    E=(K-s)%8
                    if K==8 or E in v or pair(E,K) not in J:continue
                    g=hull(v+(E,))
                    if K==F and g&G in (D,D|{pair(E,A)}) and g&M==h&M:
                        yield 'leg',word(*v),word(E,K)
                    if K==Q and F==8 and g&G==D|{pair(E,A)} and g&M==base|{pair(A,F)}:
                        yield 'mirror',word(*v),word(E,K)
    for s in (1,-1):
        for B in range(8):
            P=(B+s)%8
            for F in range(8):
                Q=(F+s)%8
                if not {pair(B,P),pair(F,Q)}<=J:continue
                for lab,U,K,L in (('front',(B-s)%8,B,F),('flip',(P+s)%8,P,Q)):
                    if not ordered((U,B,P,F,Q) if lab=='front' else (B,P,U,F,Q),s):continue
                    v=(B,P,F,Q,U)
                    h=hull(v)
                    if h&G!={pair(B,F),pair(P,Q)}:continue
                    if h&M not in ({pair(B,Q)},{pair(B,Q),pair(U,L)}):continue
                    if pair(U,K) in J:yield lab,word(*v),word(U,K)

def sparse(G):
    return any(len(U:={x for e in E for x in e})==8 and sum(i in U and j in U for i,j in G)<=5
               for E in combinations(G,4))

def extra(G,M,J):
    for s in (-1,1):
        for B in C:
            A,P,U=((B+s*k)%8 for k in (-1,1,2))
            if pair(B,P) not in J:continue
            for F in H:
                for Q in H:
                    if not ordered((A,B,P,F,Q),s):continue
                    D={pair(B,F),pair(P,Q)}
                    baseM={pair(B,Q),pair(P,F)}
                    if not D<=G or not baseM<=M:continue
                    v=(A,B,P,F,Q);h=hull(v)
                    if h&G!=D or h&M not in (baseM,baseM|{pair(A,F)}) or pair(A,B) not in J:continue
                    if pair(F,Q) in J:
                        yield 'short',word(*v)
                    if pair(F,Q) not in J:
                        def auto(f):
                            return f in C and all(set(q)-{f}<=set(C)-set(v) for q in J if f in q)
                        if auto(F) and auto(Q):yield 'autoQ',word(*v)
                        if auto(F) and U not in v and pair(P,U) in J:yield 'autoP',word(*v)
                        for E in C:
                            if E not in v and pair(E,F) in J and (F-s)%8==E:
                                h6=hull(v+(E,))
                                if h6&G==D|{pair(A,E)} and h6&M==h&M:yield 'legD',word(*v,E)
                                if h6&G in (D,D|{pair(A,E)}) and h6&M==h&M:yield 'leg',word(*v,E)

def broad(G):
    for k,lim in [(3,3),(4,7)]:
        for es in combinations(G,k):
            V={v for e in es for v in e}
            if len(V)==2*k and sum(a in V and b in V for a,b in G)<=lim:return True
    return False

def choose(G,N,J,M):
    if caught(G,N,J,M):return 'vacancy',
    if not N[T]:
        hits=tuple(sorted(sum(e)-T for e in M if T in e))
        if len(hits)==2:
            assert hits in J0-J
            if any(n==set(hits) for n in N):return 'flank',
            J=J|{hits}
    w=at(G,M,J)
    if w[0]!='open':return w
    packed=pack(G,N)
    path=sorted(map(len,N))==[1]*8+[2]
    matching=all(len(n-{T})==1 for n in N[:8])
    for w in tests(G,M,J):
        if w[0]!='opposed' or packed:return w
    for w in regular(G,M,J):
        if w[0]=='flip' or path or w[0]=='gapQ' and matching:return ('reg-'+w[0],*w[1:])
    small=sparse(G)
    end=list(finish(G,M,J))
    for w in end:
        if path or w[0] in ('wing','joint') or small and w[0] in ('front','flip'):return ('end-'+w[0],*w[1:])
    for w in extra(G,M,J):
        if path and w[0] in ('short','autoP','autoQ'):return w
        if matching and w[0]=='autoQ':return ('match-autoQ',*w[1:])
        if small and w[0]=='legD':return w
    for w in end:
        if w[0]=='mirror':return ('wide-mirror',*w[1:])
        if w[0] not in ('front','flip') or not broad(G):continue
        B,P,F,Q,K=map(int,w[1])
        O,R=(B,F) if w[0]=='flip' else (Q,P)
        for v in sorted(N[O]-set([B,P,F,Q,K])):
            if v in C:
                assert pair(v,R) not in G|M
                return ('wide-'+w[0],*w[1:],str(v))
    return ('open',)

def within(G,k,limit):
    for sub in combinations(G,k):
        V={i for e in sub for i in e}
        if len(V)==2*k and sum(i in V and j in V for i,j in G)<=limit:return True
    return False
def center_order(v,s):
    l=[s*(i-v[0])%8 for i in v]
    return l==sorted(set(l))


def pick(G,J,M):
    sparse=within(G,4,5)
    broad=within(G,4,7) or within(G,3,3)
    for B in C:
        for s in [1,-1]:
            A,P=(B-s)%8,(B+s)%8
            if pair(B,P) not in J:continue
            for F in C:
                E,Q,R=((F+k*s)%8 for k in [-1,1,2])
                v=(B,P,F,Q)
                if not center_order(v,s):continue
                baseD={pair(B,F),pair(P,Q)}
                baseM={pair(B,Q),pair(P,F)}
                if not baseD<=G or not baseM<=M:continue
                if sparse and center_order((B,P,E,F,Q,R),s) and {pair(E,F),pair(Q,R)}<=J:
                    w=(*v,E,R)
                    h=set(combinations(sorted(w),2))
                    allow={pair(B,E),pair(P,R)}
                    if not (h&M)-baseM<=allow or h&G!=baseD:continue
                    return 'opp',word(*w)
                if broad and center_order((A,B,P,F,Q),s) and {pair(A,B),pair(F,Q)}<=J:
                    for L in set(range(9))-set(v)-{A}:
                        w=(*v,A,L)
                        h=set(combinations(sorted(w),2))
                        d=baseD|{pair(B,L)}
                        ap=pair(A,P)
                        if (h&G,h&M) in [(d|{ap},baseM),(d,baseM|{ap})]:
                            return 'short',word(*w)
    return 'open',''



def augment(N,J,M):
    if not N[T]:
        hit=tuple(sorted(sum(e)-T for e in M if T in e))
        if len(hit)==2:
            assert hit in J0-J
            return J|{hit}
    return J

def trapezoids(G,J,M):
    for B in C:
        for P in C:
            if pair(B,P) not in J:continue
            for F in C:
                for Q in C:
                    if pair(F,Q) not in J:continue
                    v=B,P,F,Q
                    if len(set(v))!=4:continue
                    h=hull(v)
                    if h&G!={pair(B,F),pair(P,Q)}:continue
                    if h&M!={pair(B,Q),pair(P,F)}:continue
                    for s in (1,-1):
                        if ordered(v,s):yield v,s

def final(G,N,J,M):
    assert not J&(G|M)
    possible=[]
    for (B,P,F,Q),s in trapezoids(G,J,M):
        for E in C:
            v=(B,P,E,F,Q)
            if not ordered(v,s):continue
            if any(pair(E,c) in G|M for c in (P,F,Q)):continue
            if pair(B,E) not in G|M:continue
            assert broad(G)
            if not any(pair(E,c) in J for c in (B,P,F,Q)):
                possible.append((0 if pair(B,E) in G else 1,word(*v)))
            if pair(B,E) not in M:continue
            if pair(E,F) in J and sparse(G):
                possible.append((2,word(*v)))
            if sorted(map(len,N))!=[1]*8+[2]:continue
            for R in sorted(N[E]):
                if R not in C or R in v:continue
                if not any(pair(R,c) in G|M for c in (B,P,F,Q)):
                    possible.append((3,word(*v,R)))
    if not possible:
        assert not list(trapezoids(G,J,M))
        return ('open','-')
    i,w=min(possible)
    return ('D','unit','EF','lift')[i],w

def run():
    hist=Counter()
    marks=Counter()
    bymarks=Counter()
    last=Counter()
    profiles=Counter()
    finalmarks=Counter()
    for G,N,J,M in rows():
        bymarks[len(M)]+=1
        w=choose(G,N,J,M)
        if not N[T] and sum(T in e for e in M)==2:
            assert w[0]!='flank'
            assert '8' not in ''.join(w[1:])
        hist[w[0]]+=1
        fields=profile(N),show(G),show(J0-J),show(M)
        if w[0]=='open':
            w=pick(G,J,M)
            last[w[0]]+=1
            if w[0]=='open':
                w=final(G,N,augment(N,J,M),M)
                marks[w[0]]+=1
                if w[0]=='open':
                    profiles[profile(N)]+=1
                    finalmarks[len(M)]+=1
        if '--ledger' in sys.argv or '--open' in sys.argv and w[0]=='open':
            print(*fields,*w)
    print('marks',sorted(bymarks.items()))
    print('stage 1',sum(hist.values()),sorted(hist.items()))
    print('stage 2',sum(last.values()),sorted(last.items()))
    print('stage 3',sum(marks.values()),sorted(marks.items()))
    print('remaining',sum(profiles.values()),sorted(profiles.items()),sorted(finalmarks.items()))
    assert sum(hist.values())==58984 and hist['open']==6147 and last['open']==5504
    assert marks['open']==1790

if __name__=='__main__':run()

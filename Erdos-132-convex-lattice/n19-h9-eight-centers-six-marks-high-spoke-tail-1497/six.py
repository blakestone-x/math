"""Eight centers (0..7), T=8 sterile. Six junctions, at least six marks."""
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
        if len(flanks)>2:continue
        M0=list(qmarks(G))
        for gaps in combinations(sorted(J0-flanks),2-len(flanks)):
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

def classify(G,N,J,M):
    if caught(G,N,J,M):return 'vacancy',
    if not N[T]:
        hits=tuple(sorted(sum(e)-T for e in M if T in e))
        if len(hits)==2:
            assert hits in J0-J
            w=witness(G,M,J|{hits})
            if w[0]!='open':return ('add-'+w[0],)+w[1:]
    w=at(G,M,J)
    if w[0]!='open':return w
    w=next((v for v in regular(G,M,J) if v[0]!='gapP' or not all(len(u-{T})==1 for u in N[:8])),('open',))
    if w[0]=='flip':return w
    if all(len(v-{T})==1 for v in N[:8]):
        assert w[0] in ('opposed','gapQ')
        return ('match-'+w[0],)+w[1:]
    # The remaining uses of 1391 are in the P3+3P2 graph.
    assert profile(N) in ('111','212')
    assert sorted(map(len,N))==[1]*8+[2]
    assert w[0] in ('gapP','gapQ','opposed')
    return w

def run(ledger):
    hist=Counter()
    bysize=Counter()
    total=Counter()
    geom=set()
    slots=set()
    for G,N,J,M in rows():
        w=classify(G,N,J,M)
        bysize[len(M)]+=1
        key=profile(N)
        geom.add(show(G))
        slots.add((show(G),show(J0-J)))
        hist[key,w[0]]+=1
        total[w[0]]+=1
        if ledger or w[0]=='open':
            print(key,show(G),show(J0-J),show(M),*w)
    for key in sorted(set(a for a,b in hist)):
        t=sorted((b,n) for (a,b),n in hist.items() if a==key)
        print('profile',key,sum(n for b,n in t),t)
    print('graphs and graph-gap pairs with at least one mark list',len(geom),len(slots))
    print('marks',sorted(bysize.items()))
    print('total',sum(total.values()),sorted(total.items()))
    assert sum(total.values())==12579 and not total["open"]

if __name__=='__main__':
    import sys
    run('--ledger' in sys.argv)

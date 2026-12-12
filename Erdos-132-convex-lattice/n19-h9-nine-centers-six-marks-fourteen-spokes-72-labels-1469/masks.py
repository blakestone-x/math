"""All centers, fourteen spokes, four occupied junctions and at least six marks."""
import sys
from collections import Counter
from itertools import combinations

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
    for r in range(6,10):
     for five in combinations(cand,r):
        if not all(diagonal(e,f,G,1) for e,f in combinations(five,2)):continue
        M=set(five)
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
                if ordered(v,s) and h&G==D and {pair(A,B),pair(B,P)}<=J and h&M in (full,full|{pair(A,F)}):
                    E,R=(F-s)%9,(Q+s)%9
                    if pair(F,Q) in J: yield 'short',word(*v)
                    elif E not in v:
                        if R not in v: yield 'autoQ',word(*v)
                        if pair(E,F) in J:
                            h6=hull(v+(E,))
                            if h6&G==D|{pair(A,E)} and h6&M==h&M:
                                yield 'leg',word(*v,E)
                if ordered(v,s) and h&G==D and {pair(A,B),pair(B,P),pair(F,Q)}<=J:
                    E,R=(F-s)%9,(Q+s)%9
                    if h&M in (single,single|{pair(A,F)}):
                        yield 'front',word(*v)
                    if h&M in (full,full|{pair(A,F)}):
                        for i,j in ((A,(A-s)%9),(P,U),(F,E),(Q,R)):
                            if j not in v and pair(i,j) in J:
                                yield 'opposed',word(*v),word(i,j)
                v=(B,P,U,F,Q);h=hull(v)
                if (ordered(v,s) and h&G==D and h&M in (single,single|{pair(U,Q)})
                        and {pair(B,P),pair(P,U),pair(F,Q)}<=J):
                    yield 'flip',word(*v)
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



def sparse(G):
    return any(len(U:={x for e in E for x in e})==8 and sum(i in U and j in U for i,j in G)<=5
               for E in combinations(G,4))

def chain(G,M,J):
    for s in (-1,1):
        for B in H:
            off=lambda i:(B+s*i)%9
            P,K,A,F,Q,T=(off(i) for i in (1,2,4,5,6,7))
            v=(B,P,K,A,F,Q,T)
            h=hull(v)
            if h&G!={pair(B,F),pair(P,Q),pair(K,T),pair(B,A)}:continue
            if h&M!={pair(B,Q),pair(P,F),pair(P,T),pair(K,Q)}:continue
            if pair(F,Q) not in J:continue
            if pair(B,P) in J:yield 'chain0',word(*v)
            if pair(P,K) in J:yield 'chain1',word(*v)

def double(G,M,J):
    for s in (1,-1):
        for B in H:
            P=(B+s)%9
            for F in H:
                Q=(F+s)%9
                if not {pair(B,P),pair(F,Q)}<=J:continue
                for E in H:
                    if not ordered((B,P,E,F,Q),s):continue
                    u=(B,P,E,F,Q)
                    if any(E in k and set(k)<=set(u) for k in J):continue
                    H5=hull(u)
                    for name,G0,M0 in [('D', {pair(B,E)},set()),('unit',set(),{pair(B,E)})]:
                        if H5&G==G0|{pair(B,F),pair(P,Q)} and H5&M==M0|{pair(B,Q),pair(P,F)}:
                            yield name,word(B,P,F,Q,E)
def run():
    from fractions import Fraction as T
    def upper(x):return 1-x*x/2+x**4/24
    def lower(x):return upper(x)-x**6/720
    assert lower(T(462,1000))**2>T(4,5)
    assert (2*lower(T(325,1000))-1)**2>T(4,5)
    assert 2*T(924+650,1000)>T(22,7)
    total=Counter()
    bymarks=Counter()
    for G,N in graphs((),edges):
        flanks={tuple(sorted(n)) for n in N if len(n)==2}
        if len(flanks)>5:continue
        assert flanks<=J0
        if show(G) not in ('030415162728','040516263738'):
            assert any(len(U:={x for e in E for x in e})==8 and sum(i in U and j in U for i,j in G)<=6
                       for E in combinations(G,4))
        names='armQ armP wing joint'.split()
        if sparse(G):names.extend(('front','flip'))
        if pack(G,N):names.append('opposed')
        if show(G)=='0405162738':names.extend(('short','autoQ','chain0','chain1'))
        if sparse(G):names.append("leg")
        names.append('D')
        if show(G)=='0405162738':names.append('unit')
        local=Counter()
        for M in marks(G,N):
            for gap in combinations(sorted(J0-flanks),5-len(flanks)):
                J=J0-flanks-set(gap)
                choices=list(tests(G,M,J))+list(chain(G,M,J))+list(double(G,M,J))
                w=min([w for w in choices if w[0] in names],key=lambda t:names.index(t[0]),default=('open',))
                local[w[0]]+=1
                bymarks[len(M),w[0]=='open']+=1
                if w[0]=='open':
                    assert len(M)==6
                    assert not any({pair(b,f),pair(q,t)}<=G and {pair(b,t),pair(q,f)}<=M
                                   for b,q in J for f,t in J if len({b,q,f,t})==4)
                    assert not any({pair(b,t),pair(q,f)}<=G and {pair(b,f),pair(q,t)}<=M
                                   for b,q in J for f,t in J if len({b,q,f,t})==4)
                if w[0]=='open' or '--ledger' in sys.argv: print(show(G),show(J0-J),show(M),*w)
        print(show(G),sum(local.values()),sorted(local.items()))
        total.update(local)
    print('marks/open',sorted(bymarks.items()))
    print('total',sum(total.values()),sorted(total.items()))
if __name__=='__main__':run()

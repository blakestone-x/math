from itertools import combinations
from collections import Counter
import sys
H,C,T=range(9),set(range(8)),8
edges=list(combinations(H,2))
J0={(0,7)}|{(i,i+1) for i in range(7)}

def pair(i,j):return min(i,j),max(i,j)
def word(*v):return ''.join(map(str,v))
def show(E):return ''.join(word(*k) for k in sorted(E)) or '-'
def hull(v):return set(combinations(sorted(v),2))
def ordered(v,s):
    u=[s*(i-v[0])%9 for i in v]
    return u==sorted(u) and len(u)==len(set(u))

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

def diagonal(e,f,G,need):
    if set(e)&set(f):return True
    a,b,c,d=sorted(e+f)
    diag={(a,c),(b,d)}
    return e in diag or len(diag&G)>=need

def marks(G,N,J):
    cand=[e for e in edges if e not in G and all(diagonal(e,f,G,2) for f in G)]
    for four in combinations(cand,4):
        if not all(diagonal(e,f,G,1) for e,f in combinations(four,2)):continue
        M=set(four)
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

def pack(G,N):
    return any(len(U:={x for e in E for x in e})==8 and all(len(N[i]&U)==1 for i in U)
               for E in combinations(G,4))

def coverage(G,N,J,mode,counts):
    order=('single','joint','armQ','armP','wing','flip','opposed')
    for M in marks(G,N,J):
        choices=list(tests(G,M,J))
        assert choices,(G,N,J,M)
        w=min(choices,key=lambda t:order.index(t[0]))
        if w[0]=='opposed':assert pack(G,N)
        counts[mode,w[0]]+=1
        if '--ledger' in sys.argv:
            print(mode,show(G),show(J0-J),show(M),*w)

def narrow():
    counts=Counter()
    rows=Counter()
    for G,N in graphs((),edges):
        F={tuple(sorted(n&C)) for n in N if len(n&C)==2}
        assert F<=J0 and len(F)==sum(len(n&C)==2 for n in N)
        for gap in sorted(J0):
            if F-{gap}:continue
            rows['no-flank']+=1
            coverage(G,N,J0-{gap},'no-flank',counts)
        if not N[T] and all(sum(len(N[i])==2 for i in n)==1 for n in N[:8]):
            rows['two-P4']+=1
            coverage(G,N,J0,'two-P4',counts)
    for z in sorted(rows):
        print(z,rows[z],'rows',sum(n for (k,t),n in counts.items() if k==z),'masks',sorted((t,n) for (k,t),n in counts.items() if k==z))
narrow()

def subsets(xs):
    for k in range(len(xs)+1):
        yield from combinations(sorted(xs),k)

def triples(G,N,B):
    A={i for i in H if N[i]}
    possible=[(i,j) for i,j in edges if j-i in (1,8) and N[i]==N[j] and len(N[i])==1]
    for mset in subsets(possible):
        M=set(mset)
        low={i for i in B if tuple(sorted(N[i]&C)) in M}
        allowed={i:{c for c in C if c!=i and pair(i,c) not in M
                    and all(c in N[i] or c in N[v] for v in N[i])}
                 for i in A-B}
        double={i for i in A-B if any({j,(j+1)%8}<=allowed[i] for j in C)}
        for U in subsets(low or B):
            lost={i for i in C if not N[i]<=B or (i in B and N[i]&set(U))}
            base=len(M)+len(U)+len(double)+8-len(lost)+(0 if N[T] else 3)
            # If a nonpivot from double uses Z instead of Y it may already have
            # been credited. Restore all such choices when testing shared pairs.
            available=A-set(U)
            pairs=[(i,j) for i,j in combinations(sorted(available),2)
                   if all(x in N[y] for x in N[i] for y in N[j])]
            twice=any(not set(u)&set(v) for u,v in combinations(pairs,2))
            score=base+7+bool(pairs)+twice
            yield score,base,M,U

def ledger():
    labels=Counter()
    support=Counter()
    for G,N in graphs((),edges):
        B={i for i in H if len(N[i]&C)==2}
        if not B:continue
        assert not (G&J0)
        kind='active' if N[T] else 'inactive'
        two=not N[T] and all(sum(len(N[i])==2 for i in n)==1 for n in N[:8])
        for score,base,M,U in triples(G,N,B):
            labels[kind,score]+=1
            if score>=20:
                assert two,(G,M,U,score)
                support[show(G)]+=1
    for k in ('active','inactive'):
        bins=sorted((t,n) for (z,t),n in labels.items() if k==z)
        print(k,sum(n for t,n in bins),'scores',bins)
    print('scores at least 20',sorted(support.items()))
    assert len(support)==8
ledger()

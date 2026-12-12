"""Twelve spokes, two marks at inactive T, three unsupported sites."""
from collections import Counter
from itertools import combinations, combinations_with_replacement
import sys
from functools import lru_cache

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

def p8(G,U):
    if len(G)!=7:return
    N=[{sum(e)-i for e in G if i in e} for i in C]
    v=[min(i for i in C if len(N[i])==1)]
    while N[v[-1]]-set(v):
        j,=N[v[-1]]-set(v)
        v.append(j)
    assert len(v)==8
    if all(pair(v[i],v[i+k]) in U for k in (3,6) for i in range(8-k)):
        return "p8",word(*v)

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
    w=p8(G,U)
    if w:return w
    J={tuple(sorted(d)) for d in S.values() if len(d)==2}
    for w in tests(G,U,J):
        if w[0] in ('single','armP','armQ','flip','wing') and '8' not in ''.join(w[1:]):
            return w
    return ('open',)

@lru_cache(None)
def layout(gaps,abc):
    entries=[]
    for i in sorted(C):
        for _ in range(abc.count(i)):entries.append({i})
        ij=pair(i,(i+1)%8)
        if ij not in gaps:entries.append(set(ij))
    if set().union(*entries)!=C:return None,None
    Y=range(9,9+len(entries))
    S=dict(zip(Y,entries))
    sides={(9,Y[-1])}|{(i,i+1) for i in Y[:-1]}
    touch={e:S[e[0]]&S[e[1]] for e in sides}
    cuts=[e for e,d in touch.items() if not d]
    assert len(cuts)==len(gaps)
    for a,b in cuts:
        g,=[g for g in gaps if set(g)<=S[a]|S[b]]
        touch[(a,b)]=set(g)
    on={i:{e for e in sides if i in touch[e]} for i in C}
    assert all(len(on[i])==1+abc.count(i) for i in C)
    return S,on

def xtype(G,N,U,L,S):
 B={i for i in C if len(N[i])==2}
 X={i for i in B if i in L and len(S[L[i]])==2}
 O={i for i in B if N[i] in S.values()}
 assert X
 # Increasing angle variables and decreasing threshold variables.

 V=sorted(B)
 e=[(i,j,pair(next(iter(N[i]-{j})),next(iter(N[j]-{i}))) in U) for i,j in G if i in B and j in B]
 n=len(V);reg=list(range(2*n))
 def node(i):return V.index(i)
 def opp(i):return (i+n)%(2*n)
 T=[[0]*len(reg) for i in reg]
 def add(i,j,v):
    T[i][j]=max(T[i][j],v)
    T[opp(j)][opp(i)]=max(T[opp(j)][opp(i)],v)
 x=node(next(iter(X)))
 for i in B:
    if i in X:add(node(i),x,1);add(x,node(i),1)
    elif i in O:add(x,node(i),2)
    elif i in L:add(node(i),x,2)
 for i,j,m in e:
    if m:add(opp(node(i)),node(j),1);add(node(j),opp(node(i)),1)
    else:add(opp(node(i)),node(j),2)
 for k in reg:
    for i in reg:
        if T[i][k]:
            for j in reg:
                if T[k][j]:
                    T[i][j]=max(T[i][j],T[i][k],T[k][j])
                    if i==j and T[i][j]>1:return 'order'
 return 'open'

def chains8(N):
    v=[]
    for a in sorted(C):
        if len(N[a])!=1 or any(a in w for w in v):continue
        w=[a]
        while N[w[-1]]-set(w):
            j,=N[w[-1]]-set(w)
            w.append(j)
        v.append(w)
    assert sorted(sum(v,[]))==sorted(C)
    return sorted(v,key=len)
def classify(G,N,M,U,S,L,R):
    v=chains8(N)
    sig=lambda w:(w[1]-w[0])%8<(w[2]-w[0])%8
    W={e for e in U if 8 not in e}
    xx={i for i in L if len(S[L[i]])==2}
    assert not M and len(W)==6
    if len(v)==1:
        (a,)=v
        needed={pair(a[i],a[i+k]) for k in (3,6) for i in range(8-k)}
        assert W<=needed
        k,i=next((k,i) for k in (3,6) for i in range(8-k) if pair(a[i],a[i+k]) not in W)
        if 2*i>7-k:
            a=a[::-1]
            i=7-k-i
        if k==3:
            assert i==1 and {a[1],a[4],a[6]}<=xx
            return 'middle-turn',word(*a)
        assert k==6 and i==0
        odd={a[1],a[3],a[5]}
        even={a[2],a[4],a[6]}
        if xx&even:
            assert xx&odd or any(N[j] in S.values() for j in odd)
            return 'sixth',word(*a)
        assert odd==xx and a[7] in L
        assert pair(L[a[5]],L[a[7]]) in R
        return 'end-chord',word(*a)
    a,b=v
    if len(a)==4:
        if not sig(a):a.reverse()
        if not sig(b):b.reverse()
        if pair(a[0],b[3]) not in U:a,b=b,a
        assert xx==set(a[1:3]+b[1:3])
        assert W=={pair(a[0],a[3]),pair(b[0],b[3])}|{pair(a[i],b[j]) for i,j in enumerate((3,2,0,1))}
        return 'P44',word(*a),word(*b)
    assert len(a)==3 and len(b)==5
    if pair(a[1],b[0]) not in U:b.reverse()
    if pair(a[0],b[4]) not in U:a.reverse()
    assert sig(a)==sig(b)
    assert W=={pair(a[i],b[j]) for i,j in [(0,4),(1,0),(1,3),(2,1)]}|{pair(b[0],b[3]),pair(b[1],b[4])}
    assert {b[1],b[3]}<=xx and (a[1] in xx or b[2] in xx)
    return 'P35',word(*a),word(*b),word(*sorted(xx))

def doublecut(G,N,U,M,S,L,R):
 for i,j in combinations(sorted(L),2):
   if pair(L[i],L[j]) not in R:continue
   for a in S[L[i]]:
    for b in S[L[j]]:
     if len({i,j,a,b})<4 or a not in L or b not in L:continue
     if i not in S[L[a]] or j not in S[L[b]]:continue
     if pair(i,b) in G or pair(j,a) in G:continue
     for k in S:
        if pair(L[a],k) in R and pair(k,L[b]) in R:return 'reciprocal',i,j,a,b,k
def exposure(G,N,U,M,S,L,R):
 hit={sum(e)-8 for e in U if 8 in e};t=next(i for i in S if S[i]==hit)
 nn=[sum(e)-t for e in R if t in e]
 if len(nn)!=2 or any(j not in L.values() or not S[j]&hit for j in nn):return
 assert t not in L.values() and set.union(*(S[j]&hit for j in nn))==hit
 reach={t};X={i for i in L if len(S[L[i]])==2}
 for k in range(1,4):
    reach=reach|{i for e in R if set(e)&reach for i in e}
    for i in sorted(X):
       if L[i] in reach:return 'exposed',t,k,i

def run(q):
 c=Counter()
 assert q==2
 count=8
 sides={(9,8+count)}|{(i,i+1) for i in range(9,8+count)}
 bound=10
 for G,N in graphs((),pairs):
    if N[T]:continue
    hinges=[e for e in pairs if e[1]-e[0] in (1,8) and N[e[0]]==N[e[1]] and len(N[e[0]])==1]
    B={i for i in C if len(N[i])==2}
    f={i:tuple(sorted(N[i])) for i in B}
    um=[(U,{sum(e)-8 for e in U if 8 in e}) for U in marks(G,N,set()) if sum(8 in e for e in U)==q]
    if not um:continue

    c['graphs']+=1
    for gaps in combinations(sorted(J0),2):
        X={i for i in B if f[i] not in gaps}
        for abc in combinations_with_replacement(range(8),2):
          S,on=layout(gaps,abc)
          if not S:continue
          assert len(S)==count
          mu=[U for U,hit in um if not q or hit in S.values() and all(sum(i in s for s in S.values())>=2 for i in hit)]
          if not mu:continue
          c['layout']+=1
          for M in subsets(hinges):
            low={i for i in X if f[i] in M}
            options=[]
            for i in range(8):
              if i in B and low and i not in low:continue
              targets=[j for j in S if S[j]<=N[i] and (i not in X or S[j]==N[i])]
              if targets:options.append((i,targets))
            d=9 if low and components(G)==(2,3,3) else 8
            for L in mixed(options,bound+1-count-len(M),{}):
                c['matched']+=1
                ordinary=B&set(L)
                charge=set()
                for i in C:
                    loose=N[i]-B
                    turning=i in X and N[i]&ordinary
                    if i not in abc and (loose or turning):charge.add(i)
                    if abc.count(i)==1 and i in X and (len(loose)>=2 or loose and N[i]&ordinary):charge.add(i)
                lost=[on[i] for i in charge]
                ban={pair(L[i],L[j]) for i in L for j in L if i!=j and len(S[L[i]])==2 and S[L[i]]&S[L[j]] and (len(S[L[j]])==2 or S[L[i]]&S[L[j]]&X)}
                if any(f[i] not in M for i in ordinary):
                    ban.update(pair(L[i],L[j]) for i,j in M if i in L and j in L)
                ban&=sides
                neighbors=[(i,sum(1<<v for v in N[i]),sum(1<<j for j in S if i in S[j])) for i in C]
                for n in range(bound-len(M)-len(L),count):
                  if n==count-1 and len(L)==8:continue
                  for rr in combinations(sorted(sides-ban),n):
                    c['trials']+=1
                    loss=sides-set(rr)
                    if any(not a&loss for a in lost):continue
                    c['span']+=1
                    E=list(M)+list(L.items())+list(rr)
                    if not paths(E,d,neighbors):continue
                    c['path']+=1
                    for U in mu:
                        nb=[(i,dia,unit+sum(1<<(sum(e)-i) for e in U if i in e and T not in e)) for i,dia,unit in neighbors]
                        if not paths(E,d,nb):continue

                        c['final']+=1
                        w=finish(G,N,U,M,S,L,rr)
                        if w[0]=='open':
                            if xtype(G,N,U,L,S)!='open':w=('order',)
                            else:
                               w=doublecut(G,N,U,M,S,L,rr) or exposure(G,N,U,M,S,L,rr)
                               if not w:w=classify(G,N,M,U,S,L,rr)
                        c[w[0]]+=1
                        if '--ledger' in sys.argv or w[0].startswith('P') and '--residual' in sys.argv:
                           print(q,show(G),show(U),show(gaps),abc,show(M),sorted(L.items()),rr,d,*w)
 print(q,sorted(c.items()))
run(2)

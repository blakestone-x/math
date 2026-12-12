"""Thirteen spokes, eight centers, two unsupported sites, inactive T.
When marked T is relabeled by one of 9..17; 8 stays only in the hull masks.
"""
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
    for markset in (a for k in range(7,11) for a in combinations(cand,k)):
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

def triples(E,L,X,loss,N,S,nb):
    for u in sorted(C-X-set(L)):
        for a,b in sorted(loss):
            if not(S[a]<=N[u] or S[b]<=N[u]):continue
            if paths(E+[(T,u),(T,a),(T,b)],8,nb):return True
    return False

def run(q):
 c=Counter()
 count=8+bool(q)
 sides={(9,8+count)}|{(i,i+1) for i in range(9,8+count)}
 bound=14 if q else 11
 for G,N in graphs((),pairs):
    if N[T]:continue
    hinges=[e for e in pairs if e[1]-e[0] in (1,8) and N[e[0]]==N[e[1]] and len(N[e[0]])==1]
    B={i for i in C if len(N[i])==2}
    f={i:tuple(sorted(N[i])) for i in B}
    um=[(U,{sum(e)-8 for e in U if 8 in e}) for U in marks(G,N,set()) if sum(8 in e for e in U)==q]
    if not um:continue
    if not q:assert not hinges
    c['graphs']+=1
    for gaps in combinations(sorted(J0),3-(q==2)):
        X={i for i in B if f[i] not in gaps}
        for abc in combinations_with_replacement(range(8),3+(q==1)):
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
                        if not q and len(E)==bound and not triples(E,L,X,loss,N,S,nb):continue
                        c['final']+=1
                        w=certificate(G,N,M,S,L,U) or turns(N,U,S,L)
                        assert w is not None,(q,G,U,gaps,abc,M,L,rr)
                        c[w[0]]+=1
                        if '--ledger' in sys.argv:
                           print(q,show(G),show(U),show(gaps),abc,show(M),sorted(L.items()),rr,d,*w)
 print(q,sorted(c.items()))
for q in (0,1,2):
    if not any(str(i) in sys.argv[1:] for i in (0,1,2)) or str(q) in sys.argv[1:]:run(q)

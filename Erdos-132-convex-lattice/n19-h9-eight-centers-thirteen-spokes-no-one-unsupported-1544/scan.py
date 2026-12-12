"""Thirteen spokes, eight centers, one unsupported site, inactive T.
In the polygon T is relabeled by one of 9..18; 8 stays only in the hull masks.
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
    raise AssertionError((G,N,M,S,L,U))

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

Y=range(9,19)
sides={(9,18)}|{(v,v+1) for v in range(9,18)}
@lru_cache(None)
def make(gg,abc):
    entries=[]
    for i in sorted(C):
        for _ in range(abc.count(i)):entries.append({i})
        ij=pair(i,(i+1)%8)
        if ij not in gg:entries.append(set(ij))
    if set().union(*entries)!=C:return None,None
    S=dict(zip(Y,entries))
    assert len(S)==10
    touch={e:S[e[0]]&S[e[1]] for e in sides}
    cuts=[e for e,d in touch.items() if not d]
    assert len(cuts)==len(gg)
    for a,b in cuts:
        g,=[g for g in gg if set(g)<=S[a]|S[b]]
        touch[(a,b)]=set(g)
    on={i:{e for e in sides if i in touch[e]} for i in C}
    assert all(len(on[i])==1+abc.count(i) for i in C)
    return S,on
def run():
 c=Counter()
 for G,N in graphs((),pairs):
    if N[T]:continue
    profile=components(G)
    c[repr(profile)]+=1
    assert profile in ((2,3,3),(3,5)) or all(i%2==0 for i in profile)
    hinges=[e for e in pairs if e[1]-e[0] in (1,8) and N[e[0]]==N[e[1]] and len(N[e[0]])==1]
    if not hinges:continue
    c['graphs']+=1
    B={i for i in C if len(N[i])==2}
    assert len(B)!=2 or profile==(2,3,3)
    f={i:tuple(sorted(N[i])) for i in B}
    mark=list(marks(G,N,set()))
    assert all(any(8 in e for e in U) for U in mark)
    for q in (1,2):
      um=[(U,{sum(e)-8 for e in U if 8 in e}) for U in mark if sum(8 in e for e in U)==q]
      if not um:continue
      for gaps in combinations(sorted(J0),5-q):
        X={i for i in B if f[i] not in gaps}
        for abc in combinations_with_replacement(range(8),7-q):
          S,on=make(gaps,abc)
          if not S:continue
          mu=[U for U,hit in um if hit in S.values() and all(sum(i in s for s in S.values())>=2 for i in hit)]
          if not mu:continue
          c['layout']+=1
          for M in subsets(hinges,1):
            low={i for i in X if f[i] in M}
            options=[]
            for i in range(8):
              if i in B and low and i not in low:continue
              targets=[j for j in Y if S[j]<=N[i] and (i not in X or S[j]==N[i])]
              if targets:options.append((i,targets))
            d=9 if low and len(B)==2 else 8
            for L in mixed(options,8-len(M),{}):
                c['matched']+=1
                ordinary=B&set(L)
                charge=set()
                for i in C:
                    loose=N[i]-B
                    turning=i in X and N[i]&ordinary
                    if i not in abc and (loose or turning):charge.add(i)
                    if abc.count(i)==1 and i in X and (len(loose)>=2 or loose and N[i]&ordinary):charge.add(i)
                lost=[on[i] for i in charge]
                neighbors=[(i,sum(1<<v for v in N[i]),sum(1<<j for j in Y if i in S[j])) for i in C]
                for n in range(17-len(M)-len(L),10):
                  if n==9 and len(L)==8:continue
                  for R in combinations(sorted(sides),n):
                    c['trials']+=1
                    loss=sides-set(R)
                    if any(not a&loss for a in lost):continue
                    c['span']+=1
                    E=list(M)+list(L.items())+list(R)
                    if not paths(E,d,neighbors):continue
                    c['path']+=1
                    for U in mu:
                        nb=[(i,dia,unit+sum(1<<(sum(e)-i) for e in U if i in e and T not in e)) for i,dia,unit in neighbors]
                        if not paths(E,d,nb):continue
                        c['final']+=1
                        tag,v=certificate(G,N,M,S,L,U)
                        c[tag]+=1
                        if '--ledger' in sys.argv:
                            print(show(G),show(U),show(gaps),abc,show(M),sorted(L.items()),R,d,tag,v)
 print(sorted(c.items()))
run()

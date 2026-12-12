"""Thirteen spokes, one unsupported site, active ninth hull vertex."""
from collections import Counter
from itertools import combinations, product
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
    assert len(cuts)==4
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
            if N[i]=={T} and hits and not any(hits<=set(e) for e in J0-J):break
        else:yield M

def trials(G,N,U,M,B,cnt):
    for size in (8,9):
        for k in range(size-5,5):
            for X in combinations(sorted(B),k):
                for matched in combinations(H,size):
                    if not set(X)<=set(matched):continue
                    doubles={tuple(sorted(N[x]&C)) for x in X}
                    holes={tuple(sorted(N[x]&C)) for x in (set(matched)&B)-set(X)}
                    source=sorted(set(matched)-set(X))
                    singles=set()
                    for abc in product(*(sorted(N[i]&C) for i in source)):
                        for add in combinations(sorted(C),5-len(abc)):
                            singles.add(tuple(sorted(abc+add)))
                    for dd in combinations(sorted(J0-doubles-holes),4-k):
                        gaps=tuple(sorted(J0-doubles-set(dd)))
                        occupied={i for i in B if tuple(sorted(N[i]&C)) not in gaps}
                        for abc in sorted(singles):
                            S,on=layout(gaps,abc)
                            if S is None:continue
                            options=[(i,[y for y in Y if S[y]<=N[i] and
                                        (i in X)==(len(S[y])==2)]) for i in matched]
                            for L in mixed(options,size,{}):
                                cnt['match']+=1
                                neighbors=[(i,sum(1<<v for v in N[i]),
                                    sum(1<<y for y in Y if i in S[y])+
                                    sum(1<<(sum(e)-i) for e in U if i in e)) for i in H]
                                for R in combinations(sorted(sides),16-size):
                                    cnt['trials']+=1
                                    if not paths(M+list(L.items())+list(R),7,neighbors):continue
                                    cnt['paths']+=1
                                    loss=sides-set(R)
                                    if any(i not in abc and not on[i]&loss and
                                           (N[i]-B or i in occupied and N[i]&set(matched)&B)
                                           for i in C):continue
                                    cnt['zero']+=1
                                    if any(i in occupied and abc.count(i)==1 and
                                           not on[i]&loss and (len(N[i]-B)>=2 or
                                           (N[i]-B)&C and N[i]&set(matched)&B&C)
                                           for i in C):continue
                                    cnt['one']+=1
                                    if doubles&set(M):continue
                                    yield gaps,abc,L,R,X

cnt=Counter()
expectedG='0304141525263738'
expectedU='05131624273648'
for G,N in graphs((),edges):
    if not N[T]:continue
    cnt['active']+=1
    M=[(i,j) for i,j in edges if j-i in (1,8) and N[i]==N[j] and len(N[i])==1]
    B={i for i in H if len(N[i]&C)==2}
    if not M or len(B)<3:continue
    for U in marks(G,N,set()):
        cnt['masks']+=1
        assert len(M)==1
        for gaps,abc,L,R,X in trials(G,N,U,M,B,cnt):
            cnt['residual']+=1
            f=lambda i:i if show(G)==expectedG else (7-i)%9
            reflect=lambda e:{pair(f(i),f(j)) for i,j in e}
            assert show(reflect(G))==expectedG and show(reflect(U))==expectedU
            assert reflect(M)=={(7,8)}
            assert {f(i) for i in X}&{0,1,2}
            assert {f(i) for i in X}!={0,1,2}
            print(show(G),show(U),show(gaps),word(*abc),sorted(L.items()),R,word(*X))
print(sorted(cnt.items()))

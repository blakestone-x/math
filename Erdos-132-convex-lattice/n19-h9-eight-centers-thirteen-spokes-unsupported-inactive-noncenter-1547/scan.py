"""Active noncenter, thirteen spokes, two or three unsupported sites."""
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

@lru_cache(None)
def layout(gaps,abc):
    entries=[]
    for i in sorted(C):
        for _ in range(abc.count(i)):entries.append({i})
        ij=pair(i,(i+1)%8)
        if ij not in gaps:entries.append(set(ij))
    if set().union(*entries)!=C:return None,None
    Y=range(9,9+len(entries))
    sides={(9,Y[-1])}|{(i,i+1) for i in Y[:-1]}
    S=dict(zip(Y,entries))
    assert len(S) in (7,8)
    touch={e:S[e[0]]&S[e[1]] for e in sides}
    cuts=[e for e,d in touch.items() if not d]
    assert len(cuts)==len(gaps)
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

def classify(G,N,M,L,U,R,S,gaps,abc,on):
 X={i for i in L if len(S[L[i]])==2}
 for i,j in combinations(sorted(X),2):
    if pair(L[i],L[j]) in R and S[L[i]]&S[L[j]]:
        A,P,B=next(iter(S[L[i]]-S[L[j]])),next(iter(S[L[i]]&S[L[j]])),next(iter(S[L[j]]-S[L[i]]))
        if len({A,i,P,j,B})==5 and pair(A,B) not in G and pair(A,j) not in G:
            return 'share',word(A,i,P,j,B)
 for v in chains(N,()):
   if not all(i in X for i in v[1:4]):continue
   if not all({v[i-1],v[i+1]}==S[L[v[i]]] for i in (1,2,3)):continue
   if pair(v[0],v[3]) not in U and pair(v[1],v[4]) not in U:continue
   for i in sorted(X):
      for y in S:
          if pair(L[i],y) in R and S[L[i]]&S[y]:return 'rank',word(*v),i,y
 K={i:j for i,j in L.items() if len(N[i])==2 and T not in N[i]}
 w=turns(N,U,S,K)
 if w:return w
 for s in (1,-1):
    f=lambda i:i if s==1 else (7-i)%9
    reflect=lambda e:{pair(f(i),f(j)) for i,j in e}
    g=show(reflect(G)); u=show(reflect(U))
    x={f(i) for i in X}
    if g=='0304141525263738' and u=='05131624273648' and x&{0,1,2} and x&{4,5}:
        return 'unequal',s
    if g=='0304151626273738' and u=='05141725283648' and {1,3}<=x:
        return 'fan',s
 return 'open',
def run(t):
    sides={(9,18-t)}|{(i,i+1) for i in range(9,18-t)}
    totals=Counter()
    for G,N in graphs((),pairs):
        if not N[8]:continue
        totals['g']+=1
        if len(G)==9:
            assert show(G)=='040515162627373848'
            continue
        B={i for i in H if len(N[i]&C)==2}
        flank={i:tuple(sorted(N[i]&C)) for i in B}
        hinges={e for e in pairs if e[1]-e[0] in (1,8)
                and N[e[0]]==N[e[1]] and len(N[e[0]])==1}
        for g in combinations(sorted(J0),5-t):
            X={i for i in B if flank[i] not in g}
            if len(hinges)>1:continue
            mark=list(marks(G,N,J0-set(g)))
            if not mark:continue
            totals['gaps']+=1
            for abc in combinations_with_replacement(sorted(C),7-2*t):
                S,on=layout(g,abc)
                if S is None:continue
                for M in subsets(hinges):
                    totals['layouts']+=1
                    bound=14 if t==2 else 10
                    low={i for i in X if flank[i] in M}
                    options=[]
                    for i in H:
                        if i in B and low and i not in low:continue
                        targets=[j for j in S if S[j]<=N[i]
                                 and (i not in X or S[j]==N[i]&C)]
                        if targets:options.append((i,targets))
                    for L in mixed(options,bound-len(M)-len(S),{}):
                        ordinary=set(L)&B
                        charge=set()
                        for i in C:
                            loose=N[i]-B
                            turning=i in X and N[i]&ordinary
                            if i not in abc and (loose or turning):charge.add(i)
                            if abc.count(i)==1 and i in X and (len(loose)>=2 or
                                                loose&C and N[i]&ordinary&C):charge.add(i)
                        for R in subsets(sides,bound-len(M)-len(L)):
                            totals['trials']+=1
                            loss=sides-set(R)
                            if any(not on[i]&loss for i in charge):continue
                            totals['span']+=1
                            E=list(M)+list(L.items())+list(R)
                            d=8 if low else 7
                            for U in mark:
                                neighbors=[(i,sum(1<<v for v in N[i]),sum(1<<j for j in S if i in S[j])+sum(1<<(sum(e)-i) for e in U if i in e)) for i in H]
                                if not paths(E,d,neighbors):continue
                                totals['path']+=1
                                w=classify(G,N,M,L,U,R,S,g,abc,on)
                                totals[w[0]]+=1
                                assert w[0]!='open'
                                if '--ledger' in sys.argv:
                                    print(t,show(G),show(g),abc,show(U),show(M),sorted(L.items()),R,d,*w)
    print(t,sorted(totals.items()))
for t in (2,3):run(t)

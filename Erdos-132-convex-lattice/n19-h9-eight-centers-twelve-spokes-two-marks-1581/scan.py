"""Twelve spokes, eight centers, three or four unsupported sites, singly marked, inactive T.
When marked T is relabeled by one of 9..(19-t); 8 stays only in the hull masks.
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


def diagonal(e,f,G,need):
    if set(e)&set(f):return True
    a,b,c,d=sorted(e+f)
    diag={(a,c),(b,d)}
    return e in diag or len(diag&G)>=need

def marks(G,N,J):
    cand=[e for e in pairs if e not in G and all(diagonal(e,f,G,2) for f in G)]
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



def canonical(G,U):
    def code(E,s,b):return show({pair((s*i+b)%8,(s*j+b)%8) for i,j in E if T not in (i,j)})
    return min((code(G,s,b),code(U,s,b)) for s in [1,-1] for b in C)

def census():
    c=Counter()
    F=[]
    for G,N in graphs((),pairs):
        if N[T]:continue
        for U in marks(G,N,set()):
            if sum(T in e for e in U)!=1:continue
            g,u=canonical(G,U)
            c[g,u]+=1
            if len(g)==10:F.append((G,N,U))
    for (g,u),n in sorted(c.items()):print(g,u,n)
    return F

def middle(N,U,L,S,R):
    hit={sum(e)-T for e in U if T in e}
    for j in S:
        if S[j]!=hit:continue
        ns={sum(e)-j for e in R if j in e}
        i=next((a for a in L if L[a]==j),None)
        if len(ns)<2 or i==None or any(S[k]<=N[i] for k in ns):
            return True
    return False

def frame(G,U,S,L,R):
    for s in [1,-1]:
        for b in C:
            p=[(s*i+b)%8 for i in range(8)]
            P=lambda E:{pair(p[i],p[j]) for i,j in E if T not in (i,j)}
            if show(P(G))!='0304152637' or show(P(U))!='05141625273647':continue
            i=p.index(3)
            if i not in L or {p[k] for k in S[L[i]]}!={0,7}:continue
            if any(pair(j,L[i]) in R and {p[k] for k in S[j]}=={6,7} for j in S):
                return 'edge',''.join(map(str,p))
    return None

def run(t,F):
    count=11-t
    sides={(9,8+count)}|{(i,i+1) for i in range(9,8+count)}
    bound={3:10,4:5}[t]
    c=Counter()
    for G,N,U in F:
        B={i for i in C if len(N[i])==2}
        hit={sum(e)-T for e in U if T in e}
        for gaps in combinations(sorted(J0),6-t):
            X={i for i in B if tuple(sorted(N[i])) not in gaps}
            for abc in combinations_with_replacement(range(8),9-2*t):
                S,on=layout(gaps,abc)
                if not S or hit not in S.values() or sum(bool(hit&s) for s in S.values())<2:continue
                assert len(S)==count
                c['layout']+=1
                options=[(i,[j for j in S if S[j]<=N[i] and (i not in X or S[j]==N[i])]) for i in sorted(C)]
                for L in mixed(options,1,{}):
                    if sum(len(S[x])==2 for x in L.values())>=2:continue
                    ordinary=B&set(L)
                    charge=set()
                    for i in C:
                        loose=N[i]-B
                        turning=i in X and N[i]&ordinary
                        if i not in abc and (loose or turning):charge.add(i)
                        if abc.count(i)==1 and i in X and (len(loose)>=2 or loose and N[i]&ordinary):charge.add(i)
                    lost=[on[i] for i in charge]
                    ban={pair(L[i],L[j]) for i in L for j in L if i!=j and len(S[L[i]])==2 and S[L[i]]&S[L[j]]&X}
                    for n in range(bound-len(L),count-len(charge)//2+1):
                        for rr in combinations(sorted(sides-ban),n):
                            c['trials']+=1
                            loss=sides-set(rr)
                            if any(not a&loss for a in lost):continue
                            c['span']+=1
                            nb=[(i,sum(1<<v for v in N[i]),sum(1<<j for j in S if i in S[j])+sum(1<<(sum(e)-i) for e in U if i in e and T not in e)) for i in C]
                            if not paths(list(L.items())+list(rr),8,nb):continue
                            c['paths']+=1
                            w=('middle',) if not middle(N,U,L,S,rr) else frame(G,U,S,L,rr)
                            assert w,(G,U,S,L,rr)
                            c[w[0]]+=1
                            if '--ledger' in sys.argv:
                                print(t,show(G),show(U),show(gaps),abc,sorted(L.items()),rr,*w)
    print(t,sorted(c.items()))

F=census()
for t in (3,4):run(t,F)

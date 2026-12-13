"""Eight diameter endpoints, exactly eight marks, strict nonagon."""
from itertools import combinations
from collections import Counter

H=range(9)
edges=list(combinations(H,2))
D9=[tuple((k+s*i)%9 for i in H) for k in H for s in (1,-1)]

def show(E):return ''.join(str(i)+str(j) for i,j in sorted(E))
def perm(E,v):
    return tuple(sorted(tuple(sorted((v[i],v[j]))) for i,j in E))

def diagonal(e,f,G,need):
    if set(e)&set(f):return True
    a,b,c,d=sorted(e+f)
    diag={(a,c),(b,d)}
    return e in diag or len(diag&G)>=need

def graphs(G,tail):
    A={i for e in G for i in e}
    if len(A)==8 and tuple(sorted(G))==min(perm(G,v) for v in D9):
        yield G,A
    for k,e in enumerate(tail):
        after=[f for f in tail[k+1:] if diagonal(e,f,set(),1)]
        yield from graphs(G|{e},after)

def marks(G):
    cand=[e for e in edges if e not in G and all(diagonal(e,f,G,2) for f in G)]
    auto=[v for v in D9 if perm(G,v)==tuple(sorted(G))]
    for n in [8]:
        for U in combinations(cand,n):
            if not all(diagonal(e,f,G,1) for e,f in combinations(U,2)):continue
            if U==min(perm(U,v) for v in auto):yield set(U)


def pair(u,v):return (min(u,v),max(u,v))
def names(word, E):return {pair(word.index(a),word.index(b)) for a,b in E}
def classify(G,M,A):
    N={i:{sum(e)-i for e in G if i in e} for i in H}
    T={j for i in A for j in sorted(N[i],key=lambda j:(j-i)%9)[1:-1]}
    assert len(T)<=1
    B=A-T
    if len(G)==8:
        word=[0,max(N[0])]
    else:
        word=[min(i for i in B if len(N[i]&B)==1)]
    while len(word)<len(B):
        v,=(N[word[-1]]&B)-set(word)
        word.append(v)
    if len(G)==7 and T:
        p,=N[next(iter(T))]
        if word.index(p)>3:word.reverse()
    if not T:
        missing={(0,6),(1,7)}|{(i,i+3) for i in range(5)}
        missing-=names(word, {e for e in M if set(e)<=B})
        if missing and min(missing)[0]>(7-min(missing)[1]):word.reverse()
    word+=list(T)+list(set(H)-A)
    m,g=names(word,M),names(word,G)
    ring=[0,2,4,6,1,3,5]+([] if T else [7])
    cw=sorted(range(9),key=lambda k:(word[k]-word[0])%9)
    if [i for i in cw if i in ring]!=ring:cw=[0]+cw[:0:-1]
    assert [i for i in cw if i in ring]==ring
    assert not (g|m)&{pair(x,y) for x,y in zip(ring,ring[1:]+ring[:1])}
    path={(k,k+1) for k in range(len(B)-1)}
    if len(G)==8:
        assert g==path|{(0,6),(0,7)}
        assert {e for e in m if 8 not in e}=={(0,4),(2,7),(5,7)}|{(i,i+3) for i in range(4)}
        return 'F0',word,cw
    if T:
        u,=N[word[7]]
        q=word.index(u)
        assert 1<=q<=3 and g==path|{(q,7)}
        marks={(0,6),(1,5)}|{(i,i+3) for i in range(4) if q not in (i+1,i+2)}
        marks|={(j,7) for j in range(7) if abs(j-q)==2}
        label='F'+str(q)
    else:
        marks={(0,6),(1,7)}|{(i,i+3) for i in range(5)}
        assert g==path
        if marks<=m:return 'regular',word,cw
        (i,j),=marks-m
        q=6 if j-i==6 else i
        assert q in [0,1,2,6] and (i,j)==((0,6) if q==6 else (q,q+3))
        marks.remove((i,j))
        label='P'+str(q)
    supports={i for i,j in m if j==8}
    assert m==marks|{(i,8) for i in supports}
    ends={0,5} if T else {0,7}
    assert supports in [{1,6},ends]
    at=[i for i in cw if i in ring or i==8]
    gap={at[at.index(8)-1],at[(at.index(8)+1)%len(at)]}
    assert gap==({1,6} if supports==ends else ends)
    return label,word,cw

C=Counter()
L=Counter()
for G,A in graphs(set(),edges):
    for M in marks(G):
        C[len(G)]+=1
        if len(G)<7:continue
        case,word,cw=classify(G,M,A)
        print(case,show(G),show(M),''.join(map(str,word)),''.join(map(str,cw)))
        L[case]+=1
print('diameter sizes', sorted(C.items()))
print('assigned',sorted(L.items()))

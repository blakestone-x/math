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

def read(s):return set(zip(map(int,s[::2]),map(int,s[1::2])))
def classify(G,M,A):
    t,=set(H)-A
    C=sorted(A)
    for sign in (1,-1):
        for k in range(8):
            w=[C[(k+i*sign)%8] for i in range(8)]+[t]
            g=names(w,G)
            m={e for e in names(w,M) if 8 not in e}
            if g==read("030414152637"):
                f=read("05131625273647")
                if m==f:return "path",w
                if m<f and len(m)==6:
                    (a,b),=f-m
                    if 10*a+b not in (13,27,36,47):continue
                    hit={i for i,j in names(w,M) if j==8}
                    ring=sorted(H,key=lambda u:sign*(w[u]-w[0])%9)
                    i=ring.index(8)
                    assert hit=={(i+3)%8,(i+4)%8}
                    return "drop"+str(a)+str(b),w
            d=read("04152637")
            l=read("03051416252747")
            if g==d and m==l|{(3,6)}:return "full",w
            if m==l:
                if g==d:return "links0",w
                if g==d|{(3,6)}:return "links1",w
    return "other",[]

count=Counter()
for G,A in graphs(set(),edges):
    if len(G)>6:continue
    for M in marks(G):
        tag,word=classify(G,M,A)
        count[tag]+=1
        print(tag,show(G),show(M),''.join(map(str,word)) or '-')
print(sorted(count.items()))

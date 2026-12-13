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


codes=['1111dd','1d11d1','111d-1','1111-d','111d1-','1d11-1']
def inspect(G,M,A):
    C=sorted(A)
    t,=set(H)-A
    for k in range(8):
        for s in (1,-1):
            w=[C[(k+i*s)%8] for i in range(8)]+[t]
            g=names(w,G)
            m=names(w,M)
            if not read("04152637")<=g or not read("05142527")<=m:continue
            pos=[(2,5),(1,6),(2,7),(4,7),(0,3),(3,6)]
            code=''.join('d' if e in g else '1' if e in m else '-' for e in pos)
            if code not in codes:continue
            if g!=read("04152637")|{e for e,c in zip(pos,code) if c=='d'}:continue
            if {e for e in m if 8 not in e}!=read("0514")|{e for e,c in zip(pos,code) if c=='1'}:continue
            gap=next(i for i in range(8) if (w[i]+s)%9==t)
            hit=(gap+4)%8
            assert {i for i,j in m if j==8}=={hit,(hit+1)%8}
            mode=codes.index(code)
            if mode==0:assert hit<6
            yield mode,hit,w


from collections import defaultdict
d=defaultdict(list)
for G,A in graphs(set(),edges):
    if len(G)>6:continue
    for M in marks(G):
        if classify(G,M,A)[0]!='other':continue
        if next(iter(inspect(G,M,A)),None) is not None:continue
        C=sorted(A)
        t,=set(H)-A
        def words():
            for k in range(8):
                for s in (1,-1):
                    w=[C[(k+i*s)%8] for i in range(8)]+[t]
                    g=names(w,G)
                    m=names(w,M)
                    gap=next(i for i in range(8) if (w[i]+s)%9==t)
                    hit=tuple(sorted(i for i,j in m if j==8))
                    yield show(g),show(e for e in m if 8 not in e),hit,gap,w
        a,b,hit,gap,w=min(words())
        mode=-1 if a=='04152637' else [
          ('030405151627','020614172637'),
          ('0304051627','020615172637'),
          ('030414152627','020513162537'),
          ('0304151627','020514172637'),
          ('0304152627','020514162537')].index((a,b))
        if mode!=-1:continue
        i=7 if hit==(0,7) else hit[0]
        assert set(hit)=={i,(i+1)%8} and gap==(i+4)%8
        code=["030514162527","030514162536","030514162547","030514162736"].index(b)
        d[code].append(i)
        print(code,show(G),show(M),''.join(map(str,w)),i,gap)
for k,v in sorted(d.items()):print(k,len(v),sorted(v),sum(1<<i for i in set(v)))
f=[(1-i)%8 for i in range(8)]
assert names(f,read("04152637"))==read("04152637")
assert names(f,read("030514162736"))==read("030514162736")

"""Independent check from all literal rolling diameter words (with repeats).
Python 3, standard library only. Labels in each coordinate are born
successively, then mapped to their actual contiguous half-period chains.
"""
from itertools import product, groupby, combinations
from functools import lru_cache
from collections import Counter
def e(x,y):return tuple(sorted((x,y)))
def cor(a,b):
    return {e(a[0],b[1]), e(a[1],b[0])}
def cyclic(w):
    z=sorted(w)
    return any(z[i:]+z[:i]==w or (z[i:]+z[:i])[::-1]==w
               for i in range(len(w)))
@lru_cache(None)
def options(k):
    # k original sites: first two endpoints then k-2 increments.
    if k==2:return [()]
    return [x for x in product([0,1],repeat=k-2)
            if sum(x[j]!=x[j-1] for j in range(1,k-2))>=2]
def sizes(m,seq=()):
    if len(seq)>=3 and (seq[-1],seq[0])!=(2,2):yield seq
    for k in (2,*range(5,m+1)):
        if k<=m and (not seq or k!=2 or seq[-1]!=2):
            yield from sizes(m-k,seq+(k,))
C=Counter()
def check(W):
    h=len(W)
    a=sum(len(x)+2 for x in W)
    sols=tuple(map(len,W))
    assert a<=19
    C['words']+=1
    n0=h+sum(x.count(0) for x in W)
    i,j=-1,n0-1
    blocks=[]; legs=[]; middles=[]; turns=[]
    for x in W:
        i+=1;j+=1
        b=[(i,j)]
        for t in x:
            i+=t==0;j+=t==1;b.append((i,j))
        blocks.append(b)
        mid=[];marks=[]
        for p,q,r in zip(b,b[1:],b[2:]):
            if p[0]==r[0]:mid.append(q[1])
            elif p[1]==r[1]:mid.append(q[0])
            else:
                z=cor(p,r)-{e(*q)}
                assert len(z)==1
                marks.extend(z)
        turns.append(marks);middles.append(mid)
    assert i==n0-1 and j==a-1
    D={e(*g) for b in blocks for g in b}
    assert len(D)==a-h
    B=blocks+[[y[::-1] for y in b] for b in blocks]
    for x,y in zip(B[:h],B[1:]):legs.append(cor(x[-1],y[0]))
    slots=set().union(*legs,*turns)
    assert not (slots&D) and len(slots)==a-sum(map(len,middles))-sum(bool(w) for w in W)
    # Preserve actual first/last repeat even if a mark touches an omitted mate.
    ends=[];covered=set()
    def validate(b,m):
        # Last end of b pointing to first edge m of next block.
        q=b[-1]
        k=0 if q[0]!=b[-2][0] else 1
        orient=lambda g:(g[k],g[1-k])
        R=orient(q)[1]; others=[]
        for v in reversed(b):
            if orient(v)[1]!=R:break
            others.append(orient(v)[0])
        assert len(others)>=2
        W=others[0]; Z=others[-1]
        V=orient(b[-len(others)-1])[1]
        # This switch in the original word is paid only once.
        ends.append((others[1:-1],e(others[-2],V)))
        if len(others)!=2:return
        N,S=orient(m);assigned=[W,N,V,R,S,Z]
        assert len(set(assigned))==6 and cyclic(assigned)
        pp={e(*p) for p in combinations(assigned,2)}
        assert pp&D=={e(W,R),e(R,Z),e(Z,V),e(N,S)}
        assert pp&slots=={e(W,V),e(W,S),e(N,R)}
        C['clean pivot placements']+=1
    for l in range(h):
        if not W[l]:continue
        k=l+1
        covered.add(l)
        validate(B[l],B[k][0])
        if not W[k%h]:
            k+=1;covered.add((k-1)%h)
            A,F=B[l][-1];U,V=B[l+1][0];L,G=B[k][0]
            letters=[A,U,L,F,V,G]
            assert cyclic(letters)
            Lset=set(letters)
            assert len(Lset)==6
            allp={e(*p) for p in combinations(letters,2)}
            assert allp&D=={e(A,F),e(U,V),e(L,G)}
            assert allp&slots==legs[l]|legs[(l+1)%h]
            bad={j for i in Lset for j in range(a) if j not in Lset and e(i,j) in D}
            C['edge groups']+=1
            f=lambda x:len(list(next(groupby(x))[1]))-1
            u=f(W[l][::-1])+f(W[k%h])
            assert len(bad)==2+u
            if u<=2:
                assert 19-9-len(bad)>=6
                C['usable groups']+=1
        validate(B[k][::-1],B[k-1][-1])
    assert len(covered)==h
    paid=[y for x,v in ends for y in x]
    assert len(set(paid))==len(paid) and set(paid)<=set().union(*middles)
    assert len(set(q for x,q in ends))==len(ends)
    assert set(q for x,q in ends)<=set().union(*turns)
for v in sizes(19):
    C['size words']+=1
    for word in product(*(options(x) for x in v)):check(word)
print(sorted(C.items()))
# Independent bound by maximizing total gain for each insertion/missing-switch
# budget and each number j on left/right; clean full forbids selection,
# selecting both sides at one jump plus any at the other kills both legs.
for n in (1,2):
    tests=tight=0
    for u,v in product(range(11),repeat=2):
        for p,q in product(range(2),repeat=2):
            M=u+v+p+q
            for j,k in product(range(3),range(1 if n==1 else 3)):
                if n==1:
                    b=int(j>0 and min(u+p,v+q)==0)
                else:
                    b=int(j>0 and u+p==0)+int(k>0 and v+q==0)
                    if u+v<=2 and j+k>=3:
                        b=max(b,2 if j+k==3 else 4)
                assert j+k-b<=1+M
                tests+=1
                tight+=j+k-b==1+M
    print("group length",n,"budgets tested",tests,"upper bound tight",tight)

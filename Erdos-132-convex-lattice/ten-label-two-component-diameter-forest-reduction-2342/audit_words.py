"""Diagnostic for original terminal letters, not a bound on word length."""
from itertools import product, chain, combinations
from collections import Counter
def walk(w,k):
    ans=[(k,k+1)]
    for j,x in enumerate(w,k+2):
        p=list(ans[-1]); p[x]=j; ans.append(tuple(p))
    return ans

def size(w):
    return 1+bool(w)+sum(a!=b for a,b in zip(w,w[1:]))

def side(a,b): return tuple(sorted([a,b]))
def jump(P,Q):
    return {side(P[i],Q[i]) for i in (0,1)},{side(P[i],Q[1-i]) for i in (0,1)}

def cyclic(mask,order):
    r=[x for x in mask if x in order]
    k=r.index(order[0]); r=r[k:]+r[:k]
    assert sorted(r)==sorted(order)
    assert r==order or r[:1]+r[:0:-1]==order, (r,order)

def intern(B,w):
    out=set()
    for i in range(1,len(w)):
        if w[i]!=w[i-1]:
            out.add(side(B[i-1][w[i-1]],B[i+1][w[i]]))
    assert len(out)==max(0,size(w)-2)
    return out

def names(p,q,extra):
    P=walk(p,0)
    Q=walk(q,len(p)+2)
    block=[P,Q]
    bits=[p,q]
    if extra is not None:
        block.append(walk(extra,len(p)+len(q)+4))
        bits.append(extra)
    allpairs=list(chain(*block))
    order=list(dict.fromkeys(x[h] for h in range(2) for x in allpairs))
    D={side(*e) for e in allpairs}
    marks=set().union(*(intern(A,w) for A,w in zip(block,bits)))
    O=set()
    for j,A in enumerate(block):
        after=block[j+1][0] if j+1<len(block) else block[0][0][::-1]
        oo,mm=jump(A[-1],after)
        marks |= mm
        O |= oo
    assert not (marks&D or marks&O or D&O)
    if len(block)==2:
        t,s=size(p),size(q)
        u=len(order)-t-s-2
        assert len(O)==4 and len(marks)==len(order)-u-1-(s>=2)
    # End of first tree -> second. For exactly two, also reverse the word
    # and check the other end of the long block.
    tests=[(P[-2],P[-1],Q[0])]
    if extra is None:
        tests.append((P[1],P[0],Q[-1][::-1]))
    for a,b,c in tests:
        i=0 if a[0]!=b[0] else 1
        W,R,Z,N,S=b[i],b[1-i],a[i],c[i],c[1-i]
        cyclic(order,[W,N,R,S,Z])
        letters={W,N,R,S,Z}
        assert {e for e in D if set(e)<=letters} == {side(W,R),side(Z,R),side(N,S)}
        assert {e for e in marks if set(e)<=letters} == {side(W,S),side(N,R)}
        assert side(W,N) in O and side(R,S) in O
        counts["readings"]+=1

counts=Counter()
for length in range(1,11):
    for bits in product(range(2),repeat=length):
        for split in range(1,length+1):
            p,q=bits[:split],bits[split:]
            t,s=size(p),size(q)
            if t>=s and (t>=4 or t==s==3):
                names(p,q,None)
                counts["two"]+=1
                if t==s==3:counts["both_three"]+=1
                if t+s<length+2:counts["restored"]+=1
            # One arbitrary third block is enough to check the local wrap;
            # include a single, either orientation of two, and three edges.
            if length<=8:
                for extra in ((),(0,),(1,),(1,0)):
                    names(p,q,extra)
                    counts["three"]+=1
                    if t==2:counts["star_at_jump"]+=1
print("word counts",sorted(counts.items()))
scores=Counter()
for beta in (1,2):
    for u,i,b in product(range(4),repeat=3):
        for j1,b1,j2,b2 in product(range(3),repeat=4):
            if max(j1-b1,j2-b2)>1:continue
            excess=j1+j2-b1-b2-beta-u-i-b
            if excess<1:continue
            assert (beta,u,i,b,excess)==(1,0,0,0,1)
            assert (j1,b1) in {(1,0),(2,1)} and (j2,b2) in {(1,0),(2,1)}
            scores[(j1,j2)]+=1
print("residual selection counts",sorted(scores.items()))

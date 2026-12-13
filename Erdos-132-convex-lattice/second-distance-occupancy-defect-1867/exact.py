"""Independent jump-word check. No search over Euclidean realizations."""
from itertools import combinations, product
from collections import Counter


def codes(left, w=''):
    if left==0:
        yield w
        return
    yield from codes(left-1,w+'X')
    yield from codes(left-1,w+'Y')
    if left>=2: yield from codes(left-2,w+'B')


def between(x,y,z,a):
    return 0<(z-x)%a<(y-x)%a


def examine(a,w):
    d=len(w)
    V=[]
    k=d-w.count('Y')
    x,y=0,k
    if not (0<k<a): return
    for c in w:
        if not x<y<x+a: return
        V.append((x%a,y%a))
        x+=int(c!='Y')
        y+=int(c!='X')
    assert (x,y)==(k,a)
    G=frozenset(tuple(sorted(t)) for t in V)
    assert len(G)==d
    assert len(set().union(*G))==a
    for (x,y),(i,j) in combinations(G,2):
        if x not in (i,j) and y not in (i,j):
            assert between(x,y,i,a)!=between(x,y,j,a)
    prev={'X':'Y','Y':'X','B':'B'}[w[-1]]
    removed=set()
    pairs=[]
    singles=0
    b=0
    for (x,y),c in zip(V,w):
        if c=='B':
            pairs.append((x,y))
        elif c==prev:
            v=x if c=='X' else y
            assert v not in removed
            removed.add(v)
        elif prev=='B': b+=1
        else: singles+=1
        prev=c
    deg=Counter(i for edge in G for i in edge)
    assert all(deg[v]==1 for v in removed)
    assert sum(max(0,v-2) for v in deg.values())==len(removed)
    assert 2*len(pairs)+singles+len(removed)+b==a
    if not b and not removed:
        if pairs:
            assert a%2==0 and {abs(x-y) for x,y in G}=={a//2}
        else:
            assert a%2==1 and all(min(y-x,a+x-y)==a//2 for x,y in G)
    ntests=0
    for flags in product((0,1), repeat=len(pairs)):
        if not any(flags):continue
        chosen=[z for z,b in zip(pairs,flags) if b]
        endpoints=[z for pair in chosen for z in pair]
        assert len(set(endpoints))==len(endpoints)
        assert all(v not in removed and (v+1)%a not in removed for v in endpoints)
        def signature(v):
            return tuple(between(2*i+1,2*j+1,2*v,2*a) for i,j in chosen)
        ctr=Counter(signature(v) for v in range(a) if v not in removed)
        assert len(ctr)==len(endpoints)
        assert sum(z-1 for z in ctr.values())==a-len(removed)-len(endpoints)
        ntests+=1
    return G,ntests


def lens():
    # Integer unit lens of radius 20, restricted to one closed half.
    A=[(x,y) for x in range(-9,10) for y in range(0,21)
       if (abs(x)+10)**2+y*y<=400]
    for (x,y),(u,v) in combinations(A,2):
        assert (x-u)**2+(y-v)**2<400
    return len(A)*(len(A)-1)//2


if __name__=='__main__':
    assert __debug__
    for a in range(3,13):
        wcount=blocks=0
        seen=set()
        for w in codes(a):
            out=examine(a,w)
            if not out:continue
            G,n=out
            wcount+=1;blocks+=n
            for h in range(a):
                seen.add(frozenset(tuple(sorted(((x+h)%a,(y+h)%a))) for x,y in G))
        print("a,valid starts,labeled graphs,nonempty gap selections:",a,wcount,len(seen),blocks)
    print("strict half-lens pair tests:",lens())

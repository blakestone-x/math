"""Finite diagnostics for the jump criterion and sparse-pair decoder."""
from collections import defaultdict
from itertools import combinations, permutations, product


def mask(n,bits):
    return tuple(i for i in range(n) if bits>>i & 1)


def typ(p,X):
    return tuple(sum(p[y]<p[x] for y in X) for x in X)


def test_order(p,f):
    return all((x<u)==(y<v) and (p[x]<p[u])==(p[y]<p[v])
               for (x,y),(u,v) in combinations(f,2))


def maximal(p,f):
    n = len(p)
    f = list(f)
    A = set(range(n))-set(x for x,y in f)
    B = set(range(n))-set(y for x,y in f)
    for x in sorted(A):
        for y in sorted(B):
            if test_order(p,f+[(x,y)]):
                f.append((x,y))
                B.remove(y)
                break
    a = set(range(n))-set(x for x,y in f)
    assert len(B)==len(a) and test_order(p,f)
    assert not any(test_order(p,f+[(x,y)]) for x in a for y in B)
    return tuple(sorted(f))


def man(p,x,y):
    return abs(x-y)+abs(p[x]-p[y])


def check_map(p,f):
    n = len(p)
    k = n-len(f)
    A = set(range(n))-set(x for x,y in f)
    B = set(range(n))-set(y for x,y in f)
    assert all(max(abs(x-y),abs(p[x]-p[y]))<=k for x,y in f)
    assert 0<k and any(x!=y for x,y in f)
    close = [(x,y) for x,y in combinations(range(n),2) if man(p,x,y)<=2*k]
    V = set()
    for x,y in close:
        V.update(range(x,y+1))
        V.update(i for i in range(n) if min(p[x],p[y])<=p[i]<=max(p[x],p[y]))
    assert A|B<=V
    # L=1 gives exact omitted counts and includes omitted sites as possible
    # candidates when their flat compressed counts allow it.
    def compressed(om,x):
        return (x-sum(u<=x for u in om),p[x]-sum(p[u]<=p[x] for u in om))
    candidates = {x:[y for y in range(n) if compressed(A,x)==compressed(B,y)
                     and max(abs(x-y),abs(p[x]-p[y]))<=k] for x in range(n)}
    assert all(y in candidates[x] for x,y in f)
    # Here resolve just the targets involved in actual candidate ties.
    bad = {y for x in candidates if len(candidates[x])>=2 for y in candidates[x]}
    exact = {x:y for x,y in f if y in bad}
    kept = {x:([exact[x]] if x in exact else [y for y in candidates[x] if y not in bad])
            for x in candidates}
    assert max(map(len,kept.values()))<=1
    assert all(kept[x]==[y] for x,y in f)
    assert not any(test_order(p,list(f)+[(x,y)]) for x in A for y in kept[x] if y in B)
    return len(bad)


def guard_checks():
    cases = changed = 0
    maps = set()
    n = 5
    allsites = set(range(n))
    marks = list(range(1,n))
    for p in permutations(range(n)):
        groups = defaultdict(list)
        for bits in range(1<<n):
            X = mask(n,bits)
            groups[typ(p,X)].append(X)
        matches = [z for v in groups.values() for z in permutations(v,2)]
        for J in range(1<<(n-1)):
            T = {g for g in marks if J>>(g-1)&1}
            S = {i for g in T for i in (g-1,g)}
            outside = allsites-S
            boundaries = {g for g in range(n+1) if (g in S)!=((g-1) in S)}
            assert not boundaries&T
            for width in (1,2):
                lists = [set(sorted((y for y in outside if (p[y]-p[x])*d>0),
                                    key=lambda y:abs(p[y]-p[x]))[:width])
                         for x in S for d in (-1,1)]
                W = set().union(*lists)
                guards = boundaries | {g for y in W for g in (y,y+1)}
                assert not guards&T
                for X,Y in matches:
                    if not (set(X)^set(Y))&S:
                        continue
                    if any(len(lst)==width and not lst.intersection(X) for lst in lists):
                        continue
                    if any(sum(i<g for i in X)!=sum(i<g for i in Y) for g in guards):
                        continue
                    f = [(x,y if x in S else x) for x,y in zip(X,Y)]
                    assert any(x!=y for x,y in f)
                    assert {y for _,y in f}==(set(X)-S)|(set(Y)&S)
                    f += [(x,x) for x in outside-W if x not in X]
                    assert len(set(y for _,y in f))==len(f) and test_order(p,f)
                    assert n-len(f)<=(1+2*width)*len(S)
                    ext = maximal(p,f)
                    maps.add((p,ext))
                    cases+=1
                    changed+=bool((set(X)^set(Y))-S)
    ties = sum(check_map(p,f) for p,f in maps)
    print('guarded matches / exterior changes / maximal maps / tie sites',cases,changed,len(maps),ties)
    assert changed and ties


def graph_checks():
    n = 6
    pairs = list(combinations(range(n),2))
    count = 0
    for flags in range(1<<len(pairs)):
        N = [0]*n
        for i,(x,y) in enumerate(pairs):
            if flags>>i&1:
                N[x] |= 1<<y
                N[y] |= 1<<x
        covered = [set() for k in range(n+1)]
        union = [0]*(1<<n)
        for M in range(1,1<<n):
            v = M & -M
            union[M]=union[M-v]|N[v.bit_length()-1]
            if union[M]&M or union[M]|M!=(1<<n)-1:
                continue
            k = n-bin(M).count('1')
            A = M
            while True:
                covered[k].add(A)
                if not A:
                    break
                A = (A-1)&M
        for k,masks in enumerate(covered):
            # Test the cubed bound also with extra forced omissions.
            for omitted in (0,2):
                assert len(masks)**3 * 4**(k+omitted)<=2**(3*(n+omitted))*3**(k+omitted)
                count+=1
    print('labeled graphs / exact cubed bounds',1<<len(pairs),count)

def coarse_counts():
    # A deliberately nontrivial coarse code on a known partial map.
    # Only the single-candidate implication is tested here, not maximality.
    from bisect import bisect_right
    k = 65536
    n = 2*k
    L = 3
    assert L**10<=k<(L+1)**10
    X = [i for i in range(n) if bool((i%k)%3)!=(i>=k)]
    Y = [i for i in range(n) if bool((i%k)%3)==(i>=k)]
    assert len(X)==len(Y)==k
    p = [0]*n
    for i in range(k):
        j = (257*i+811)%k
        p[X[i]]=X[j]
        p[Y[i]]=Y[j]
    assert sorted(p)==list(range(n))
    # By construction the same selected lists occur in value order.
    pos = set(Y)
    prefix = [0]
    for i in range(n):
        prefix.append(prefix[-1]+(i in pos))
    assert min(prefix[i+32*L]-prefix[i] for i in range(n-32*L+1))>=4*L
    def approx(om):
        q = [0]*n
        saved = om[L-1::L]
        for i in range(n):
            q[i]=i+1-L*bisect_right(saved,i)
        return q
    source,target=approx(Y),approx(X)
    radius=64*L
    bycell = defaultdict(list)
    bad=set()
    for x in range(n):
        i,j = x//radius,p[x]//radius
        for a,b in product(range(i-1,i+2),range(j-1,j+2)):
            for y in bycell[a,b]:
                if man(p,x,y)<=radius:
                    bad.update([x,y])
        bycell[i,j].append(x)
    inverse = {y:x for x,y in zip(X,Y)}
    exact = {x:y for x,y in zip(X,Y) if y in bad}
    ties=regular=0
    compressed = defaultdict(list)
    for y in range(n):
        compressed[target[y]].append(y)
    for x in range(n):
        options = [y for r in range(source[x]-L+1,source[x]+L)
                   for y in compressed[r] if abs(target[p[y]]-source[p[x]])<L
                   and max(abs(x-y),abs(p[x]-p[y]))<=k]
        if len(options)>1:
            assert set(options)<=bad
            ties+=1
        keep = [exact[x]] if x in exact else [y for y in options if y not in bad]
        assert len(keep)<=1
        if x not in pos:
            assert keep and inverse.get(keep[0])==x
            regular+=x not in exact
    print('coarse map / L / multiple candidates / unrecorded matched targets',n,L,ties,regular)
    assert regular and ties


def transfer_checks():
    n = 5
    count = 0
    for p in permutations(range(n)):
        for g in range(n):
            order = list(range(g,n))+list(range(g))
            for j in range(n+1):
                h=(g+j)%n
                if g==0 and j==n:
                    h=n
                table={}
                for bits in range(1<<n):
                    X = mask(n,bits)
                    old = typ(p,X)
                    r = sum(x<g for x in X)
                    s = sum(x<h for x in X)
                    moved = old[r:]+old[:r]
                    slot = s-r+(len(X) if g+j>n or (g+j==n and g!=0) else 0)
                    for new in (0,1):
                        q = [p[x] for x in order[:j] if x in X]+[n]*new
                        q += [p[x] for x in order[j:] if x in X]
                        actual = typ(q,range(len(q)))
                        predicted = moved[:slot]+(len(X),)*new+moved[slot:]
                        assert actual==predicted
                        key=(old,r,s,new)
                        assert table.setdefault(key,actual)==actual
                        count+=1
    print('two-cut slot records with both bits',count)


if __name__=='__main__':
    guard_checks()
    graph_checks()
    coarse_counts()
    transfer_checks()

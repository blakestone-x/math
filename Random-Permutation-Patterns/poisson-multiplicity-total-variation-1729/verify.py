"""Finite diagnostics for the component-process theorem. Python 3.10+, stdlib."""
from collections import Counter
from fractions import Fraction
from functools import cache
from itertools import combinations, permutations, product
from math import factorial, prod

if not __debug__:
    raise SystemExit("enable assertions")

def glue(blocks):
    return tuple(x for run in blocks for x in run)

def cuts(order, fixed, used):
    runs=[]
    buf=[]
    for x in order:
        if x in fixed:
            if buf:
                runs.append(tuple(buf))
                buf=[]
        elif x in used:
            buf.append(x)
    if buf:
        runs.append(tuple(buf))
    return tuple(runs)

def runs(orders, fixed, used):
    return tuple(cuts(axis, fixed, used) for axis in orders)

def split(graph):
    todo=set(graph)
    while todo:
        block={todo.pop()}
        stack=list(block)
        while stack:
            x=stack.pop()
            new=graph[x] & todo
            todo-=new
            stack.extend(new)
            block.update(new)
        yield frozenset(block)

def regions(R):
    # Connected components of the two-order run graph, returned as slot sets.
    graph={x:set() for x in glue(R[0])}
    for axis in R:
        for run in axis:
            for x in run:
                graph[x].update(run)
    return tuple(split(graph))

def cells(R):
    return tuple(frozenset(set(row)&set(col)) for row in R[0] for col in R[1]
                 if set(row)&set(col))

def template(R,A):
    labels=glue(R[0])
    index={x:i for i,x in enumerate(labels)}
    C=tuple(tuple(tuple(index[x] for x in run) for run in axis) for axis in R)
    return C,tuple(sorted(index[x] for x in A))

def size(T):
    return len(glue(T[0][0]))-len(T[1])

def choices(R,A):
    # Brute one slot per cell. Compare mark and image subsequences locally.
    allcells=cells(R)
    owner={x:next(iter(cell & A)) for cell in allcells for x in cell}
    valid=[]
    for chosen in product(*allcells):
        if all([owner[x] for x in run if x in chosen]==[x for x in run if x in A]
               for axis in R for run in axis):
            valid.append(frozenset((owner[x],x) for x in chosen if x not in A))
    return valid

@cache
def factor(T):
    R,marks=T; A=set(marks)
    assert len(regions(R))==1
    assert len(R[0])+len(R[1])==len(A)+1
    assert len(cells(R))==len(A)
    assert all(len(c&A)==1 and c-A for c in cells(R))
    valid=choices(R,A)
    assert {y for m in valid for x,y in m}==set(glue(R[0]))-A
    return len(valid)

def project(R,A,Y):
    # Restrict a full local map graph to targets in Y. Recover component types
    # from those marks that can still move, restoring all the other marks.
    valid=[m for m in choices(R,A) if all(y in Y for x,y in m)]
    active=set().union(*valid)
    U={x for x,y in active}
    W={y for x,y in active}
    sub=tuple(tuple(p for run in axis for p in cuts(run,A-U,U|W)) for axis in R)
    types=Counter()
    for B in regions(sub):
        T=template(tuple(tuple(r for r in axis if r[0] in B) for axis in sub),U&B)
        types[T]+=1
    assert prod(factor(T)**n for T,n in types.items())==len(valid)
    return types

def erased(T):
    # Remove a selected mark together with its entire cell (host switch).
    R,marks=T
    A=set(marks)
    s=marks[0]
    cell=next(c for c in cells(R) if s in c)
    Z=tuple(tuple(p for run in axis if (p:=tuple(x for x in run if x not in cell))) for axis in R)
    answer=Counter()
    for B in regions(Z):
        t=template(tuple(tuple(r for r in axis if r[0] in B) for axis in Z),A&B)
        assert size(t)<size(T)
        factor(t)
        answer[t]+=1
    return answer

def forms(n,v):
    for p in combinations(range(1,n),v-1):
        u=(0,)+p+(n,)
        if all(r-l>=2 for l,r in zip(u,u[1:])):
            yield tuple(zip(u,u[1:]))

def catalogue(b):
    # No symmetry quotient or weighted tree recurrence: brute two total
    # slot orders modulo naming, run cuts, cells, marks, and local choices.
    for a in range(1,b+1):
        n=a+b
        for v in range(1,a+1):
            for row in forms(n,v):
                X=tuple(tuple(range(l,r)) for l,r in row)
                for col in forms(n,a+1-v):
                    for order in permutations(range(n)):
                        Y=tuple(order[l:r] for l,r in col)
                        R=X,Y
                        C=cells(R)
                        if len(C)!=a or min(map(len,C))<2 or len(regions(R))!=1:
                            continue
                        for chosen in product(*C):
                            A=set(chosen)
                            full=choices(R,A)
                            if len({y for m in full for x,y in m})==b:
                                yield template(R,A)

def valuation(d,p):
    r=0
    while d%p==0:
        r+=1
        d//=p
    return r

def mobius():
    rows=((4,0,0),(-68,42,0),(1696,-1536,320))
    previous=set()
    for b,row in enumerate(rows,1):
        seen=set();Z=Counter(); weights=Counter(); off_counts=Counter()
        for T in catalogue(b):
            assert T not in seen
            seen.add(T)
            R,marks=T;A=set(marks)
            Y=sorted(set(glue(R[0]))-A)
            weight=Fraction(1,prod(factorial(len(axis)) for axis in R))
            weights[factor(T)]+=weight
            D=Counter()
            for j in range(b+1):
                for y in combinations(Y,j):
                    types=project(R,A,set(y))
                    if j==b:
                        assert types==Counter({T:1})
                    else:
                        assert set(types)<=previous
                    for t,n in types.items():
                        D[t]+=(-1)**(b-j)*n
            assert D[T]==1
            for t,n in D.items():
                Z[t]+=weight*n
            # Each switch is upper triangular with diagonal 1 in cost order.
            host=erased(T)
            chosen=project(R,A,set(Y[1:]))
            assert set(host)|set(chosen)<=previous
            off_counts[sum(host.values()),sum(chosen.values())]+=1
        assert all(Z[T]==Fraction(1,prod(factorial(len(axis)) for axis in T[0])) for T in seen)
        actual=tuple(sum(w*valuation(factor(t),p) for t,w in Z.items()) for p in (2,3,5))
        assert actual==row
        previous.update(seen)
        assert all(w.denominator==1 for w in weights.values())
        print('cost',b,'types',len(seen),'weights',sorted((d,int(w)) for d,w in weights.items()),
              'valuations',row)
        print('off-component counts (mask switch, outside switch):',sorted(off_counts.items()))

def support(q):return frozenset(x for x,y in q)
def used(q):return frozenset(p for arrow in q for p in arrow)

def adjacent(orders,S):
    near={x:{x} for x in S}
    for axis in orders:
        r=[x for x in axis if x in S]
        for x,y in zip(r,r[1:]):
            near[x].add(y);near[y].add(x)
    return near

def vertices(orders,S,required=frozenset()):
    # Enumerate successful images directly. Targets may be selected.
    a,b=orders
    x=[p for p in a if p in S]
    rank={p:i for i,p in enumerate(b)}
    lo=[max((j for j in range(i) if rank[x[j]]<rank[x[i]]),key=lambda j:rank[x[j]],default=None)
        for i in range(len(x))]
    hi=[min((j for j in range(i) if rank[x[j]]>rank[x[i]]),key=lambda j:rank[x[j]],default=None)
        for i in range(len(x))]
    def candidates(prefix,offset):
        i=len(prefix)
        if i==len(x):
            yield prefix;return
        l=-1 if lo[i] is None else rank[prefix[lo[i]]]
        h=len(a) if hi[i] is None else rank[prefix[hi[i]]]
        for j in range(offset,len(a)-len(x)+i+1):
            if l<rank[a[j]]<h and not (x[i] in required and x[i]==a[j]):
                yield from candidates(prefix+(a[j],),j+1)
    for image in candidates((),0):
        q=frozenset((i,j) for i,j in zip(x,image) if i!=j)
        if q and required<=support(q) and len(regions(runs(orders,S-support(q),used(q))))==1:
            yield q

def components(orders,S):
    V=list(vertices(orders,S))
    graph={q:set() for q in V}
    near=adjacent(orders,S)
    for q,t in combinations(V,2):
        if used(q)&used(t) or any(near[x]&support(t) for x in support(q)):
            graph[q].add(t);graph[t].add(q)
    for part in split(graph):
        active=set().union(*(used(q) for q in part))
        A=S&active
        R=runs(orders,S-A,active)
        T=None
        if (len(R[0])+len(R[1])==len(A)+1 and len(cells(R))==len(A) and
            all(len(c&A)==1 and c-A for c in cells(R))):
            T=template(R,A)
            factor(T)
        yield part,T

def touched(orders,F,U,possible):
    touch=set()
    for q in possible:
        for axis in orders:
            for gap in cuts(axis,F-support(q),U|used(q)):
                if used(q)&set(gap):
                    touch.update(set(gap)&U)
    return touch

def potential(orders,F,U):
    # Every moving optional subset, without the other optional separators.
    return {q for j in range(len(U)+1) for D in combinations(sorted(U),j)
            for q in vertices(orders,F|set(D),set(D))}

def test(orders,F,U,O,mask):
    # Adjacent pairs in sorted U; orientations range over every possible mask
    # or omitted-candidate choice. No simulation of a probability estimate.
    assert not (F&U or U&O or O&F)
    assert all(len(axis)==len(F|U|O) and set(axis)==F|U|O for axis in orders)
    U=sorted(U)
    pairs=list(zip(U[::2],U[1::2]))
    mate={x:y for a,b in pairs for x,y in ((a,b),(b,a))}
    U=set(U)
    B=(F|U) if mask else F
    allparts=list(components(orders,B))
    candidates=[]
    for part,T in allparts:
        if not T:continue
        active=set().union(*(used(q) for q in part));A=active&B;Y=active-B
        side=A if mask else Y
        s=next(x for x in orders[0] if x in side)
        if U&active=={s}:
            candidates.append((T,active,A,Y,s))
    if not candidates:return []
    if mask:
        V=potential(orders,F,U)
        touched_set=touched(orders,F,U,V)
    else:
        V=set().union(*(p for p,t in allparts))
        touched_set=set().union(*(used(q) for q in V))
    good=[]
    for T,active,A,Y,s in candidates:
        if mate[s] in touched_set:continue
        R=runs(orders,B-A,active)
        if mask:
            if runs(orders,F-A,active)!=R:continue
            owner={(x,y) for c in cells(R) for x in c&A for y in c-A}
            if any(not q<=owner and
                   len(regions(runs(orders,F-A-support(q),active|used(q))))==1 for q in V):
                continue
            off=erased(T)
        else:
            off=project(R,A,Y-{s})
        good.append((T,active,s,off))
    if not good:return []
    assert len({z for _,_,s,_ in good for z in (s,mate[s])})==2*len(good)
    D={}
    for orientation in product(*pairs):
        keep=set(orientation)
        S=(F|keep) if mask else F
        h=orders if mask else tuple(tuple(x for x in axis if x not in U-keep) for axis in orders)
        D[frozenset(keep)]=list(components(h,S))
    for T,active,s,off in good:
        ons=Counter({T:1})
        for keep,parts in D.items():
            if s not in keep:continue
            opposite=D[keep-{s}|{mate[s]}]
            c1=Counter(t for p,t in parts if t)
            c2=Counter(t for p,t in opposite if t)
            assert c1+off==c2+ons
            def exterior(parts):
                return {(p,t) for p,t in parts if not any(used(q)&active for q in p)}
            assert exterior(parts)==exterior(opposite)
    return [(size(T),factor(T),sum(off.values()),len(good)) for T,active,s,off in good]

def frames():
    # Deterministic finite tests of the switch identities (not of asymptotic
    # abundance). The identities work for arbitrary disjoint frame sizes.
    data=Counter()
    F={0,1,2};U={3,4};O={5}
    for optional in combinations(range(6),2):
        for outside in range(6):
            if outside in optional:continue
            fixed=iter(range(3))
            X=tuple(5 if x==outside else (3+optional.index(x) if x in optional else next(fixed))
                    for x in range(6))
            for Y in permutations(range(6)):
                for mask in (False,True):
                    out=test((X,Y),F,U,O,mask)
                    for b,d,off,count in out:
                        data[mask,b,d,off,count]+=1
    print('six-label frames, switches (host flag,cost,factor,off count,simultaneous):',sorted(data.items()))
    # Selected larger fixtures, including a simultaneous two-switch frame
    # and one whose forest after mark deletion has two components.
    fixtures=[
        (11,2,(3,8,5,7,10,9,11,13,0,14,6,1,2,12,4),
              (6,5,11,13,1,9,8,10,12,7,3,2,4,0,14)),
        (11,2,(8,1,4,9,11,0,13,14,6,3,10,5,7,2,12),
              (4,11,13,8,3,0,14,5,9,2,1,10,6,12,7)),
        (11,2,(3,11,0,13,14,8,4,2,10,1,15,7,9,12,5,6),
              (0,14,4,7,6,12,2,5,11,1,13,15,9,3,8,10)),
        (11,2,(5,11,0,13,14,4,1,15,3,6,9,8,10,2,12,7),
              (5,10,8,9,0,14,7,6,3,11,13,1,15,2,4,12)),
        (11,2,(2,5,11,13,0,14,4,12,3,7,9,6,10,8,1,15),
              (8,6,0,14,5,12,7,2,4,10,3,9,11,13,1,15)),
        (12,4,(7,9,8,4,1,5,12,16,11,13,10,0,15,2,14,17,6,3),
              (13,6,1,10,3,0,12,16,2,5,7,14,17,8,4,15,9,11)),
    ]
    for k,u,X,Y in fixtures:
        F=set(range(k));U=set(range(k,k+u));O=set(range(k+u,len(X)))
        assert sorted(X)==sorted(Y)==list(range(len(X)))
        out=test((X,Y),F,U,O,True)
        assert out
        print('fixed host',len(X),'labels:',sorted(out))

if __name__=='__main__':
    mobius()
    frames()
    print('finite diagnostics passed')

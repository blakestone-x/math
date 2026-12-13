"""Independent weak-gap octagon census. Python 3.10+, assertions on.
Direct 6/28 subsets, degree profiles, truncated single multiplicities,
explicit surviving unit rows, alternating versus noncrossing E diagonals.
"""
from itertools import combinations, product
from collections import Counter
from math import comb
A=range(8)
allpairs=set(combinations(A,2))
def pair(x,y):
    return (min(x,y),max(x,y))
def powers(xs,lo):
    for k in range(lo,len(xs)+1):
        for t in combinations(xs,k):yield set(t)
def between(x,a,b,n=8):
    return 0<(x-a)%n<(b-a)%n
def blocked(e,f):
    return not set(e)&set(f) and between(e[0],*f)==between(e[1],*f)
def exchange(e,f):
    a,b,c,d=sorted(e+f)
    return {(a,c),(b,d)}
conf={e:{f for f in allpairs if blocked(e,f)} for e in allpairs}
def degree_components(D):
    sets={x:{x} for x in A}
    deg=Counter()
    for x,y in D:
        c=sets[x]|sets[y]
        for k in c:sets[k]=c
        deg[x]+=1;deg[y]+=1
    return tuple(sorted((''.join(map(str,sorted(deg[x] for x in s))) for s in set(map(frozenset,sets.values()))),key=len))
profiles={('11','111223'),('112','11222'),('11','112222'),('1122','1122')}
def shape(D):
    return tuple(sorted(D))
def representatives():
    for D in combinations(sorted(allpairs),6):
        if any(conf[e].intersection(D) for e in D):continue
        if degree_components(D) not in profiles:continue
        if any(shape(pair((b+s*x)%8,(b+s*y)%8) for x,y in D)<D
               for b in A for s in (-1,1)):continue
        yield set(D)

def links(x,D):
    return {k for k in A if pair(x,k) in D}
def six(D,M,J):
    # Choose an ordered walk through two adjacent selected pairs first.
    for uv,vw in product(J,repeat=2):
        if len(set(uv)&set(vw))!=1:continue
        u,=set(uv)-set(vw);w,=set(vw)-set(uv);v,=set(vw)&set(uv)
        for f,q,o in product(links(u,D),links(v,D),links(w,D)):
            seq=[u,v,w,f,q,o]
            R=set(seq)
            if len(R)!=6:continue
            if sum(set(e)<=R for e in D)!=3:continue
            if pair(f,q) not in J:continue
            if {uv,vw,pair(f,q)}&(D|M):continue
            if not {pair(u,q),pair(v,f)}&M:continue
            # Exactly one winding in either orientation.
            if sum((x-y)%8 for x,y in zip(seq,seq[1:]+seq[:1])) in (8,40):
                return True
    return False
def masks(D):
    hide=set()
    for x in A:
        mates=sorted(links(x,D),key=lambda y:(y-x)%8)
        hide.update(mates[1:-1])
    active=sorted(set(A)-hide)
    sides={pair(x,y) for x,y in zip(active,active[1:]+active[:1])}
    ordinary={s for s in sides if not links(s[0],D)&links(s[1],D)}
    assert len(ordinary)==4
    pool={e for e in allpairs-D if all(exchange(e,f)<=D for f in conf[e]&D)}
    for M in powers(pool,5):
        if any(not exchange(e,f)&D for e in M for f in M&conf[e]):continue
        for J in powers(ordinary,9-len(M)):
            if six(D,M,J):yield None
            else:
                assert not hide and not (M|D)&sides
                yield M,J

def ledger(D,M,J):
    pred=lambda a:(a-1)%8
    succ=lambda a:(a+1)%8
    left={k:pair(pred(k),k) for k in A}
    right={k:pair(k,succ(k)) for k in A}
    hi={k:links(k,D|M) for k in A}
    guard={}
    for k in A:
        l=succ(k)
        common=links(k,D)&links(l,D)
        if common:guard[right[k]]=common;continue
        mates=[(x,y) for x in links(k,D) for y in links(l,D)
               if y==succ(x)]
        (x,y),=mates
        assert {pair(x,l),pair(y,k)}&M
        guard[right[k]]={x,y}
    sides=set(right.values())
    order={}
    extension={}
    for k in A:
        u=[(k+h)%8 for h in range(1,8)]
        idx=[r for r,v in enumerate(u) if v in hi[k]]
        assert max(idx)-min(idx)==len(idx)-1 and 0<min(idx)<=max(idx)<6
        order[k]={u[min(idx)-1],u[max(idx)+1]}
        pre,post=[],[]
        for t in links(k,M):
            if pair(pred(k),t) in D:pre.append(t)
            if pair(succ(k),t) in D:post.append(t)
        assert len(pre+post)==len(links(k,M)) and max(len(pre),len(post))<=1
        assert set(pre+post)==links(k,M)
        extension[k]=(pre,post)
    basis={pair(x,y) for x in A for y in order[x] if x in order[y]}
    for i in range(1+len(M)+len(J)-9):
        assert i==0 or (i==1 and set.union(*(set(z) for z in J))==set(A))
        required=11-i-len(J)
        weight=0
        for code in product(range(3),repeat=8):
            excess=required-sum(code); free=code.count(2)
            if excess<0 or (excess and not free):continue
            multiplicity=comb(free+excess-1,excess) if free else 1
            weight+=multiplicity
            support={}; candidates=set(basis); singles=[[] for k in A]
            high={k:set(hi[k]) for k in A}; double={};need={}
            def new(members,flank,gate):
                u=8+len(support);support[u]=high[u]=members
                for w in members:high[w].add(u)
                for x in flank:candidates.add((x,u))
                need[u]=gate
                return u
            for k in A:
                for _ in range(code[k]):
                    gates=set()
                    for e in sides-J:
                        if k in e:gates.update(guard[e])
                    singles[k].append(new({k},[pred(k),succ(k)],gates))
                if right[k] in J:
                    double[right[k]]=new(set(right[k]),[pred(k),succ(succ(k))],guard[right[k]])
            for x,y in combinations(support,2):
                if support[y]&need[x] and support[x]&need[y]:candidates.add((x,y))
            # Compute the actual ends of each row after erasing all highs
            # to each possible target. Work on directed incidences.
            incident={x:set() for x in high}
            for x,y in candidates:incident[x].add(y);incident[y].add(x)
            for k in A:
                pre,post=extension[k]
                row=pre+([double[left[k]]] if left[k] in J else [])+singles[k]
                if right[k] in J:row.append(double[right[k]])
                row+=post
                assert set(row)==high[k]-links(k,D)
                for t in set().union(*(incident[x] for x in row)):
                    keep=[x for x in row if x not in high[t]]
                    if not keep:continue
                    for p,x in enumerate(keep):
                        if p not in (0,len(keep)-1) or (t==pred(k) and p) or (t==succ(k) and p!=len(keep)-1):
                            incident[x].discard(t)
            C={(x,y) for x,y in candidates if y in incident[x] and x in incident[y]}
            score=len(C)+2*i
            assert score<=20
            if score<20:
                yield 'small',multiplicity
                continue
            inside=[e for e in C if e[0]>=8]
            if any(len(set(a+b))==4 and sum(a[0]<z<a[1] for z in b)!=1
                   for a,b in combinations(inside,2)):
                assert degree_components(D)==('11','112222')
                yield 'separated',multiplicity
                continue
            assert degree_components(D)==('1122','1122')
            inv=[]
            for w,n,r,s,v in ((0,1,4,5,3),(3,2,7,6,0)):
                if not {pair(w,r),pair(n,s)}<=D:continue
                if not {pair(w,s),pair(n,r)}<=M:continue
                if not {pair(w,n),pair(r,s)}<=J:continue
                if any((n,x) in C and pair(x,y) in C for x in singles[w] for y in singles[v]):inv.append(w)
            assert inv
            yield ('radial',tuple(inv)),multiplicity
        assert weight==comb(required+7,7)

stats=Counter()
for D in representatives():
    n=m=0
    for res in masks(D):
        n+=1
        if res is not None:
            m+=1
            for reason,num in ledger(D,*res):
                stats[reason]+=num
    print(''.join(f'{x}{y}' for x,y in shape(D)),n,m)
print('Classes',stats)
assert stats['small']==132944 and stats['separated']==16 and sum(stats.values())==132990

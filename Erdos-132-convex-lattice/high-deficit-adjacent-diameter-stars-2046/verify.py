"""Finite diagnostics, not a reduction to regular polygons.
Only directed slots for noninternal polygon pairs at d are checked here,
not geometric realizability of abstract mark and charge patterns.
"""
from collections import Counter
from itertools import combinations, product


def words(m):
    # In the diameter-cycle order of an odd regular polygon take runs of
    # 1,2,3 retained sites with positive missing gaps. Start at a 3-run.
    # Enumeration is intentionally redundant, including opposite orientations.
    def grow(taken, left, h, forks, last):
        if left==0:
            if h>=4 and forks>=2 :
                yield taken
            return
        if left<2 or 3*(4-h)+max(0,2-forks)>left:
            return
        j=m-left
        for run in (1,2,3):
            for used in range(run+1,left+1):
                yield from grow(taken+tuple(range(j,j+run)),left-used,
                                h+(run!=1),forks+(run==3),last if run==1 else run)
    for used in range(4,m+1):
        yield from grow((0,1,2),m-used,1,1,3)


def cyclic(m, word, counts):
    k=(m-1)//2
    S=sorted(x*k%m for x in word)
    def span(x,y):
        return min((x-y)%m,(y-x)%m)
    pairs={l:set() for l in (k,k-1,k-2)}
    for x,y in combinations(S,2):
        l=span(x,y)
        if l in pairs:
            pairs[l].add((x,y))
    D,one,d=(pairs[j] for j in (k,k-1,k-2))
    if not one or not d:
        return
    mate={x:set() for x in S}
    for x,y in D:
        mate[x].add(y)
        mate[y].add(x)
    A=sorted(x for x in S if mate[x])
    F=set(S)-set(A)
    seam=set()
    # Directed seam adjacencies in polar order.
    for x in A:
        if len(mate[x])==2:
            y,z=mate[x]
            if A[(A.index(y)+1)%len(A)]!=z:
                y,z=z,y
            assert A[(A.index(y)+1)%len(A)]==z
            seam.add((y,z))
    first=next(x for x in A if len(mate[x])==2)
    line=A[A.index(first):]+A[:A.index(first)]
    blocks=[]
    for x in line:
        if blocks and (blocks[-1][-1],x) in seam:
            blocks[-1].append(x)
        else:
            blocks.append([x])
    h=len(blocks)//2
    assert h>=4 and len(blocks)==2*h
    fork=[]
    for j in range(h):
        L,R=blocks[j],blocks[j+h]
        assert all(y in mate[x] for x in L for y in R)
        fork.append(len(L)+len(R)==3)
    if not any(fork[j] and fork[j-1] for j in range(h)):
        return
    for j in range(h):
        if not fork[j] or not fork[(j+1)%h]:
            continue
        p,q=blocks[j],blocks[j+1]
        counts['parallel' if len(p)==len(q) else 'opposed']+=1
    fork_count=sum(fork)
    assert fork_count==len(seam)>=2
    counts['two' if fork_count==2 else 'many']+=1
    counts['triples']+=sum(fork[j-1] and fork[j] and fork[(j+1)%h] for j in range(h))
    cuts={(x,y) for x,y in one if x in F and y in F}
    C={x for e in cuts for x in e}
    H=sorted(set(A)|C)
    counts['cuts']+=len(cuts)
    def between(x,y,z):
        return 0<(y-x)%m<(z-x)%m
    gaps=[]
    internal=set()
    for j,G in enumerate(blocks):
        a,b=G[-1],blocks[(j+1)%(2*h)][0]
        gaps.append([a]+[x for x in C if between(a,x,b)]+[b])
    for j in range(h):
        for x,y in product(gaps[j],gaps[j+h]):
            internal.add(tuple(sorted((x,y))))
    assert cuts<=internal
    used=set()
    special=Counter()
    for x,y in d:
        if x not in H or y not in H or (x,y) in internal:
            continue
        slots=[]
        for p,q in ((x,y),(y,x)):
            for inc in (-1,1):
                w=H[(H.index(p)+inc)%len(H)]
                if w in A and span(q,w)==k-1:
                    assert (w,p) not in used
                    used.add((w,p))
                    slots.append((w,p))
        nseam=sum((u,v) in seam or (v,u) in seam for u,v in slots)
        assert (len(slots),nseam) in ((2,0),(1,1))
        counts['seam' if nseam else 'ordinary']+=1
        if nseam:
            a,b=slots[0]
            other=x if y==b else y
            special[other]+=1
    for v in special.values():
        assert v<=2
        counts['shared_assignment']+=v==2
    # A transversal fixing the two facing leaves at any ordinary center
    # must retain the labels of both of its immediate side slots.
    for j in range(h):
        if fork[j]:
            continue
        keep=set()
        for x in (blocks[j][0],blocks[j+h][0]):
            keep.update((A[(A.index(x)+1)%len(A)],A[A.index(x)-1]))
        for y,z in seam:
            assert not {y,z}<=keep
        counts['ordinary_centers']+=1


def coefficients():
    for idx in range(11):
        c,e,i,h,s,v,l,a,f,j,r=[int(idx==z) for z in range(11)]
        n=2*h+s+c+e+i
        unit=c+e+3*(h-v)-l-a+f+j+r
        third=c-(h-v)+a+2*h+s+e+2*i+2*v-f-j+s-r
        assert unit+third==2*n-l
    for t in range(1,10001):
        assert max(0,t-2)-(t>=3)==max(0,t-3)



def guards():
    from fractions import Fraction as F
    from math import isqrt
    # G(a,b)<=max(0,b-a/4), from sqrt(1+t)<=1+t/2.
    # tan C = (t+s)/(1-ts), t=a/sqrt(4-(a-b)^2),
    # s=sqrt((2-sqrt(1+ab))/(2+sqrt(1+ab))).
    def lower(q):
        return F(isqrt(q.numerator*10**20//q.denominator),10**10)
    def upper(q):
        return lower(q)+F(1,10**10)
    h=12
    best=0
    for i,j in product(range(h),repeat=2):
        A,B=F(i,h),F(j,h)
        a,b=A+F(1,h),B+F(1,h)
        r=lower(1+A*B)
        t=a/lower(4-max((a-B)**2,(b-A)**2))
        s=upper((2-r)/(2+r))
        assert 1-t*s>0
        best=max(best,max(0,b-A/4)*(t+s)/(1-t*s))
    assert best<1
    # psi/2 tangent term uses strict psi<pi/3 and tan C<=sqrt(3).
    print("Guard B rectangles and product upper (millionths)",h*h,1+int(10**6*best))
    # Integer doubled spare units for a shared junction.
    for b,w in product(range(3),range(2)):
        z=2 if b==2 and w==1 else 0
        assert 8-2*(b+1+w)+z>=2


if __name__=='__main__':
    guards()
    coefficients()
    counts=Counter()
    for m in range(15,24,2):
        for w in words(m):
            cyclic(m,w,counts)
    print('regular-polygon bookkeeping diagnostics')
    for key in ('two','many','parallel','opposed','triples','ordinary_centers','cuts','ordinary','seam','shared_assignment'):
        print(key,counts[key])
    print('coefficient and pruning arithmetic identities passed')

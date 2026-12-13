"""Exact local diagnostics; only the proof establishes the theorem."""
from collections import Counter
from fractions import Fraction as F
from itertools import product,combinations


def geometry():
    # Three actual diameter configurations at D=1, *before* renormalizing
    # their second largest length to 1. These do not assert unit richness.
    def cs(t):
        return (1-t*t)/(1+t*t),2*t/(1+t*t)
    for a,b,branch in [(40,7,1),(40,82,2),(55,112,3)]:
        c,s=cs(F(a,100))
        g,t=cs(F(b,1000))
        points=dict(Q=(0,0),U=(1,0),P=(1-g,t),V=(g,t),
                    T=((1-c)/2,s/2),t=((1+c)/2,-s/2),
                    R=((1-c)/2,-s/2),r=((1+c)/2,s/2),
                    A=(F(1,2),F(1,2)),B=(F(1,2),-F(1,2)))
        q={frozenset((i,j)):sum((x-y)**2 for x,y in zip(points[i],points[j]))
           for i,j in combinations(points,2)}
        lengths=sorted(set(q.values()),reverse=True)
        assert lengths[0]==1 and len(q)==45 and min(lengths)>0
        assert {k for k,w in q.items() if w==1}=={
                frozenset(k) for k in ('PU','UQ','QV','Tt','Rr','AB')}
        assert 2*lengths[1]>=lengths[0]+lengths[2]
        rank=lengths.index(q[frozenset("PV")])
        assert min(rank,3)==branch
        print("ten-site hinge, PV",["", "=1", "=d", "<d"][branch],
              "rescaled rank squares",*[str(q/lengths[1]) for q in lengths[:3]])

    for j,k in product(range(1,18),range(1,100)):
        p=F(j,100)
        t=F(k,100)*(1-p)  # x^2
        assert ((1+t/2)**2-t*(3-p)*(1-t/(4*(1+p)))==
                (1-t)**2+p*t*(1-t/(1+p))>0)
        assert p*p/3<p
    print("angular square identities at delta=p",17*99)


# In the diameter-cycle order of an odd regular polygon take an initial
# retained run of length 4, all other runs length 1 or 2, positive gaps.
# Enumeration is intentionally redundant. Distinct chord order is exact;
# no conclusion about all profiles follows from these samples.
def words(m):
    # In the diameter-cycle order of an odd regular polygon take runs of
    # 1,2,3 retained sites with positive missing gaps. Start at a 3-run.
    # Enumeration is intentionally redundant, including opposite orientations.
    def grow(taken, left, h):
        if left==0:
            if h>=4 :
                yield taken
            return
        if left<2 or 3*(4-h)>left:
            return
        j=m-left
        for run in (1,2):
            for used in range(run+1,left+1):
                yield from grow(taken+tuple(range(j,j+run)),left-used,
                                h+(run!=1))
    for used in range(5,m+1):
        yield from grow((0,1,2,3),m-used,1)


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
    assert len(seam)==2
    first=next(x for x in A if all((y,x) not in seam for y in A))
    line=A[A.index(first):]+A[:A.index(first)]
    blocks=[]
    for x in line:
        if blocks and (blocks[-1][-1],x) in seam:
            blocks[-1].append(x)
        else:
            blocks.append([x])
    h=len(blocks)//2
    assert h>=4 and len(blocks)==2*h
    hinge=next(j for j,G in enumerate(blocks[:h]) if len(G)==2)
    assert len(blocks[h+hinge])==2
    outer={pair for pair in seam|{(v,u) for u,v in seam} if len(mate[pair[0]])==1}
    inward={pair for pair in seam|{(v,u) for u,v in seam} if len(mate[pair[0]])==2}
    assert len(outer)==len(inward)==2
    counts['sets']+=1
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
        if set(slots)&outer:
            assert len(slots)==nseam==1
            counts['outer']+=1
        elif set(slots)&inward:
            assert (len(slots),nseam)==(2,1)
            counts['inward']+=1
        else:
            assert (len(slots),nseam)==(2,0)
            counts['ordinary']+=1


def ledger():
    for idx in range(13):
        c,e,i,h,v,l,a,f,j,s,u,chi,k=[int(idx==z) for z in range(13)]
        n=2*h+2*k+c+e+i
        unit=c+e+3*(h-v)-l-a+f+j+s+u
        third=c-(h-v)+a+2*h+2*k+e+2*i+chi+2*v-f-j+2*k-s-u-chi
        assert unit+third==2*n-l
    # Local abstract signs. The proof establishes why the enforced
    # restrictions hold; these masks check the terminal arithmetic.
    count=0
    for branch,selected in product(range(3),range(3)):
        # 0: PV<d, 1: PV=d, 2: PV=1; selected = 1:J or 2:J'.
        sigma=int(selected>0)
        for a,b in product(range(4),repeat=2):
            # 0 unused, 1 ordinary single, 2 polygon, 3 home junction
            if branch!=2 and max(a,b)>1:
                continue
            if branch==2 and ((selected==1 and b) or (selected==2 and a)):
                continue
            val=0
            for side,kind in enumerate((a,b),start=1):
                cost=(-1,1,0,1)[kind]
                if branch==0 and selected==side and kind:
                    cost-=1
                if branch==1 and kind:
                    cost-=1+int(bool(a and b and selected==side))
                if branch==2 and kind in (1,3):
                    cost-=1
                val+=cost
            assert val<=2-sigma-2*int(bool(branch))
            count+=1
    print("inward account masks",count)


if __name__=='__main__':
    geometry()
    ledger()
    counts=Counter()
    for m in range(15,26,2):
        for w in words(m):
            cyclic(m,w,counts)
    print("odd-polygon slot diagnostics")
    for name in ("sets","cuts","ordinary","outer","inward"):
        print(name,counts[name])

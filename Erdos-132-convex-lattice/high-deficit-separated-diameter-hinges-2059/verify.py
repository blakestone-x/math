"""Independent-of-coordinate slot tests and exact loss identities.
Masks diagnose combinatorial conditions, not geometric realizability.
"""
from collections import Counter
from itertools import combinations, product


def abstract():
    # One row runs through the component cycle; the other follows it.
    # O, forks on either row, or hinges in either diagonal orientation.
    types={
        'O': ((0,0),),
        'S': ((0,0),(1,0)),
        's': ((0,0),(0,1)),
        'W': ((0,0),(1,0),(1,1)),
        'w': ((0,0),(0,1),(1,1)),
    }
    masks=shared=both=0
    for h in (4,5):
        for sig in product(types,repeat=h):
            o=sig.count('O')
            s=sum(x in 'Ss' for x in sig)
            w=h-s-o
            sizes=[1+max(x[row] for x in types[t])
                   for row in (0,1) for t in sig]
            assert sum(sizes)==2*h+s+2*w
            cyc=[(i,x) for i,k in enumerate(sizes) for x in range(k)]
            crossing=[(x,y) for x,y in zip(cyc,cyc[1:]+cyc[:1])
                      if x[0]!=y[0]]
            assert 3*s+8*w<=2*len(cyc)
            for choice in product(*(types[x] for x in sig)):
                removed={(i,x) for i,x in cyc if x!=choice[i%h][i//h]}
                assert len(removed)==s+2*w
                lost=[u for x,y in crossing if x in removed and y in removed
                      for u in (x,y)]
                assert len(set(lost))==len(lost)<=s+2*w
                assert s+3*w+len(lost)//2<=len(cyc)
                masks+=1
            if any(t in 'Ww' and (sig[i-1]!='O' or sig[(i+1)%h]!='O')
                   for i,t in enumerate(sig)):
                continue
            slots=set()
            for j,t in enumerate(sig):
                if t!='O':
                    continue
                neighbors={ (j-1)%h, (j+1)%h }
                if all(sig[i] in 'Ww' for i in neighbors):
                    shared+=1
                    both+=h==4 and w==2
                keep={}
                for k in (j,j+h):
                    assert sizes[k]==1
                    for off in (-1,1):
                        i=(k+off)%(2*h)
                        x=sizes[i]-1 if off<0 else 0
                        assert (k,i,x) not in slots
                        slots.add((k,i,x))
                        keep[i]=(i,x)
                assert len(keep)==4
                for i in neighbors:
                    # Both facing endpoints on this neighbor form a diameter.
                    assert (keep[i][1],keep[i+h][1]) in types[sig[i]]
            assert len(slots)==4*o
    assert shared and both
    print("all survival masks",masks,"isolated shared centers",shared,
          "including h=4 alternating centers",both)


def words(m):
    # Odd polygon diameter-cycle order, start with a hinge.
    # Nontrivial runs of 4 have neighboring nontrivial runs of 2.
    def grow(taken,left,h,w,last):
        if left==0:
            if h>=4 and last==2 and w>=2:
                yield taken
            return
        if left<2 or 3*(4-h)+2*max(0,2-w)>left:
            return
        j=m-left
        for run in (1,2,3,4):
            if run>2 and last!=2:
                continue
            for used in range(run+1,left+1):
                yield from grow(taken+tuple(range(j,j+run)),left-used,
                                h+(run!=1),w+(run==4),
                                last if run==1 else run)
    for used in range(5,m+1):
        yield from grow((0,1,2,3),m-used,1,1,4)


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
    comp=[len(blocks[j])+len(blocks[j+h]) for j in range(h)]
    assert comp.count(4)>=2
    count=0
    for j,c in enumerate(comp):
        if c==4:
            assert comp[j-1]==comp[(j+1)%h]==2
        if c==2 and comp[j-1]==comp[(j+1)%h]==4:
            count+=1
    counts["shared"]+=count
    counts["alternating"]+=h==4 and count==2
    counts["withfork"]+=3 in comp
    outer={pair for pair in seam|{(v,u) for u,v in seam} if len(mate[pair[0]])==1}
    inward={pair for pair in seam|{(v,u) for u,v in seam} if len(mate[pair[0]])==2}
    assert len(inward)==2*comp.count(4)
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


def arithmetic():
    for idx in range(15):
        c,e,i,h,s,w,v,l,a,f,j,t,z,u,chi=[int(idx==r) for r in range(15)]
        n=2*h+s+2*w+c+e+i
        unit=c+e+3*(h-v)-l-a+f+j+t+z+u
        third=c-(h-v)+a+2*h+s+2*w+e+2*i+chi+2*v-f-j+s-t+2*w-z-u-chi
        assert unit+third==2*n-l
    for t in range(1,10001):
        assert max(0,t-2)-(t>=3)==max(0,t-3)


if __name__=='__main__':
    arithmetic()
    abstract()
    counts=Counter()
    for m in range(17,26,2):
        for w in words(m):
            cyclic(m,w,counts)
    print("odd-polygon slot diagnostics")
    for name in ("sets","shared","alternating","withfork","cuts","ordinary","outer","inward"):
        print(name,counts[name])

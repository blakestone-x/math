"""Exact incidence screen for two bare P4s, one occupied jump.
Python 3.10+, no extensions. Each bit represents one of the 3^a single codes.
Forbidden groups are subsets of the selected d-pair candidates, never guesses
that these distances occur. Theorem and coverage argument in theorem.md.
Adapted from the one-occupied hinge-star checker of batch 2225; no pruning
or order floor is used here.
"""
if not __debug__:
    raise RuntimeError("Run without -O")
from itertools import combinations, product
from collections import Counter
def sub(s):
    return [frozenset(v) for k in range(len(s)+1) for v in combinations(s,k)]
def pair(x,y):return tuple(sorted((x,y)))

def pos(row,word):
    """Build a short representative for one of the six endpoint patterns."""
    a='PQABUVCF'
    D=['PU','QU','QV','AC','BF']+[['BC'],['AF']][row]
    r,s,l,m='QAVC'
    vacant=['PV','BP','FU',['AF','BC'][row]]
    g,k=['x0'],['y0']
    cuts=set([(g[0],k[0])])
    for t in word:
        if t!='Y':g.append('x'+str(len(g)))
        if t!='X':k.append('y'+str(len(k)))
        cuts.add((g[-1],k[-1]))
    end=[(r,k[0]),(l,g[0]),(s,k[-1]),(m,g[-1])]
    H=[]
    for w in a:
        H.append(w)
        if w==r:H.extend(g)
        if w==l:H.extend(k)
    return a,D,vacant,g,k,cuts,end,H

def geom(p,U,W):
    """External H pairs by reciprocal flanks on the compressed polygon."""
    a,D,vac,g,k,cut,end,H=p
    starts=[c[0] for c in end]
    r,l,s,m=starts
    inner={pair(x,y) for x in [r]+g+[s] for y in [l]+k+[m]}
    order={w:H[i+1:]+H[:i] for i,w in enumerate(H)}
    hi={w:set() for w in H}
    mate={w:set() for w in H}
    for x,y in D:mate[x].add(y);mate[y].add(x)
    for x,y in D+list(U)+list(W)+list(cut):
        hi[x].add(y);hi[y].add(x)
    left={};right={};fl={}
    for t,R in order.items():
        left[t]=next(i for i,s in enumerate(R) if s in hi[t])
        right[t]=len(R)-1-next(i for i,s in enumerate(R[::-1]) if s in hi[t])
        assert right[t]-left[t]+1==len(hi[t])
        assert left[t]>=1 and right[t]+1<len(R)
        fl[t]={R[left[t]-1],R[right[t]+1]}
    potential={pair(u,w) for u in H for w in fl[u] if u in fl[w]}
    return potential-inner,order,hi,mate

def screen(prob,units,arms,junc,tag):
    """Fix row, cut shape, arms, active units and junctions. Vary all singles."""
    a,D,vac,g,k,cut,end,H=prob
    ext,order,hi,mate=geom(prob,units,arms)
    N={w:order[w][0] for w in H};P={w:order[w][-1] for w in H}
    miss={w for w,t in end if (w,t) not in arms}
    gap={w+N[w] for w in a if N[w] in a}
    seam={z for z in gap if mate[z[0]]&mate[z[1]]}
    blank=gap-seam
    assert blank=={'BU','FP'} and seam=={'PQ','UV','AB','CF'}
    # T,S,O,R,M,N,X,Y,J,J',K,L in the local table. X,Y are a real cut.
    circuits=[('P','Q','U','V','F','B',g[0],k[0],'PQ','UV','FP','BU')]
    if tag==0:
        circuits.append(('F','C','B','A','P','U',k[-1],g[-1],'CF','AB','FP','BU'))
    else:
        circuits.append(('B','A','F','C','U','P',g[-1],k[-1],'AB','CF','BU','FP'))
    off=set()
    for t,h,o,r,m,n,x,y,j,jp,K,L in circuits:
        assert mate[t]=={o} and mate[r]=={h} and o in mate[h] and m in mate[n]
        assert set(j)=={t,h} and set(jp)=={o,r} and set(K)=={t,m} and set(L)=={o,n}
        assert x in hi[y] and h not in hi[m] and o not in hi[n] and t not in hi[m]
        assert {P[h],N[h]}=={t,x} and {P[o],N[o]}=={r,n}
        if m in hi[o]:off.add(j)
        if y in hi[h]:off.add(jp)
    ctrl={z:mate[z[0]]&mate[z[1]] for z in seam}
    if units & {'BP','FU'}:
        ctrl.update({z:set(next(iter(blank-{z}))) for z in blank})
    root={z:set(z) for z in sorted(junc)}
    for w in a:root[w+'-']={w};root[w+'+']={w}
    for z,S in root.items():
        hi[z]=S
        for w in S:hi[w].add(z)
    tests={z:[] for z in hi}
    for w in a:
        block=[t for t in order[w] if t in hi[w]]
        bm=[i for i,t in enumerate(block) if t in mate[w]]
        row=block[:min(bm)]+[z for z in (P[w]+w,w+'-',w+'+',w+N[w]) if z in root]+block[max(bm)+1:]
        assert set(row)==hi[w]-mate[w]
        for i,z in enumerate(row):tests[z].append((w,set(row[:i]),set(row[i+1:])))
    # For each endpoint, store all pairs of erasure-blocker sets.
    def check(x,y):
        reasons=[]
        for z,t in ((x,y),(y,x)):
            for w,before,after in tests[z]:
                lo=before-hi[t];up=after-hi[t]
                if t==N[w]:lo={'always'}
                if t==P[w]:up={'always'}
                if lo and up:reasons.append((lo,up))
        return x,y,reasons
    # Each end of an E pair requires a free bound or a controller.
    def relax(z):
        if z in junc:return [ctrl.get(z,set(a))]
        w=z[0]
        if w in miss:return [set('QAVC')] + [ctrl[x] for x in seam-junc if w in x]
        return [ctrl.get(x,set(a)) for x in gap-junc if w in x]
    def facing(z,t):
        # Disjoint-four-centre test only for a single facing a single.
        return (t in junc and z not in junc and z[0] in miss) or any(
                c&root[t] for c in relax(z))
    ee=[check(z,t) for z,t in combinations(root,2)
        if z not in off and t not in off and (z[0] in 'ABUV')!=(t[0] in 'ABUV')
        and facing(z,t) and facing(t,z)]
    he=[check(w,z) for w in H for z in root
        if w in (P[z[0]],N[z[-1] if z in junc else z[0]])
        and (z not in ctrl or root[z]&mate[w] or hi[w]&ctrl[z])]
    hh=[check(x,y) for x,y in ext]
    rem=len(units)-(len(gap)-len(junc))-len(miss)
    assert rem>=0
    special=len(g)==len(k)==1 and not miss
    # With all arms and c=2 charge the two legs as individual possibilities.
    if special:
        hh.extend([(x,y,[]) for x,y in ('QC','AV')])
    F={x:allmask for x in H+list(junc)+['always']}
    F.update(selected)
    def present(S):
        mask=0
        for x in S:mask |= F[x]
        return mask
    def candidate(q):
        x,y,tests=q
        ok=F[x]&F[y]
        for left,right in tests:ok &= ~(present(left)&present(right))
        return ok
    possible={}
    for q in hh+he+ee:
        e=pair(q[0],q[1])
        assert e not in possible
        possible[e]=candidate(q)
    possible={e:M for e,M in possible.items() if M}
    # Signed score after cancelling c: starting distribution is indexed
    # by minus the number of retained singles.
    shift=rem+len(miss)-1-int(special)-len(a)-len(junc)
    ordinary=(rem==1 and not miss and len(junc)==5
              and not units&{'BP','FU'} and not blank<=junc)
    paired=rem==2 and miss in (set('QV'),set('AC'))
    shift+=int(ordinary or paired)
    bars={j+shift:M for j,M in dist.items()}
    def add(col):
        nonlocal bars
        if not col:return
        new={}
        for j,m in bars.items():
            if m&col:new[j+1]=new.get(j+1,0)|(m&col)
            if m&~col:new[j]=new.get(j,0)|(m&~col)
        bars=new
    for X in possible.values():add(X)
    union=0
    for value in bars.values():
        assert not union & value
        union |= value
    assert union==allmask
    stats[tag,'rows']+=3**len(a)
    if max(bars)<1:return
    stats[tag,'max']=max(stats[tag,'max'],max(bars))
    edges=set(possible)
    pc=[e for e in edges if e[0] in root and e[1] in root]
    bad=set();linked=set();extra=set()
    def block(*pairs,to=None):
        group=frozenset(pair(*p) for p in pairs)
        if group<=edges:(bad if to is None else to).add(group)
    # Local conflicts. A tuple involving an unselected junction is inert:
    # its necessary edges are absent from the candidate universe.
    if special and {'BP','FU'}<=units and blank<=junc:
        block(('Q','C'),('A','V'))
    for t,h,o,r,m,n,x,y,j,jp,K,L in circuits:
        if t not in hi[r] and {j,jp}<=junc:
            for w,b,c in [(h,t,x),(o,r,n)]:
                for z in (w+'-',w+'+'):block((z,b),(z,c))
        if special:
            block(('Q','C'),('A','V'),(jp,y))
        if m in hi[o] and blank<=junc:
            if n in hi[t]:block((m,j),(h,K))
            else:block((t,n),(m,j),(h,K),to=linked)
        if t in hi[r] and y in hi[h] and x in hi[r]:
            if m in hi[o]:
                for u in (h+'-',h+'+'):
                    chain=[(o,x),(y,jp),(m,j),(t,u),(u,x)]
                    block(*chain,(h,K),to=linked)
                    if n in hi[t]:
                        for v in (o+'-',o+'+'):
                            block(*chain,(v,r),(v,n),to=linked)
            if n in hi[t]:
                block((o,x),(y,jp),(r,L),to=extra)
    # Opposite d-shifted contacts with both marks, or with neither mark.
    if {'BP','FU'}<=units:
        for t,n,m,u in [('F','U','P','B'),('P','B','F','U')]:
            for a1,a2 in product('-+',repeat=2):
                block((t+a1,m),(n+a2,u),(t+a1,n+a2),to=extra)
    if not units&{'BP','FU'}:
        for w,side,adjacent in [('U','B','V'),('B','U','A') if tag==0 else ('F','P','C')]:
            for pivot in (w+'-',w+'+'):
                tight=[(pivot,side),(pivot,adjacent)]
                for side1,side2 in [('FP','BU'),('BU','FP')]:
                    for t,m in (side1,side1[::-1]):
                        for z in (t+'-',t+'+'):
                            force=tight+[(z,m),(z,side2)]
                            block(*force,('B','P'),('F','U'),to=extra)
                            for zz in (m+'-',m+'+'):
                                for leg in ('BP','FU'):
                                    block(*force,(zz,t),(zz,side2),leg,to=extra)
    ring=[x for w in a for x in (w+'-',w+'+',w+N[w]) if x in root]
    def apart(y,z):
        if set(y)&set(z):return False
        r,s=sorted(ring.index(w) for w in y)
        return sum(r<ring.index(w)<s for w in z)!=1
    for y,z in combinations(pc,2):
        if apart(y,z):block(y,z)
    # At an H or E pin the H targets are extreme, any remaining
    # middle target requires a diameter to an extreme from every support.
    adj={x:set() for x in hi}
    for x,y in edges:adj[x].add(y);adj[y].add(x)
    for w,nb in adj.items():
        for t in combinations(nb,3):
            ht=[z for z in t if z in H]
            et=[z for z in t if z in root]
            if not ht or not et or not any(root[x]<=set().union(*(mate[y] for y in ht)) for x in et):
                block(*[(w,z) for z in t])
        if w in root:
            for x,y in combinations([z for z in nb if z in root],2):
                if any(root[w]-mate[z] for z in root[x]&root[y]-root[w]):
                    block((x,w),(y,w))

    def impossible(cost,groups):
        # Any surviving forbidden group requires an edge deletion.
        if cost<=0:return True
        if not groups:return False
        core=min(groups,key=len)
        return all(impossible(cost-1,[g for g in groups if e not in g]) for e in core)
    def compile_groups(groups):
        ans=[]
        for G in groups:
            occ=allmask
            for e in G:occ &= possible[e]
            if occ:ans.append((G,occ))
        return ans
    basic,first,last=map(compile_groups,(bad,linked,extra))
    for score,bits in bars.items():
        if score<1:continue
        stats[tag,'price']+=bits.bit_count()
        while bits:
            bit=bits&-bits;bits^=bit
            G=[q for q,M in basic if bit&M]
            if impossible(score,G):continue
            stats[tag,'linked']+=1
            G.extend(q for q,M in first if bit&M)
            if impossible(score,G):continue
            stats[tag,'extra']+=1
            G.extend(q for q,M in last if bit&M)
            if impossible(score,G):continue
            stats[tag,'more']+=1
            raise AssertionError((tag,score,units,arms,junc,bit.bit_length()-1))

a='PQABUVCF'
allmask=(1<<(3**len(a)))-1
selected={w+t:0 for w in a for t in '-+'}
dist=Counter()
for z,code in enumerate(product(range(3),repeat=len(a))):
    dist[-sum(code)]|=1<<z
    for w,b in zip(a,code):
        for t in '-+'[:b]:selected[w+t]|=1<<z
stats=Counter()
for tag in range(2):
    for word in ('','X','Y','B','XY','YX'):
        prob=pos(tag,word)
        a,D,vac,g,k,cut,end,H=prob
        gap={x+y for x,y in zip(H,H[1:]+H[:1]) if x in a and y in a}
        for u in sub(vac):
            for arm in sub(end):
                for js in sub(gap):
                    if len(u)>=4-len(arm)+len(gap)-len(js):
                        screen(prob,u,arm,js,tag)
    totals=tuple(stats[tag,q] for q in ('rows','price','max','linked','extra','more'))
    print('tag',tag,'codes %d positive %d max %d before linked %d before extra %d unresolved %d'%totals)
    assert totals==[(57907386,138301,4,1219,141,0),(57907386,142167,4,1302,145,0)][tag]

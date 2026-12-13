"""Exact incidence screen for a bare P4 and a star, one occupied jump.
Python 3.10+, no extensions. Each bit represents one of the 3^a single codes.
Forbidden groups are subsets of the selected d-pair candidates, never guesses
that these distances occur. See theorem.md and linked.md for the proof.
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
    a=['PQAUVB','PQAUVBF','PQACUVB'][row]
    D=['PU','QU','QV','AB']+[[],['AF'],['BC']][row]
    r,s,l,m='QAVB'
    vacant=['PV','CP' if row==2 else 'AP','FU' if row==1 else 'BU']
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
    cond=[len(g)==1,len(k)==1,(g[0],k[-1]) in cuts,(g[-1],k[0]) in cuts]
    return a,D,vacant,g,k,cuts,end,H,tuple(cond)

def geom(p,U,W):
    """External H pairs by reciprocal flanks on the compressed polygon."""
    a,D,vac,g,k,cut,end,H,cond=p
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
    return potential-inner, potential&inner,order,hi,mate

def screen(prob,units,arms,junc,tag):
    """Fix row, cut shape, arms, active units and junctions. Vary all singles."""
    a,D,vac,g,k,cut,end,H,cond=prob
    ext,_,order,hi,mate=geom(prob,units,arms)
    N={w:order[w][0] for w in H};P={w:order[w][-1] for w in H}
    miss={w for w,t in end if (w,t) not in arms}
    gap={w+N[w] for w in a if N[w] in a}
    seam={z for z in gap if mate[z[0]]&mate[z[1]]}
    blank=gap-seam
    assert len(blank)==2 and len(seam)==len(a)-4
    ctrl={z:mate[z[0]]&mate[z[1]] for z in seam}
    if units-{'PV'}:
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
        if w in miss:return [set(a)]
        return [ctrl.get(x,set(a)) for x in gap-junc if w in x]
    ee=[check(z,t) for z,t in combinations(root,2) if all(any(c&root[y] for c in relax(x)) for x,y in ((z,t),(t,z)))]
    if 'Q' not in miss:ee=[q for q in ee if 'UV' not in q[:2]]
    if vac[2] in units:ee=[q for q in ee if 'PQ' not in q[:2]]
    he=[check(w,z) for w in H for z in root if w in (P[z[0]],N[z[-1] if z in junc else z[0]]) and (z not in ctrl or root[z]&mate[w] or hi[w]&ctrl[z])]
    hh=[check(x,y) for x,y in ext]
    cnfl=[]
    for w in a:
        if len(mate[w])==2 and all(t not in hi[w] and not mate[w]&mate[t] and mate[w]-hi[t] for t in (P[w],N[w])):
            cnfl.append({(P[w],w+'-'),(N[w],w+'-')})
    if len(units-{'PV'})==2 and blank<=junc:
        for z in junc&seam:
            for t in blank:
                if set(t)&set(z):
                    x=next(iter(set(t)-set(z)));y=next(iter(set(z)-set(t)))
                    if x in hi[y] or not all(x in hi[ct] for ct in ctrl[z]): continue
                    assert all(x not in mate[ct] for ct in ctrl[z])
                    cnfl.append({(x,z),(y,t)})

    rem=len(units)-(len(gap)-len(junc))-len(miss)
    assert rem>=0
    alpha=vac[1][0]
    special=len(g)==len(k)==1 and not miss
    # With all arms and c=2 charge the two legs as individual possibilities.
    if special:
        hh.extend([(x,y,[]) for x,y in ('QB','AV')])
    # Use the original population only for two singleton cut lists.
    bound=2 if len(g)==len(k)==1 else 19
    allmask,dist,selected=sets[a, max(0,19-len(a)-len(junc)-rem-bound)]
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
    # by minus the number of retained singles (or its larger size floor).
    shift=rem+len(miss)-1-int(special)-len(a)-len(junc)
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
    if rem:
        for w in a:
            no_witness=allmask & ~present(hi[w]-set(a))
            if no_witness:assert rem==1
            add(no_witness)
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
    bad=set();linked=set();mixed=set()
    def block(*pairs,to=None):
        group=frozenset(pair(*p) for p in pairs)
        if group<=edges:(bad if to is None else to).add(group)
    for item in cnfl:block(*item)
    # Strictly subunit switch. Then the two flags proved in linked.md.
    if 'PV' not in units and {'UV','PQ'}<=junc:
        for w,z,node in (('Q','P',g[0]),('U','V',alpha)):
            for t in (w+'-',w+'+'):block((z,t),(node,t))
    if tag in (0,2) and {'BU','PV'}<=units and 'Q' not in miss and 'V' not in miss:
        for t in ('Q-','Q+'):
            rowlinks=[('U',g[0]),('UV',k[0]),('B','PQ'),('P',t),(t,g[0])]
            block(*rowlinks,('Q','BP'),to=linked)
            if vac[1] in units:
                for s in ('U-','U+'):
                    block(*rowlinks,(s,'V'),(s,alpha),to=linked)
    if tag in (0,2) and 'BU' in units and blank<=junc and vac[1] not in units:
        block((alpha,'P'),('B','PQ'),('Q','BP'),to=mixed)
    # Saturation and noncrossing disjoint E chords.
    if special:
        for seamname,t in [('UV',k[0]),('BF',k[-1]),('AC',g[-1])]:
            block(('Q','B'),('A','V'),(seamname,t))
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
    basic,first,last=map(compile_groups,(bad,linked,mixed))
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
            stats[tag,'mixed']+=1
            G.extend(q for q,M in last if bit&M)
            assert impossible(score,G),(tag,cond,units,arms,junc,bit.bit_length()-1)

# For each alphabet, tabulate the 3^a bits and the histogram of the
# negative single count with an optional lower floor from n >= 19.
sets={}
for a in ('PQAUVB','PQAUVBF','PQACUVB'):
    N=3**len(a)
    allmask=(1<<N)-1
    selected={w+t:0 for w in a for t in '-+'}
    by_size=Counter()
    for z,code in enumerate(product(range(3),repeat=len(a))):
        by_size[sum(code)]|=1<<z
        for w,n in zip(a,code):
            for t in '-+'[:n]:selected[w+t]|=1<<z
    for floor in range(20):
        dist=Counter()
        for s,M in by_size.items():dist[-max(s,floor)] |= M
        sets[a,floor]=allmask,dist,selected

stats=Counter()
for tag in range(3):
    for word in ('','X','Y','B','XY','YX'):
        prob=pos(tag,word)
        a,D,vac,g,k,cut,end,H,cond=prob
        gap={x+y for x,y in zip(H,H[1:]+H[:1]) if x in a and y in a}
        for u in sub(vac):
            for arm in sub(end):
                for js in sub(gap):
                    if len(u)>=4-len(arm)+len(gap)-len(js):
                        screen(prob,u,arm,js,tag)
    print('row',tag,'codes',stats[tag,'rows'],'positive',stats[tag,'price'],
          'max before conflicts',stats[tag,'max'],'before linked',stats[tag,'linked'],
          'before mixed',stats[tag,'mixed'],'after 0',flush=True)
print('total',sum(stats[tag,'rows'] for tag in range(3)))
assert [tuple(stats[row,key] for key in ('rows','price','max','linked','mixed'))
        for row in range(3)]==[(1014768,7630,3,101,21),
                               (3923478,36310,4,0,0),
                               (3923478,38045,4,126,30)]

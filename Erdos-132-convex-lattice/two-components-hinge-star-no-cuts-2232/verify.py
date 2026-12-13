"""Exact incidence screen for a bare P4 and a star, no occupied jumps.
Python 3.10+, no extensions. Each bit represents one of the 3^a single codes.
Forbidden groups are subsets of the counted d-pair candidates. The radius-d
lens rule uses the reserve of theorem.md section 3. See theorem.md for the proof.
"""
if not __debug__:
    raise RuntimeError("Run without -O")
from itertools import combinations, product
from collections import Counter
def sub(s):
    return [frozenset(v) for k in range(len(s)+1) for v in combinations(s,k)]
def pair(x,y):return tuple(sorted((x,y)))

def screen(tag,units,junc):
    a=['PQAUVB','PQACUVB','PQAUVBF'][tag]
    D=['PU','QU','QV','AB']+([['BC'],['AF']][tag-1] if tag else [])
    H=list(a)
    l='C' if tag==1 else 'A'
    rr='F' if tag==2 else 'B'
    jumps=[({'QA','VB'},{'QB','AV'}),({rr+'P',l+'U'},{rr+'U',l+'P'})]
    rem=len(units)+len(junc)-len(a)-1
    assert rem>=0
    order={w:H[i+1:]+H[:i] for i,w in enumerate(H)}
    hi={w:set() for w in H}
    mate={w:set() for w in H}
    for x,y in D:mate[x].add(y);mate[y].add(x)
    for x,y in D+list(units):
        hi[x].add(y);hi[y].add(x)
    left={};right={};fl={}
    for t,R in order.items():
        left[t]=next(i for i,s in enumerate(R) if s in hi[t])
        right[t]=len(R)-1-next(i for i,s in enumerate(R[::-1]) if s in hi[t])
        assert right[t]-left[t]+1==len(hi[t])
        assert left[t]>=1 and right[t]+1<len(R)
        fl[t]={R[left[t]-1],R[right[t]+1]}
    potential={pair(u,w) for u in H for w in fl[u] if u in fl[w]}
    N={w:order[w][0] for w in H};P={w:order[w][-1] for w in H}
    gap={w+N[w] for w in a if N[w] in a}
    seam={z for z in gap if mate[z[0]]&mate[z[1]]}
    blank=gap-seam
    assert len(blank)==4 and len(seam)==len(a)-4
    ctrl={z:mate[z[0]]&mate[z[1]] for z in seam}
    for gg,ll in jumps:
        if units & ll:ctrl.update({z:set(next(iter(gg-{z}))) for z in gg})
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
        return [ctrl.get(x,set(a)) for x in gap-junc if w in x]
    ee=[check(z,t) for z,t in combinations(root,2) if all(any(c&root[y] for c in relax(x)) for x,y in ((z,t),(t,z)))]
    if l+'U' in junc:ee=[q for q in ee if 'PQ' not in q[:2] or l+'U' in q[:2]]
    if 'QA' in junc:ee=[q for q in ee if 'UV' not in q[:2] or 'QA' in q[:2]]
    if rr+'U' in units:ee=[q for q in ee if 'PQ' not in q[:2]]
    if 'QB' in units:ee=[q for q in ee if 'UV' not in q[:2]]
    he=[check(w,z) for w in H for z in root if w in (P[z[0]],N[z[-1] if z in junc else z[0]]) and (z not in ctrl or root[z]&mate[w] or hi[w]&ctrl[z])]
    skew=any(len(ll&units)==1 and gg<=junc for gg,ll in jumps)
    if skew:
        he=[q for q in he if q[1] not in seam]
        ee=[q for q in ee if not seam.intersection(q[:2])]
    hh=[check(x,y) for x,y in potential]
    cnfl=[]
    for w in a:
        if len(mate[w])==2 and all(t not in hi[w] and not mate[w]&mate[t] and mate[w]-hi[t] for t in (P[w],N[w])):
            cnfl.append({(P[w],w+'-'),(N[w],w+'-')})
    for gg,ll in jumps:
        if ll<=units and gg<=junc:
            for z in junc&seam:
                for t in gg:
                    if set(t)&set(z):
                        x=next(iter(set(t)-set(z)));y=next(iter(set(z)-set(t)))
                        if x in hi[y] or not all(x in hi[ct] for ct in ctrl[z]): continue
                        assert all(x not in mate[ct] for ct in ctrl[z])
                        cnfl.append({(x,z),(y,t)})
    surplus=1 if rem>0 and gap-junc-ctrl.keys() else 0
    if surplus:assert rem==1 and len(gap-junc)==1
    allmask,dist,selected=sets[a, max(0,19-len(a)-len(junc)-rem)]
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
    # Starting score distribution indexed
    # by minus the number of retained singles (or its larger size floor).
    shift=rem+surplus-len(a)-len(junc)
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
            for _ in range(rem):add(no_witness)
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
    bad=set()
    def block(*pairs):
        group=frozenset(pair(*p) for p in pairs)
        if group<=edges:bad.add(group)
    for item in cnfl:block(*item)
    # Noncrossing independent E pairs cannot both be diameters.
    ring=[x for w in a for x in (w+'-',w+'+',w+N[w]) if x in root]
    def apart(y,z):
        if set(y)&set(z):return False
        r,s=sorted(ring.index(w) for w in y)
        return sum(r<ring.index(w)<s for w in z)!=1
    for y,z in combinations(pc,2):
        if apart(y,z):block(y,z)
    full=[g for g,ll in jumps if ll<=units and g<=junc]
    if full and {'QB','BU'}<=units:
        block(('B','PQ'),('BP','Q'));block(('B','UV'),('VB','U'))
    # Under the section 3 reserve convention at most one of the
    # uncontrolled legs needs to be paid by the counted set.
    if full and surplus:
        for gg,ll in jumps:
            if not ll&units:
                block(*[tuple(t) for t in ll])
    if not tag:
        for w,x,y,z,g,h,tt in [('A','Q','U','B','QA','AU',{'QB','BU'}),('B','P','V','A','BP','VB',{'AP','AV'})]:
            if tt<=units and (full or skew):
                block((x,h),(y,g))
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
    basic=compile_groups(bad)
    for score,bits in bars.items():
        if score<1:continue
        stats[tag,'price']+=bits.bit_count()
        while bits:
            bit=bits&-bits;bits^=bit
            G=[q for q,M in basic if bit&M]
            assert impossible(score,G),(tag,units,junc,bit.bit_length()-1,score)

# For each alphabet, tabulate the 3^a bits and the histogram of the
# negative single count with an optional lower floor from n >= 19.
sets={}
for a in ('PQAUVB','PQACUVB','PQAUVBF'):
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
    a=['PQAUVB','PQACUVB','PQAUVBF'][tag]
    leg=['PV','QB','AV','FU' if tag==2 else 'BU','CP' if tag==1 else 'AP']
    for u in sub(leg):
      for js in sub([x+y for x,y in zip(a,a[1:]+a[:1])]):
        if len(u)+len(js)>len(a):
            screen(tag,u,js)
    print('active order',a,'codes',stats[tag,'rows'],'maximum before conflicts',stats[tag,'max'],
          'positive before conflicts',stats[tag,'price'],'after 0')
print('total codes',sum(stats[tag,'rows'] for tag in range(3)))

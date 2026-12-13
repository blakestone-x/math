"""Exact incidence screen for a bare P5 and a star, no occupied jumps.
Python 3.10+, no extensions. Each bit represents one of the 3^a single codes.
Forbidden groups are subsets of the d-pair candidates. They express which
pairs cannot all be counted, not guesses that these distances occur. See theorem.md for the proof.
"""
if not __debug__:
    raise RuntimeError("Run without -O")
from itertools import combinations, product
from collections import Counter
def sub(s):
    return [frozenset(v) for k in range(len(s)+1) for v in combinations(s,k)]
def pair(x,y):return tuple(sorted((x,y)))

def impossible(cost,groups):
    # Any surviving forbidden group requires an edge deletion.
    if cost<=0:return True
    if not groups:return False
    core=min(groups,key=len)
    return all(impossible(cost-1,[g for g in groups if e not in g]) for e in core)

def populations(a,j,code,rem,smax,tag):
    # i+u<=r, s>=s', n>=19 and the priced d-pair upper bound.
    for u in range(tag*rem+1):
        for i in range(rem+1-u):
            lower=max(sum(code),19-len(a)-j-i-u)
            for s in range(lower,smax+1-rem+i+u):
                excess=s-sum(code)
                big=[x for x,v in zip(a,code) if v==2]
                for add in product(range(excess+1),repeat=len(big)):
                    if sum(add)!=excess:continue
                    singles=dict(zip(a,code))
                    for x,t in zip(big,add):singles[x]+=t
                    yield u,i,s,singles

def boundary_loss(cycle,small):
    lost=0
    for x,y in zip(cycle,cycle[1:]+cycle[:1]):
        if not (x<=y or y<=x) or x in small or y in small:lost+=1
    return lost

def minimum(tag,a,units,junc,sm,code,rem,smax,score,G,cand):
    assert sm and rem<=3
    j=len(junc)
    for u,i,s,S in populations(a,j,code,rem,smax,tag):
        stats[tag,'expanded']+=1
        n=len(a)+j+s+u+i
        # All H-band attachments require the complete mate set.
        leaves=int(bool(S['U']))+int(bool(S['V']))
        if tag:leaves+=min(2+u,S['B'])
        else:leaves+=int(bool(S['A']))+int(bool(S['B']))
        pivots=len(sm-{'AC'})+int(not u and 'AC' in sm)
        alpha=len(a)+u-leaves-pivots
        active=tag*(1+u)
        if not u and 'AC' in sm and sm-{'AC'}:
            active=0  # e_A=1 would lose at least one path attachment
        cycle=[]
        for t,x in enumerate(a):
            cycle.extend([frozenset(x)]*S[x])
            z=x+a[(t+1)%len(a)]
            if z in junc:cycle.append(frozenset(z))
        assert len(cycle)==s+j
        budget=2*i+int(i==3)-1
        if alpha+boundary_loss(cycle,set())>active+budget:continue
        stats[tag,'first']+=1
        assert not u and i in (2,3)
        assert {'PV','UW'}<=units and {'PQ','UV','QW'}<=junc
        # Joint incidence loss at all small-span seams.
        possible=False
        for both,central,fork in product(range(2),repeat=3):
            if fork and 'AC' not in sm:continue
            small=set()
            if both:small.update((frozenset('PQ'),frozenset('QW')))
            if central:small.add(frozenset('UV'))
            if fork:small.add(frozenset('AC'))
            eps=tag
            if 'AC' in sm and (both or central):eps=0
            missing=len(a)-leaves-len(small)
            if missing+boundary_loss(cycle,small)<=eps+budget:
                possible=True
        if not possible:continue
        stats[tag,'last']+=1
        assert len(units)==6 and i==3
        absent=[x+a[(t+1)%len(a)] for t,x in enumerate(a) if x+a[(t+1)%len(a)] not in junc]
        terminal.append((a,','.join(sorted(absent)),''.join(str(S[x]) for x in a),n))
        if not tag:
            # Each possible selected ordinary side has a printed 1838 reading.
            assert n==19 and junc & {'AU','VB','BP','WA'}
        else:
            # At least one of these three d-pairs is absent.
            three=frozenset([pair('AC','W'),pair('AC','U'),pair('B','Q')])
            assert three<=cand
            adjust=s-max(sum(code),19-len(a)-rem-j)+rem-i-u
            assert impossible(score-adjust,G+[three])

def screen(tag,units,junc):
    a=alphabet[tag]
    D=['PU','QU','QV','WV','AB']+(['BC'] if tag else [])
    H=list(a)
    l='C' if tag==1 else 'A'
    jumps=[({'WA','VB'},{'WB','AV'}),({'BP',l+'U'},{'BU',l+'P'})]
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
    gap={w+N[w] for w in a}
    seam={z for z in gap if mate[z[0]]&mate[z[1]]}
    blank=gap-seam
    assert len(blank)==4 and len(seam)==len(a)-4
    ctrl={z:mate[z[0]]&mate[z[1]] for z in seam}
    for gg,ll in jumps:
        if units & ll:ctrl.update({z:set(next(iter(gg-{z}))) for z in gg})
    canlow=all(len(gg&junc)<=1 for gg,ll in jumps) and all(not (hi[p]-mate[p]) for z in junc&seam for p in ctrl[z])
    if not canlow:
        def eligible(x,y):
            m=order[x].index(y)
            piece=[order[x][:m],order[x][m+1:]]
            for seg in piece:
                if seg is piece[1]:seg=seg[::-1]
                for c,b in combinations(seg,2):
                    if c in mate[b] and c not in mate[y] and b not in mate[x]:return False
            return True
        potential={q for q in potential if eligible(*q)}
    root={z:set(z) for z in sorted(junc)}
    for w in a:root[w+'-']={w};root[w+'+']={w}
    for z,S in root.items():
        hi[z]=S
        for w in S:hi[w].add(z)
    tests={z:[] for z in hi}
    for w in a:
        active=[t for t in order[w] if t in hi[w]]
        bm=[i for i,t in enumerate(active) if t in mate[w]]
        row=active[:min(bm)]+[z for z in (P[w]+w,w+'-',w+'+',w+N[w]) if z in root]+active[max(bm)+1:]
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
    # Control at the junction or at a virtual endpoint of a single.
    opp={z:set(next(iter(gg-{z}))) for gg,ll in jumps for z in gg}
    def control(x,y):
        for z in ([x] if x in junc else [z for z in gap-junc if x[0] in z]):
            if z in ctrl:
                if ctrl[z]&root[y]:return True
            elif opp[z]&root[y]:return True
            elif y in junc and set(z)&set(y):
                cap=set(y)|{P[y[0]],N[y[1]]}
                if all(cap&hi[c] for c in set(z)&set(y)):return True
        return False
    ee=[check(z,t) for z,t in combinations(root,2) if control(z,t) and control(t,z)]
    if l+'U' in junc:ee=[q for q in ee if 'PQ' not in q[:2] or l+'U' in q[:2]]
    if 'VB' in junc:ee=[q for q in ee if 'QW' not in q[:2] or 'VB' in q[:2]]
    if 'BU' in units:ee=[q for q in ee if 'PQ' not in q[:2]]
    if 'AV' in units:ee=[q for q in ee if 'QW' not in q[:2]]
    he=[check(w,z) for w in H for z in root if w in (P[z[0]],N[z[-1] if z in junc else z[0]]) and (z not in ctrl or root[z]&mate[w] or hi[w]&ctrl[z])]
    skew=any(len(ll&units)==1 and gg<=junc for gg,ll in jumps)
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
    if surplus:
        assert rem<=2 and len(gap-junc)<=2
        surplus=2 if len(gap-junc-ctrl.keys())==2 else rem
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
    # Start with the constant part of (4) minus s0, then add each
    # available edge and, when r>0, each missing isolate witness.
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
    full=any(ll<=units and gg<=junc for gg,ll in jumps)
    # Central and fork seams in E pairs.
    if not canlow:
        for e in pc:
            if 'UV' in e:block(e)
    if tag:
        for e in pc:
            if 'AC' not in e:continue
            if {'WB','BU'}<=units:block(e)
            if 'WB' in units and 'BP' in junc and 'BP' not in e:block(e)
            if 'BU' in units and 'VB' in junc and 'VB' not in e:block(e)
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

    def compile_groups(groups):
        ans=[]
        for G in groups:
            occ=allmask
            for e in G:occ &= possible[e]
            if occ:ans.append((G,occ))
        return ans
    # Expensive conflicts are only applied to positive scores.
    universal=bad.copy()
    # Middle and high: opposite d legs not both possible on a
    # jump with both ordinary junctions present.
    bad=set()
    for gg,ll in jumps:
        if not ll&units and gg<=junc:block(*[tuple(t) for t in ll])
    above=bad
    # Low and middle.
    bad=set()
    if surplus:
        for gg,ll in jumps:
            if not ll&units:block(*[tuple(t) for t in ll])
    block(('PQ','W'));block(('QW','P'))
    for e in pc:
        if 'UV' in e:block(e)
    # A site at unit distance to a mate cannot tie two
    # of the other active's unit neighbors at d.
    for w in a:
        for x,y in combinations(hi[w]-mate[w],2):
            for v in mate[w]:
                for Z in hi[v]-mate[v]:
                    if Z!=x and Z!=y and Z not in mate[w]:block((x,Z),(y,Z))
    below=bad
    bad=set()
    for e in edges:
        if set(e)&seam:block(e)
    low=bad
    # Hitting sets. L: lambda < 1/(1+D), M: between the
    # thresholds including both endpoints, H: lambda > 1/sqrt(3).
    table={'L':universal|below|low}
    if not skew:
        table['M']=universal|below|above
        if not full:table['H']=universal|above
    table={name:compile_groups(gr) for name,gr in table.items()}
    for score,bits in bars.items():
        if score<1:continue
        stats[tag,'price']+=bits.bit_count()
        while bits:
            bit=bits&-bits;bits^=bit
            for name,basic in table.items():
                G=[q for q,M in basic if bit&M]
                if impossible(score,G):continue
                stats[tag,'left',name]+=1
                code=codes[a][bit.bit_length()-1]
                deletions=max(k for k in range(score) if impossible(k,G))
                s0=max(sum(code),19-len(a)-rem-len(junc))
                smax=s0+score-deletions-1
                sm=junc&seam
                if name=='L':
                    assert not tag and not rem and sm
                    continue
                assert name=='H'
                cand={e for e in edges if bit&possible[e]}
                minimum(tag,a,units,junc,sm,code,rem,smax,score,G,cand)

# For each alphabet, tabulate the 3^a bits and the histogram of the
# negative single count with an optional lower floor from n >= 19.
sets={}
alphabet=('PQWAUVB','PQWACUVB')
codes={a:list(product(range(3),repeat=len(a))) for a in alphabet}
for a in alphabet:
    N=3**len(a)
    allmask=(1<<N)-1
    selected={w+t:0 for w in a for t in '-+'}
    by_size=Counter()
    for z,code in enumerate(codes[a]):
        by_size[sum(code)]|=1<<z
        for w,n in zip(a,code):
            for t in '-+'[:n]:selected[w+t]|=1<<z
    for floor in range(20):
        dist=Counter()
        for s,M in by_size.items():dist[-max(s,floor)] |= M
        sets[a,floor]=allmask,dist,selected

stats=Counter()
terminal=[]
for tag in range(2):
    a=alphabet[tag]
    leg=['PV','UW','WB','AV','BU','CP' if tag==1 else 'AP']
    for u in sub(leg):
      for js in sub([x+y for x,y in zip(a,a[1:]+a[:1])]):
        if len(u)+len(js)>len(a):
            screen(tag,u,js)
    assert stats[tag,'rows']==(5205060,22786353)[tag]
    print('positive after pricing', [(name,stats[tag,'left',name]) for name in 'LMH'],flush=True)
    print('active order',a,'codes',stats[tag,'rows'],'maximum before conflicts',stats[tag,'max'],
          'positive before conflicts',stats[tag,'price'],flush=True)
    print('minimum stages', [stats[tag,x] for x in ('expanded','first','last')])
print('terminal profiles:')
for profile in sorted(terminal):print(*profile)
assert len(set(terminal))==len(terminal)==8
print('total codes',sum(stats[tag,'rows'] for tag in range(2)))

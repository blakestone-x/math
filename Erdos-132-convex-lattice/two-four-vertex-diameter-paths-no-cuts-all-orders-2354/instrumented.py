"""Integer certificate for P4 + P4 with no unit cuts at any order.
Python 3.10+, standard library, assertions required. Adapted from the
single-hinge/no-cut checker in 2232. Each bit is one single-site code;
conflicts concern subsets of the counted pairs, not assumed equalities.
"""
if not __debug__:
    raise RuntimeError("Run without -O")
from itertools import combinations, product
from collections import Counter
from fractions import Fraction as F
from math import comb

def sub(s):
    return [frozenset(v) for k in range(len(s)+1) for v in combinations(s,k)]
def pair(x,y):return tuple(sorted((x,y)))

def screen(tag,units,junc):
    a='PQABUVCF'
    D=['PU','QU','QV','AC','BF',['BC','AF'][tag]]
    H=list(a)
    jumps=[({'QA','VC'},{'QC','AV'}),({'FP','BU'},{'FU','BP'})]
    # Local readings T,S,O,R,M,N,X,Y followed by the sides J,Jp,K,L.
    circuits=[('P','Q','U','V','F','B','A','C','PQ','UV','FP','BU'),
              ('V','U','Q','P','C','A','B','F','UV','PQ','VC','QA')]
    if tag==0:
        circuits.extend([('F','C','B','A','P','U','V','Q','CF','AB','FP','BU'),
                         ('A','B','C','F','Q','V','U','P','AB','CF','QA','VC')])
    else:
        circuits.extend([('B','A','F','C','U','P','Q','V','AB','CF','BU','FP'),
                         ('C','F','A','B','V','Q','P','U','CF','AB','VC','QA')])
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
    def allowed(z,t):
        def group(x):
            if x in ctrl:return ctrl[x]
            return set(a)
        if z in junc:return bool(group(z)&root[t])
        return any(group(x)&root[t] for x in gap-junc if z[0] in x)
    ee=[check(z,t) for z,t in combinations(root,2) if allowed(z,t) and allowed(t,z)]
    for t,h,o,r,m,n,x,y,j,jp,K,L in circuits:
        assert {P[t],N[t]}=={h,m} and {P[o],N[o]}=={r,n}
        assert {P[h],N[h]}=={t,x} and {P[r],N[r]}=={o,y}
        assert mate[t]=={o} and mate[r]=={h} and o in mate[h] and m in mate[n]
        assert set(j)=={t,h} and set(jp)=={o,r} and set(K)=={t,m} and set(L)=={o,n}
        assert x in mate[y] and h not in hi[m] and o not in hi[n] and t not in hi[m]
        assert h not in hi[n] and r not in hi[n] and x not in hi[o] and x not in hi[t]
        if L in junc:ee=[q for q in ee if j not in q[:2] or L in q[:2]]
        if m in hi[o]:ee=[q for q in ee if j not in q[:2]]
    he=[check(w,z) for w in H for z in root if w in (P[z[0]],N[z[-1] if z in junc else z[0]]) and (z not in ctrl or root[z]&mate[w] or hi[w]&ctrl[z])]
    skew=any(len(ll&units)==1 and gg<=junc for gg,ll in jumps)
    if skew:
        he=[q for q in he if q[1] not in seam]
        ee=[q for q in ee if not seam.intersection(q[:2])]
    hh=[check(x,y) for x,y in potential]
    surplus=len(gap-junc-ctrl.keys()) if rem else 0
    if surplus:assert rem<=2 and surplus<=2
    allmask,dist,selected=layout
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
    # by minus the number of retained singles. No population floor.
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
    bad=set(); lens=set(); reflect=set(); strengthened=set()
    def block(*pairs,to=None):
        group=frozenset(pair(*p) for p in pairs)
        if group<=edges:(bad if to is None else to).add(group)

    # Noncrossing independent E pairs cannot both be diameters.
    ring=[x for w in a for x in (w+'-',w+'+',w+N[w]) if x in root]
    def apart(y,z):
        if set(y)&set(z):return False
        r,s=sorted(ring.index(w) for w in y)
        return sum(r<ring.index(w)<s for w in z)!=1
    for y,z in combinations(pc,2):
        if apart(y,z):block(y,z)
    full=[g for g,ll in jumps if ll<=units and g<=junc]
    for t,h,o,r,m,n,x,y,j,jp,K,L in circuits:
        if t not in hi[r] and {j,jp}<=junc:
            for z in (h+'-',h+'+'):block((z,t),(z,x))
        if m in hi[o] and n in hi[t] and {K,L}<=junc:
            block((m,j),(h,K))
    if len(units)==6:
        t,h,a2,b,o,r,c,f='PQABUVCF' if not tag else 'VUBAQPFC'
        def junction(x,y):
            return x+y if x+y in gap else y+x
        force=[(f,junction(t,h)),(t,junction(c,f))]
        for left in [(a2,o),(b,r)]:
            for right in [(b,h),(c,o),(h,junction(f,t)),(c,junction(f,t))]:
                block(*force,left,right,to=reflect)
    if full:
        tight={}
        for t,h,o,r,m,n,x,y,j,jp,K,L in circuits:
            for z in (o+'-',o+'+'):
                T=[(z,r),(z,n)]
                tight[z]=T
                if t not in hi[r] or t not in hi[n]:
                    block(*T,to=strengthened)
        for u,v in combinations(tight,2):
            if v[0] in mate[u[0]]:
                block(*tight[u],*tight[v],to=strengthened)
    if full and surplus:
        for gg,ll in jumps:
            if not ll&units and len(gg&junc)<=1:
                # A payment from the unused reserve, not a geometric ban.
                block(*[tuple(t) for t in ll],to=lens)
    if {'BP','FU'}<=units:
        for t,n,m,u in [('F','U','P','B'),('P','B','F','U')]:
            for a1,a2 in product('-+',repeat=2):
                block((t+a1,m),(n+a2,u),(t+a1,n+a2))
    if not units&{'BP','FU'}:
        for w,side,adjacent in [('U','B','V'),('B','U','A') if tag==0 else ('F','P','C')]:
            for pivot in (w+'-',w+'+'):
                tight=[(pivot,side),(pivot,adjacent)]
                for side1,side2 in [('FP','BU'),('BU','FP')]:
                    for t,m in (side1,side1[::-1]):
                        for z in (t+'-',t+'+'):
                            force=tight+[(z,m),(z,side2)]
                            block(*force,('B','P'),('F','U'))
                            for zz in (m+'-',m+'+'):
                                for leg in ('BP','FU'):
                                    block(*force,(zz,t),(zz,side2),leg)
    if {'QC','AV'}<=units:
        for t,n,m,u in [('V','A','C','Q'),('C','Q','V','A')]:
            for a1,a2 in product('-+',repeat=2):
                block((t+a1,m),(n+a2,u),(t+a1,n+a2))
    if not units&{'QC','AV'}:
        for w,side,adjacent in [('Q','A','P'),('C','V','F') if tag==0 else ('A','Q','B')]:
            for pivot in (w+'-',w+'+'):
                tight=[(pivot,side),(pivot,adjacent)]
                for side1,side2 in [('VC','QA'),('QA','VC')]:
                    for t,m in (side1,side1[::-1]):
                        for z in (t+'-',t+'+'):
                            force=tight+[(z,m),(z,side2)]
                            block(*force,('Q','C'),('A','V'))
                            for zz in (m+'-',m+'+'):
                                for leg in ('QC','AV'):
                                    block(*force,(zz,t),(zz,side2),leg)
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
    basic,pivots,paid,symmetric=map(compile_groups,(bad,strengthened,lens,reflect))
    for score,bits in bars.items():
        if score<1:continue
        stats[tag,'price']+=bits.bit_count()
        while bits:
            bit=bits&-bits;bits^=bit
            G=[q for q,M in basic if bit&M]
            if impossible(score,G):continue
            stats[tag,'pivots']+=1
            G.extend(q for q,M in pivots if bit&M)
            if impossible(score,G):continue
            stats[tag,'lens']+=1
            if paid and any(M&bit for q,M in paid):paidrows[tag,surplus,rem]+=1
            G.extend(q for q,M in paid if bit&M)
            if impossible(score,G):continue
            stats[tag,'reflection']+=1
            G.extend(q for q,M in symmetric if bit&M)
            residual[tag,len(units),len(junc),surplus,score]+=1
            if not symmetric or len(units)!=6:raise ValueError("without")
            norm=lambda x: ''.join(sorted('PQABUVCF'['VUBAQPFC'.index(w)] if tag else w for w in x))
            assert set(['PQ','CF']) <= set(map(norm,junc))
            def normpair(q):return frozenset(map(norm,q))
            eq={frozenset(['F','PQ']),frozenset(['P','CF'])}
            for g,m in symmetric:
                if bit&m:
                    ed={normpair(q) for q in g}; assert eq<=ed and len(ed)==4 and any(frozenset(q) in ed for q in ['AU','BV']) and any(frozenset(q) in ed for q in ['BQ','CU',('Q','FP'),('C','FP')])
            if impossible(score,G):continue
            stats[tag,'fail']+=1
            raise AssertionError((tag,score,units,junc,bit.bit_length()-1))

def guards():
    # Exact rational margins for sections on scale, shifted and symmetric ties.
    D=F('1.12');p=F('.255');d=F('.86')
    assert D**2-1<p and d*d<1-p and D*D<2*d*d and 1/(2*d)<F('.6')
    assert (1325-1568*F('.7'))**2 < 159*327
    assert F('1.732')**2<3 and (1-D/F('1.732'))*(D+1)>F('.748')
    assert (1-F('.75')*D)*(D+1)>p
    c=F('.748'); z=F('.70')
    assert z-c/z+(1-c)/F('.8')<0
    assert F('.866')**2<F(3,4) and F('.77')**2<1-(1+p)**2/4
    assert 2*p/F('1.63')**2<F(1,2)
    assert F('.65')**2<1-(1+2*p)**2/4 and F('.7')**2<3*d*d/4
    assert 9*p+4*p*p<3 and 3*F('.2')<F('.73')
    assert (1+F('.73'))**2<4*(1-F('1.25')*F('.2'))
    assert F('.92')**2*F('1.2')>1
    assert (1+F('.686'))**2<4*(1-F('1.1316')*p)
    assert p<F('.686')*F('.372') and p<F('.505')**2
    assert (F('.222')+F('.505'))**2<1-F('.686')**2
    assert F('.222')**2+F('.314')**2>F('.38')**2

def marks(tag,a,leg):
    diameter={pair(*e) for e in ['PU','QU','QV','AC','BF',['BC','AF'][tag]]}
    def admits(x,y):
        for w,z in diameter:
            if set((x,y))&{w,z}:continue
            order=[t for t in a if t in (x,y,w,z)]
            if abs(order.index(x)-order.index(y))==2:continue
            if any(pair(order[j],order[j+2]) not in diameter for j in range(2)):
                return False
        return True
    allowed={pair(x,y) for x,y in combinations(a,2)
             if pair(x,y) not in diameter and admits(x,y)}
    assert allowed=={pair(*e) for e in leg}

guards()
a='PQABUVCF'
allmask=(1<<(3**len(a)))-1
selected={w+t:0 for w in a for t in '-+'}
dist=Counter()
for z,code in enumerate(product(range(3),repeat=len(a))):
    dist[-sum(code)]|=1<<z
    for w,n in zip(a,code):
        for t in '-+'[:n]:selected[w+t]|=1<<z
layout=allmask,dist,selected
stats=Counter();residual=Counter();paidrows=Counter()
for tag in range(2):
    leg=['PV','QC','AV','BP','FU',['AF','BC'][tag]]
    marks(tag,a,leg)
    for u in sub(leg):
        for js in sub([x+y for x,y in zip(a,a[1:]+a[:1])]):
            if len(u)+len(js)>len(a):
                screen(tag,u,js)
    assert stats[tag,'rows']==3**8*sum(comb(14,k) for k in range(9,15))
    row=tuple(stats[tag,c] for c in ('rows','max','price','pivots','lens','reflection','fail'))
    assert row==(22786353,8,295551,254,142,30,0)
    print('tag',tag,'codes %d max %d positive %d before pivots %d before lens %d before reflection %d unresolved %d'%row)
print('total codes',sum(stats[tag,'rows'] for tag in range(2)))

print(residual,paidrows)

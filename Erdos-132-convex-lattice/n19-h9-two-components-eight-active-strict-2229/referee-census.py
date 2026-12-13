"""Independent combinatorial cross-check of 2229, using strict hull station 8 as the initial inactive vertex."""
from itertools import combinations as C, product
from collections import Counter,defaultdict
from functools import lru_cache
def pair(i,j):
    return (i,j) if i<j else (j,i)
def key(D,n):
    k,r=n
    return tuple(sorted(pair((k+r*i)%9,(k+r*j)%9) for i,j in D))
V=set(range(9))
ALL=set(C(range(9),2))
def cross(t,r):
    a,b=t;u,v=r
    if a in r or b in r:return True
    return (a<u<b)!=(a<v<b)
def diag(t,r):
    x,y,z,w=sorted(t+r)
    return {(x,z),(y,w)}
def forest():
    ans=set()
    for D in C(C(range(8),2),6):
        if not all(cross(t,r) for t,r in C(D,2)):continue
        if len(set(sum(D,())))!=8:continue
        color=list(range(8))
        for i,j in D:
            x,y=color[i],color[j]
            if x==y:break
            color=[y if v==x else v for v in color]
        else:ans.add(min(key(D,n) for n in product(range(9),(1,-1))))
    return sorted(ans)
def contacts(S):
    u={r:set() for r in V}
    for a,b in S:u[a].add(b);u[b].add(a)
    return u
def fan(k,m):
    return [i for x in range(1,9) if (i:=(k+x)%9) in m]
def erasable(mate):
    return {x for v in V for x in fan(v,mate[v])[1:-1]}
def stamps(D):
    D=set(D)
    active=set(sum(D,()))
    T,=V-active
    mate=contacts(D)
    A=active-erasable(mate)
    if len(A)<7:return
    z=sorted(A)
    stats['base']+=1
    gaps={pair(x,y) for x,y in zip(z,z[1:]+z[:1])}
    pool=sorted(t for t in ALL-D if all(cross(t,r) or diag(t,r)<=D for r in D))
    incompatible={frozenset((t,r)) for t,r in C(pool,2) if not cross(t,r) and not diag(t,r)&D}
    for ne in range(3,8):
      for X in C(pool,ne):
        if any(p<=set(X) for p in incompatible):continue
        marks=contacts(X)
        S=tuple(sorted(marks[T]))
        if len(S)>2 or not A.issuperset(S):continue
        if len(S)==2 and (S not in gaps or mate[S[0]]&mate[S[1]]):continue
        ok=A.copy()
        for v in V:
            ok-=marks[v]&set(fan(v,marks[v]|mate[v])[1:-1])
        for cc in C(sorted(ok),7):
            Cset=set(cc)
            good=sorted(t for t in gaps if t!=S and Cset.issuperset(t))
            for j in range(10-ne,min(7,len(good))+1):
                for J in C(good,j):
                    stats['masks']+=1
                    for i0 in range(4):
                        if ne+(10-i0)+j<20 or j>10-i0:continue
                        ii=i0+int(len(S)==0)
                        stats['masks_i']+=1
                        if ii==4:
                            stats['four',j]+=1
                        else:stats['supported_T',len(S)]+=1
                        yield X,cc,J,S,T,ii
stats=Counter()
plan=[]
for D in forest():
    stats['orbits']+=1
    rows=list(stamps(D))
    if rows:plan.append((D,rows))
print(sorted((str(k),v) for k,v in stats.items()),flush=True)
assert (stats['orbits'],stats['base'],stats['masks'],stats['masks_i'])==(82,53,195570,264552)
@lru_cache(None)
def path_bits(n):
    # Bit s represents all breaks indexed by the nonzero n-bit mask s.
    base=1<<n
    full=((1<<base)-1)^1
    steps=[]
    for x in range(n):
        h=1<<x
        steps.append(sum(((1<<h)-1)<<j for j in range(0,base,2*h)))
    # A separation <l occurs exactly when one short direction has no break.
    ok={}
    for i in range(n):
      for j in range(n):
        a=(j-i)%n;b=(i-j)%n
        u=v=full
        for s in range(a):u &= steps[(i+s)%n]
        for s in range(b):v &= steps[(j+s)%n]
        for l in range(1,10):
            ok[i,j,l]=full & ~(u if a<l else 0) & ~(v if b<l else 0)
    cap=[0]
    for c in range(1,n+1):
        cap.append(cap[-1]|sum(1<<t for t in range(1,base) if t.bit_count()==c))
    return cap,ok
@lru_cache(None)
def closure(edges):
    adj={i:set() for i in range(8)}
    for i,j in edges:adj[i].add(j);adj[j].add(i)
    while True:
        have=sum(map(len,adj.values()))
        for a in adj:
            for b in adj[a]:
                for x,y in C(adj[a]&adj[b],2):
                    adj[x].add(y);adj[y].add(x)
        if have==sum(map(len,adj.values())):return 28-have//2
@lru_cache(None)
def convert(D,M,S,U):
    active=sorted(set(sum(D,())))
    table=[(i,r) for i in range(8) for r in (1,-1)]
    images=[]
    for start,sgn in table:
        m={u:(start+sgn*t)%8 for t,u in enumerate(active)}
        z=tuple(tuple(sorted(pair(m[x],m[y]) for x,y in p if x in m and y in m)) for p in (D,M,S,U))
        images.append((z,tuple(sorted(m.items()))))
    h,rename=min(images)
    edges=frozenset(sum(h,()))
    return h,dict(rename),edges,closure(edges)
def arrangements(b,left):
    if len(b)==1:
        yield (b[0]+left,);return
    for t in range(left+1):
        for z in arrangements(b[1:],left-t):
            yield (b[0]+t,)+z
def collect(D,rows):
    mate=contacts(D)
    siblings=set()
    for i in mate:
        F=fan(i,mate[i])
        for x,y in zip(F,F[1:]):
            if len(mate[x])+len(mate[y])==2:siblings.add(pair(x,y))
    ordA=sorted(set(sum(D,()))-erasable(mate))
    wr=[pair(x,y) for x,y in zip(ordA,ordA[1:]+ordA[:1])]
    L=8 if any(len(set(sum(m,())))==8 for m in C(D,4)) else 6
    ag=defaultdict(list)
    for M,cc,J,S,T,i in rows:
        if i==4:
            all_s=tuple(x for x in wr if x in J and mate[x[0]]&mate[x[1]])
            seed=min(all_s,key=lambda g:sum(len(mate[x])==1 for x in g))
            h,r,e,left=convert(D,M,(seed,),())
            if left:
                h,r,e,left=convert(D,M,all_s,())
                assert set(pair(r[x],r[y]) for x,y in J)=={(0,1),(1,2),(2,3),(3,5),(5,6),(6,7),(0,7)}
                assert not siblings and L==8
                charts[h+(((),),False)]+=1;stats['exception']+=1
            else:
                charts[h+(((),),True)]+=1;stats['free']+=1
        else:ag[cc,J,S,i].append(M)
    for (cc,J,S,i),marks in ag.items():
        b=11-i; target=9-2*i-int(i==3)
        j0=set(J)
        if len(S)==2:j0.add(S)
        piv={}
        for e in j0:
            same=mate[e[0]]&mate[e[1]]
            if same:
                v,=same;piv[e]=v
        force=set(piv.values())
        assert len(force)==len(piv)
        non_sib=bool(piv.keys()-siblings)
        allow=siblings-piv.keys() if non_sib else siblings
        U=sorted(set(cc)|set(S))
        need=target+1-len(allow)-len(force)
        if need>len(set.union(*(mate[t]-force for t in U))):continue
        least=[int(t in cc and t not in sum(J,()))+int(S==(t,)) for t in U]
        nf=b-sum(least)-len(j0)
        if nf<0 or need>nf+sum(min(n,len(mate[t]-force)) for n,t in zip(least,U)):continue
        bar=min(b,len(allow)+len(force)+b-len(j0)-target,8+len(allow)-target)
        if bar<1:continue
        stats['compact']+=len(marks)
        mr=[]
        for M in marks:
            blocked=any(len(mate[x])==len(mate[y])==2 and pair(p,q) in M and pair(x,q) in piv and pair(y,p) in piv
                        for x,y in D for p in mate[x]-{y} for q in mate[y]-{x})
            mr.append((M,blocked))
        cap,ok=path_bits(b)
        for count in arrangements(least,nf):
            if sum(min(t,len(mate[x]-force)) for t,x in zip(count,U))<need:continue
            stats['words2']+=1
            word=[]
            for t,(x,y) in zip(count,zip(U,U[1:]+U[:1])):
                word.extend([(x,)]*t)
                if pair(x,y) in j0:word.append(pair(x,y))
            assert len(word)==b and set(w for w in word if len(w)==2)==j0
            where=defaultdict(list)
            hot=[];matched={}
            for j,w in enumerate(word):
                for x in w:where[x].append(j)
                if w in piv:matched[piv[w]]=j
                if len(w)==1 and mate[w[0]]-force:hot.append((j,mate[w[0]]-force))
            bits=cap[bar]
            for x,y in D:
                for a in where[x]:
                    for z in where[y]:bits &= ok[a,z,3]
            if not bits:continue
            def legal(p,x):
                q=bits
                for z in where[p]:q &= ok[x,z,L-1]
                for r in mate[p]:
                    if r in matched:q&=ok[x,matched[r],L-1]
                return q
            for p,x in matched.items():bits &= legal(p,x)
            if not bits:continue
            def branch(t,bm):
                bm &= cap[min(b,max(0,len(matched)+len(hot)-t+len(allow)-target))]
                if not bm:return
                if t<len(hot):
                    h,choices=hot[t]
                    yield from branch(t+1,bm)
                    for y in choices-matched.keys():
                        mask=bm&legal(y,h)
                        if mask:
                            matched[y]=h
                            yield from branch(t+1,mask)
                            del matched[y]
                    return
                yield bm
            for mask in branch(0,bits):
                for r in range(len(allow)+1):
                    c=len(matched)+r-target
                    if c<1:continue
                    for active in C(sorted(allow),r):
                        w=mask&cap[min(b,c)]
                        if not w:continue
                        taken=set()
                        for x,y in active:
                            if x in matched and y in matched:
                                if x in taken or y in taken:w=0;break
                                taken.update((x,y))
                                if non_sib:w&=ok[matched[x],matched[y],2]
                        if not w:continue
                        for M,blocked in mr:
                            this=w
                            for x,y in M:
                                if x in matched and y in matched:this&=ok[matched[x],matched[y],L-2]
                            stats['pre']+=this.bit_count()
                            if not this:continue
                            if blocked:
                                for x,y in piv:
                                    if x in matched and y in matched and set(word[matched[x]])&set(word[matched[y]]):
                                        this&=ok[matched[x],matched[y],2]
                            if not this:continue
                            h,rename,edges,left=convert(D,M,tuple(sorted(piv)),active)
                            assert piv
                            if not left:
                                charts[h+(((),),False)]+=this.bit_count()
                                continue
                            # Try improving legs in increasing order of remaining unknowns.
                            options=defaultdict(int)
                            for bit,ends in enumerate(word):
                                if len(ends)!=2:continue
                                L0=pair(*[rename[x] for x in ends])
                                if L0 in edges:continue
                                f=closure(edges|{L0})
                                if f>=left:continue
                                for point,j in matched.items():
                                    hit=set(ends)&set(word[j])
                                    if len(hit)!=1:continue
                                    x,=hit;y,=set(ends)-hit
                                    if pair(x,point) in D and pair(y,point) in M:
                                        options[f,L0]|=this&~ok[bit,j,2]
                            for option in sorted(options):
                                found=options[option]&this
                                if found:charts[h+((option[1],),False)]+=found.bit_count()
                                this^=found
                            if this:charts[h+(((),),False)]+=this.bit_count()
charts=Counter()
for D,rows in plan:
    collect(D,rows)
print(sorted((str(k),v) for k,v in stats.items()),flush=True)
print('charts',len(charts),'records',sum(charts.values()),flush=True)
def output(g):
    return ''.join(str(a)+str(b) for a,b in g if a is not None) or '-'
def mark(x):
    return tuple(output(g) for g in x[:4])+(output(x[4]) if x[4][0] else '-',str(int(x[5])))
actual={mark(h):q for h,q in charts.items()}
import sys
expected={tuple(r.split()[:6]):int(r.split()[6]) for r in sys.stdin.read().splitlines() if r[0].isdigit()}
assert actual==expected,([i for i in actual if actual[i]!=expected.get(i)][:10],[i for i in expected if expected[i]!=actual.get(i)][:10])
print('all charts and record counts matched')

"""Independent no-cut hinge audit, numeric polygon letters. Python3 stdlib."""
import itertools as it
from collections import Counter,defaultdict
def E(u,v): return tuple(sorted((u,v)))
def sub(S):
    for r in range(len(S)+1):
        for q in it.combinations(S,r): yield set(q)

def hitcost(clauses,cost):
    if cost<=0:return True
    if not clauses:return False
    c=min(clauses,key=lambda C:(len(C),sum(not C.isdisjoint(q) for q in clauses)))
    return all(hitcost([q for q in clauses if edge not in q],cost-1)
               for edge in c)
def run(order,diam):
    n=len(order); H=range(n); A=set(H)
    p=lambda x:(x-1)%n
    t=lambda x:(x+1)%n
    at=order.index
    D={E(at(x),at(y)) for x,y in diam.split()}
    G=[set() for _ in H]
    for x,y in D:G[x].add(y);G[y].add(x)
    edges={E(x,y) for x,y in it.combinations(H,2)
           if not y in G[x] and G[x]&{p(y),t(y)} and G[y]&{p(x),t(x)}}
    assert len(edges)==5
    seam={x for x in H if G[x]&G[t(x)]}
    opp={}; legs={}
    for x in A-seam:
        y,=[y for y in A-seam if y in G[x] and t(y) in G[t(x)]]
        opp[x]=y;legs[x]={E(x,t(y)),E(t(x),y)}
    assert len(opp)==4 and set.union(*legs.values())==edges-{E(at('P'),at('V'))}
    # A site with code x+n*h is active h=0, the junction after x h=1,
    # or a retained single h=2,3. Entries of each level form separate runs of bits.
    N=3**n; B=(1<<N)-1
    M=[B]*(2*n)+[0]*(2*n)
    dist=Counter()
    for b,code in enumerate(it.product([0,1,2],repeat=n)):
        dist[sum(code)]|=1<<b
        for x,u in enumerate(code):
            if u>0:M[x+2*n]|=1<<b
            if u>1:M[x+3*n]|=1<<b
    def occ(S):
        v=0
        for x in S:v|=M[x]
        return v
    hit=Counter();tot=0
    for L in sub(sorted(edges)):
        high=[set(r) for r in G]+[set() for _ in range(3*n)]
        for u,v in L:high[u].add(v);high[v].add(u)
        for x in H:
            for y in (n+x,n+p(x),2*n+x,3*n+x):
                high[x].add(y); high[y].add(x)
        arcs={}
        for x in H:
            ext=(high[x]&A)-G[x]
            first=sorted(ext&G[p(x)]);last=sorted(ext&G[t(x)])
            assert len(first)+len(last)==len(ext) and max(len(first),len(last))<=1
            arcs[x]=first+[n+p(x),2*n+x,3*n+x,n+x]+last
        # Generate the flank and row tests once per active-unit pattern.
        all_edges={}
        for u,v in it.combinations(range(4*n),2):
            if u in high[v] or (v<n and u in G[v]):continue
            if any(y<n and not high[x]&{p(y),t(y)} for x,y in ((u,v),(v,u))):continue
            blocks=[]
            for x,y in ((u,v),(v,u)):
                for w in (high[x]&A)- (G[x] if x<n else set()):
                    row=arcs[w]; k=row.index(x)
                    left=set(row[:k])-high[y];right=set(row[k+1:])-high[y]
                    if y==p(w):right={w}
                    if y==t(w):left={w}
                    if left and right:blocks.append((left,right))
            all_edges[u,v]=blocks
        C={x:G[x]&G[t(x)] for x in seam}
        C.update({x:{y,t(y)} for x,y in opp.items() if L&legs[x]})
        for J in sub(H):
            r=len(L)+len(J)-n-1
            if r<0:continue
            tot+=N
            F=A|{x+n for x in J}|set(range(2*n,4*n))
            full={x for x,y in opp.items() if x in J and y in J and legs[x]<=L}
            skew={x for x,y in opp.items() if x in J and y in J and len(legs[x]&L)==1}
            res=int(r>0 and A-set(C)-J!=set())
            assert not res or (r==1 and len(J)==n-1 and len(full)==2)
            def allow(x,y):
                if x<n:return True
                z=x%n
                if x<2*n:
                    if z in seam and skew:return False
                    if z in C and not (C[z]&high[y] or (y<n and high[x]&G[y])):return False
                    if y>=n and z in seam and (at('P')==z or at('U')==z):
                        start=at('P')==z
                        end=at('C' if 'C' in order else 'A') if start else at('Q')
                        if end in J and y!=end+n:return False
                        if E(at('U'),at('F' if 'F' in order else 'B')) in L if start else E(at('Q'),at('B')) in L:return False
                if x>=2*n and y>=n:
                    if all(w in J or (w in C and not C[w]&high[y]) for w in (z,p(z))):return False
                return True
            pot={}
            for (x,y),block in all_edges.items():
                if x not in F or y not in F or not (allow(x,y) and allow(y,x)): continue
                m=M[x]&M[y]
                for U,V in block:
                    m &= ~(occ(U&F)&occ(V&F))
                if m:pot[x,y]=m
            # Direct sum with binary carries. Offset 32 keeps all values nonnegative.
            bits=[0]*8
            def add(val,mask):
                s=val
                for i in range(8):
                    if s&1:
                        w=mask;j=i
                        while w:
                            w,bits[j]=w&bits[j],w^bits[j];j+=1
                    s>>=1
            for s,m in dist.items():
                add(32+r+res-n-len(J)-max(s,19-n-len(J)-r),m)
            for m in pot.values():add(1,m)
            for x in H:
                add(r,B&~occ((high[x]&F)-A))
            idx=bits[5]& (bits[4]|bits[3]|bits[2]|bits[1]|bits[0])
            assert not bits[7] and not bits[6]
            if not idx: continue
            bad=set()
            def forbid(*args):
                clause=frozenset(E(x,y) for x,y in args)
                if clause<=pot.keys():bad.add(clause)
            if res:
                for x,lg in legs.items():
                    if not lg&L:forbid(*lg)
            for x in H:
                if len(G[x])==2 and not high[x]&{p(x),t(x)} and all(
                    not G[x]&G[w] and G[x]-high[w] for w in (p(x),t(x))):
                    forbid((p(x),x+2*n),(t(x),x+2*n))
                for l,rgt in ((x,p(x)),(p(x),x)):
                    j,q=(t(x),p(x)) if x==l else (p(x),t(x))
                    if l in full and rgt in seam and j not in high[q] and all(
                        E(j,k) in L for k in C[rgt]):
                        forbid((j,n+rgt),(q,n+l))
            if full and E(at('Q'),at('B')) in L and E(at('U'),at('B')) in L:
                for x in [at('P'),at('V')]:forbid((p(x),n+x),(t(x),n+p(x)))
            if n==6 and (full or skew):
                for x in [at('A'),at('B')]:
                    if all(E((x+3)%6,z) in L for z in [p(x),t(x)]):forbid((p(x),n+x),(t(x),n+p(x)))
            def arc(x):return 3*(x%n)+{1:2,2:0,3:1}[x//n]
            EE=[(x,y) for x,y in pot if x>=n]
            for (x,y),(u,v) in it.combinations(EE,2):
                if len({x,y,u,v})<4:continue
                a,b=sorted([arc(x),arc(y)])
                if (a<arc(u)<b)==(a<arc(v)<b):forbid((x,y),(u,v))
            adj=defaultdict(set)
            for x,y in pot:adj[x].add(y);adj[y].add(x)
            for w,T in adj.items():
                for Q in it.combinations(T,3):
                    possible=set.union(set(),*(G[x] for x in Q if x<n))
                    if not any(high[x]<=possible for x in Q if x>=n):forbid(*[(w,q) for q in Q])
                if w>=n:
                    for x,y in it.combinations(T-A,2):
                        if any(high[w]-G[z] for z in ((high[x]&high[y])-high[w])):forbid((w,x),(w,y))
            while idx:
                bit=idx&-idx;idx-=bit
                score=-32+sum(1<<j for j,m in enumerate(bits) if m&bit)
                hit[score]+=1
                used={e for e,m in pot.items() if m&bit}
                assert hitcost([g for g in bad if g<=used],score)
    print(order,tot,sorted(hit.items()), sum(hit.values()),'none remaining')
for T,D in [('PQAUVB','PU QU QV AB'), ('PQACUVB','PU QU QV AB BC'), ('PQAUVBF','PU QU QV AB AF')]:run(T,D)

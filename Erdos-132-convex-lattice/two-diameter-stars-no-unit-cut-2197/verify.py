"""No-cut incidence certificate. Python 3.8+, integers only."""
from itertools import combinations,product
def test(A,D,jumps,seams,legs,junc):
    n=len(A)
    def step(w,k): return A[(A.index(w)+k)%n]
    mate={w:set() for w in A}
    fore={w:[] for w in A}; aft={w:[] for w in A}
    high={w:set() for w in A}
    def mark(u,v):
        high[u].add(v);high[v].add(u)
    for x,y in D:
        mate[x].add(y);mate[y].add(x)
        mark(x,y)
    for x,y in legs:
        mark(x,y)
        for w,z in ((x,y),(y,x)):
            assert (step(z,1) in mate[w])^(step(z,-1) in mate[w])
            (fore if step(z,1) in mate[w] else aft)[w].append(z)
    flank={w:{step(z,k) for z in high[w] for k in (-1,1)}-high[w]-{w} for w in A}
    poly=[(w,z) for w,z in combinations(A,2) if w in flank[z] and z in flank[w]]
    ctrl={x:{w} for x,w in seams.items()}
    for x,y,a,b in jumps:
        if a in legs or b in legs:
            for u,v in ((x,y),(y,x)): ctrl[u]={v,step(v,1)}
    rem=len(legs)+len(junc)-n-1
    if rem and len(ctrl)<n: assert len(junc)==n
    J={w:w+step(w,1) for w in junc}
    S={w:[w+'0',w+'1'] for w in A}
    E={z:(z[0],z[1]) for z in J.values()}
    E.update({z:(w,) for w,s in S.items() for z in s})
    for z,q in E.items():
        high[z]=set()
        for w in q: mark(z,w)
    lists={}
    for w in A:
        assert max(len(fore[w]),len(aft[w]))<=1
        p=step(w,-1)
        lists[w]=fore[w]+([J[p]] if p in J else [])+S[w]+([J[w]] if w in J else [])+aft[w]
        assert set(lists[w])==high[w]-mate[w]
    loc={z:[] for z in high}
    bit={z:1<<i for i,z in enumerate(high)}
    for w,L in lists.items():
        for i,z in enumerate(L): loc[z].append((w,L[:i],L[i+1:]))
    def filt(x,y):
        tests=[]
        for x0,y0 in ((x,y),(y,x)):
            for w,P,Q in loc[x0]:
                l=sum(bit[t] for t in P if t not in high[y0])
                r=sum(bit[t] for t in Q if t not in high[y0])
                if y0==step(w,-1): r=-1
                if y0==step(w,1): l=-1
                if l and r: tests.append((l,r))
        return (bit[x]|bit[y],tests)
    def ok(x,y):
        w=E[x][0]
        cand=[w] if len(E[x])==2 else [v for v in (step(w,-1),w) if v not in J]
        return any(t not in ctrl or ctrl[t].intersection(E[y]) for t in cand)
    aa=[filt(x,y) for x,y in poly]
    ae={w:[] for w in A}
    for x,a in E.items():
        for y in (step(a[0],-1),step(a[-1],1)):
            if x in J.values() and a[0] in seams and seams[a[0]] not in high[y]: continue
            ae[y].append((x,filt(x,y)))
    ee=[(x,y,filt(x,y)) for x,y in combinations(E,2) if ok(x,y) and ok(y,x)]
    whole=sum(bit[w] for w in list(A)+list(J.values()))
    blank=[w for w in A if w not in J and step(w,-1) not in J]
    def price(code):
        order,tests=code
        if order&mask!=order: return 0
        for l,r in tests:
            if l&mask and r&mask:return 0
        return 1
    best=0
    for counts in product(range(3),repeat=n):
        mask=whole+sum(bit[x] for w,k in zip(A,counts) for x in S[w][:k])
        slots=sum(not bit[S[w][0]]&mask for w in blank)
        ca=sum(map(price,aa))
        links={y:[x for x,c in rows if price(c)] for y,rows in ae.items()}
        cb=2*n if n==5 or len(legs)==4 else sum(min(2,len(Z)) for Z in links.values())
        if n==6 and cb==12 and len(junc)==6 and len(legs)==3 and 'UV' not in legs:
            assert all(len(Z)==2 for Z in links.values())
            if any(S[w][0] in links[step(w,-1)] and S[w][0] in links[step(w,1)] for w in ('U','V')):
                cb-=1
            else:
                assert sum(counts)>=6
        deg={}
        for x,y,code in ee:
            if price(code):
                deg[x]=1+deg.get(x,0);deg[y]=1+deg.get(y,0)
        cc=sum(min(d,2) for d in deg.values())//2
        if n==6 and len(legs)==4 and len(junc)==6:
            assert {(x,y) for x,y,code in ee if price(code)}<={('BU','VP'),('QA','UV')}
            cc=min(cc,1)
        if len(junc)==n and n==6:
            edges=[(x,y) for x,y,c in ee if price(c)]
            assert all(x in J.values() and y in J.values() for x,y in edges)
            while cc>0:
                def testsub(S):
                    for y in J.values():
                        hits=[x if t==y else t for x,t in S if y in (x,t)]
                        if len(hits)<2:continue
                        for a,b in combinations(hits,2):
                            for w in set(a)&set(b):
                                if set(y)-mate[w]:return False
                    return True
                if any(testsub(S) for S in combinations(edges,cc)):break
                cc-=1
        extra=rem*(2+slots) if n==6 else (7 if len(junc)==4 and rem==2 else 2*rem)
        total=ca+cb+cc+extra-max(sum(counts)+n+len(junc)+rem-19,0)
        if n==5: assert ca+cb+cc+extra<=19
        best=max(best,total)
    return best
both=('PQABUV',['PU','QU','AV','BV'],[('Q','U','QV','UA'),('B','V','PB','UV')],{'P':'U','A':'V'})
one=('PQAUV',['PU','QU','AV'],[('Q','U','QV','UA'),('A','V','PA','UV')],{'P':'U'})
for case in (both,one):
    A=case[0]; n=len(A)
    for k in (4,3,2,1):
        for j in range(n+1+(n==5)-k,n+1):
            results=[test(*case,legs,junc)
                     for legs in combinations([x for a,b,s,t in case[2] for x in (s,t)],k)
                     for junc in combinations(A,j)]
            print(n,k,j,len(results)*3**n,max(results))
            assert max(results)<=19

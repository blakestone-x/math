"""Exact remaining-incidence certificate for the one-occupied-jump theorem.
Python 3.8+, integers only. Compressed lists retain first/last cut and single sites.
"""
from itertools import product,combinations
from collections import Counter
def test(A,D,edges,vac,ctrl,size,arms,legs,junc,mode):
    R,S,L,M=edges
    X=['x'] if size[0]==1 else ['x','z']
    Y=['y'] if size[1]==1 else ['y','t']
    H=list(A);H[H.index(R)+1:H.index(R)+1]=X;H[H.index(L)+1:H.index(L)+1]=Y
    def nb(x,k): return H[(H.index(x)+k)%len(H)]
    act=list(A)
    high={w:set() for w in H}; mate={w:set() for w in H}
    fore={w:[] for w in act};aft={w:[] for w in act}
    def mark(u,v): high[u].add(v);high[v].add(u)
    for x,y in D:
        mark(x,y);mate[x].add(y);mate[y].add(x)
    for x,y in legs:
        mark(x,y)
        for w,z in ((x,y),(y,x)):
            assert (nb(z,1) in mate[w])^(nb(z,-1) in mate[w])
            (fore if nb(z,1) in mate[w] else aft)[w].append(z)
    XA=[(R,Y[0]),(S,Y[-1]),(L,X[0]),(M,X[-1])]
    for i in arms:
        x,y=XA[i];mark(x,y);(aft if i%2==0 else fore)[x].append(y)
    for x,y in [(X[0],Y[0]),(X[-1],Y[-1])]:mark(x,y)
    if mode==1:mark(X[0],Y[-1])
    if mode==2:mark(X[-1],Y[0])
    # Both vacant legs appear as external pairs unless already high.
    flank={w:{nb(z,k) for z in high[w] for k in (-1,1)}-high[w]-{w} for w in H}
    internal={frozenset([x,y]) for x in [R]+X+[S] for y in [L]+Y+[M]}
    poly=[(x,y) for x,y in combinations(H,2) if x in flank[y] and y in flank[x] and frozenset([x,y]) not in internal]
    ctrl=ctrl.copy()
    if legs:
        for x,y in (vac,vac[::-1]):ctrl[x]={y,nb(y,1)}
    J={w:w+nb(w,1) for w in junc}
    Z={w:[w+'0',w+'1'] for w in act}
    E={z:(z[0],z[1]) for z in J.values()}
    E.update({z:(w,) for w,s in Z.items() for z in s})
    for z,q in E.items():
        high[z]=set()
        for w in q:mark(z,w)
    lists={}
    for w in act:
        assert max(len(fore[w]),len(aft[w]))<=1
        p=nb(w,-1)
        lists[w]=fore[w]+([J[p]] if p in J else [])+Z[w]+([J[w]] if w in J else [])+aft[w]
        assert set(lists[w])==high[w]-mate[w],(lists[w],w,high[w],mate[w])
    loc={z:[] for z in high}
    bit={z:1<<i for i,z in enumerate(high)}
    for w,Lst in lists.items():
        for i,z in enumerate(Lst):loc[z].append((w,Lst[:i],Lst[i+1:]))
    def filt(x,y):
        tests=[]
        for x0,y0 in ((x,y),(y,x)):
            for w,P,Q in loc[x0]:
                l=sum(bit[t] for t in P if t not in high[y0])
                r=sum(bit[t] for t in Q if t not in high[y0])
                if y0==nb(w,-1): r=-1
                if y0==nb(w,1): l=-1
                if l and r: tests.append((l,r))
        return (bit[x]|bit[y],tests)
    broken={w for w,z in XA if z not in high[w]}
    def ok(x,y):
        w=E[x][0]
        if len(E[x])==2:cand=[w]
        else:
            if w in broken:return True
            cand=[v for v in (nb(w,-1),w) if v not in J and v in act and nb(v,1) in act]
        return any(t not in ctrl or ctrl[t].intersection(E[y]) for t in cand)
    aa=[(x,y,filt(x,y)) for x,y in poly]
    ae={w:[] for w in H}
    for x,a in E.items():
        for y in (nb(a[0],-1),nb(a[-1],1)):
            if len(a)==2 and a[0] in ctrl and not set(a)&mate[y] and not ctrl[a[0]]&high[y]:continue
            ae[y].append((x,filt(x,y)))
    ee=[(x,y,filt(x,y)) for x,y in combinations(E,2) if ok(x,y) and ok(y,x)]
    whole=sum(bit[w] for w in H+list(J.values()))
    def price(code):
        order,tests=code
        if order&mask!=order:return 0
        for l,r in tests:
            if l&mask and r&mask:return 0
        return 1
    a=len(A);j=len(junc);f=4-len(arms)
    rem=2-((2-len(legs))+(a-2-j)+f)
    tau=int(not f and sum(size)==2)
    best=-100
    for code in product(range(3),repeat=a):
        mask=whole+sum(bit[x] for w,k in zip(act,code) for x in Z[w][:k])
        pa=[(x,y) for x,y,c in aa if price(c)]
        pb={y:[x for x,c in v if price(c)] for y,v in ae.items()}
        pc=[(x,y) for x,y,c in ee if price(c)]
        deg=Counter(x for p in pc for x in p)
        paid=set()
        def conflict(q,x,w,z):
            if w not in pb[q] or z not in pb[x]:return 0
            if len(pb[q])>2 or len(pb[x])>2:return 0
            group={(q,w),(x,z)}
            assert len(group)==2 and not paid&group
            paid.update(group)
            return 1
        mc=sum(min(len(v),2) for v in pb.values())
        for w in act:
            if len(mate[w])==2 and all(z not in high[w] and not mate[w]<=high[z] for z in (nb(w,1),nb(w,-1))):
                mc-=conflict(nb(w,1),nb(w,-1),Z[w][0],Z[w][0])
        bad=set()
        for x,y in pc:
            for t,q in ((x,y),(y,x)):
                for h,w in pc:
                    if (h,w)==(x,y) or t not in (h,w):continue
                    other=h if t==w else w
                    if any(v not in E[t] and not set(E[t])<=mate[v] for v in set(E[other])&set(E[q])):
                        if deg[t]==2:bad.add(t)
        ec=sum(min(v,1 if x in bad else 2) for x,v in deg.items())//2
        if len(legs)==2 and set(vac)<=set(junc):
            for v,z in [('PQ','U'),('AB','V')]:
                if v not in J.values():continue
                for w,q in zip(v,v[::-1]):
                    for x in (nb(w,-1),nb(w,1)):
                        if x not in A or x==q or x not in high[z]:continue
                        W=next(y for y in J.values() if set(y)=={w,x})
                        assert q not in high[x]
                        mc-=conflict(q,x,W,v)
        cc=len(pa)+mc+ec+rem+int(rem*f>0)+tau+f-(a+j+sum(code)+1)
        if not legs and {tuple(sorted(p)) for p in pa}>= {tuple(sorted((vac[i],nb(vac[1-i],1)))) for i in (0,1)}:
            assert len(junc)==a-2
            cc-=int(ec>sum(not {'PQ','AB'}&{u,v} for u,v in pc))
        if sum(size)==2:cc-=max(0,19-(a+j+sum(code)+2+rem))
        best=max(cc,best)
    return best
cases=[('PQABUV',['PU','QU','AV','BV'],'QAUV','BV',{'P':{'U'},'A':{'V'}}),('PQABUV',['PU','QU','AV','BV'],'BUVP','QU',{'P':{'U'},'A':{'V'}}),('PQAUV',['PU','QU','AV'],'QAUV','AV',{'P':{'U'}})]
def gen(CASE=cases, sizes=((1,1),(1,2),(2,1),(2,2))):
    for i,case in enumerate(CASE):
        A,D,edges,vac,ctrl=case
        J=vac+''.join(ctrl)
        full=[vac[0]+A[(A.index(vac[1])+1)%len(A)],vac[1]+A[(A.index(vac[0])+1)%len(A)]]
        for size in sizes:
            for f in range(3):
                for arms in combinations(range(4),4-f):
                    for e in range(f,3):
                        for legs in combinations(full,e):
                            for j in range(len(J)-e+f,len(J)+1):
                                for junc in combinations(J,j):
                                    for mode in range(3 if sum(size)==4 else 1):
                                        yield (i,size,arms,legs,junc,mode),test(*case,size,arms,legs,junc,mode)
counts=Counter()
worst={}
for (i,size,arms,legs,junc,mode),value in gen():
    key=(i,len(legs),4-len(arms))
    counts[key]+=3**len(cases[i][0])
    worst[key]=max(worst.get(key,-100),value)
    assert value<=0
print('row active_units missing_arms masks max_excess')
for key in sorted(counts):print(*key,counts[key],worst[key])
print('total', sum(counts.values()))

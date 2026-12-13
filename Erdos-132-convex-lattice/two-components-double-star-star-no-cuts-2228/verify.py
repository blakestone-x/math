"""Exact remaining-incidence certificate for the no-cut double star plus star theorem.
Python 3.8+, integers only. Compressed lists retain extreme single sites.
"""
if not __debug__: raise RuntimeError("Run without -O")
from itertools import product,combinations
from collections import Counter
def test(A,D,vac,ctrl,legs,junc,small=False):
    jump=('QV',vac)
    H=list(A)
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
    flank={w:{nb(z,k) for z in high[w] for k in (-1,1)}-high[w]-{w} for w in H}
    poly=[(x,y) for x,y in combinations(H,2) if x in flank[y] and y in flank[x]]
    ctrl=ctrl.copy()
    full=[]
    for v in jump:
        nt=sum((x+nb(y,1) in legs) for x,y in (v,v[::-1]))
        if nt:
            for x,y in (v,v[::-1]):ctrl[x]={y,nb(y,1)}
        if nt==2 and set(v)<=set(junc):full.append(v)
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
    def ok(x,y):
        w=E[x][0]
        if len(E[x])==2:cand=[w]
        else:
            cand=[v for v in (nb(w,-1),w) if v not in J and v in act and nb(v,1) in act]
        return any(t not in ctrl or ctrl[t].intersection(E[y]) for t in cand)
    aa=[(x,y,filt(x,y)) for x,y in poly]
    ae={w:[] for w in H}
    for x,a in E.items():
        for y in (nb(a[0],-1),nb(a[-1],1)):
            if len(a)==2 and a[0] in ctrl and not set(a)&mate[y] and not ctrl[a[0]]&high[y]:continue
            ae[y].append((x,filt(x,y)))
    ee=[(x,y,filt(x,y)) for x,y in combinations(E,2) if ok(x,y) and ok(y,x)]
    # A hinge seam cannot tie E if its pivot has an active unit extension.
    outside=[v for v in act if v in 'UQ' and (high[v]-mate[v])&set(H)]
    ee=[(x,y,c) for x,y,c in ee if not any(t in J.values() and t[0] not in vac+"QV" and next(iter(ctrl[t[0]])) in outside for t in (x,y))]
    if vac[0] in J:ee=[(x,y,z) for x,y,z in ee if not ('PQ' in (x,y) and J[vac[0]] not in (x,y))]
    if 'Q' in J:ee=[(x,y,z) for x,y,z in ee if not ('UV' in (x,y) and J['Q'] not in (x,y))]
    skew=any(set(vv)<=set(junc) and sum((x+nb(y,1)in legs) for x,y in (vv,vv[::-1]))==1 for vv in jump)
    if small or skew:
        def keep(z):return len(E[z])==1 or E[z][0] in 'QV'+vac
        ee=[(x,y,c) for x,y,c in ee if keep(x) and keep(y) and not any(set((x,y))=={J[t] for t in v} for v in full if small)]
        ae={w:[(x,c) for x,c in v if keep(x)] for w,v in ae.items()}
    whole=sum(bit[w] for w in H+list(J.values()))
    def price(code):
        order,tests=code
        if order&mask!=order:return 0
        for l,r in tests:
            if l&mask and r&mask:return 0
        return 1
    a=len(A);j=len(junc)
    rem=len(legs)-(a-j)-1
    choices=[kk for kk in product(range(5),repeat=2) if 1<=sum(kk)<=rem+1 and small==any(k and t in junc for k,t in zip(kk,'PU'))]
    if not choices:return
    counts[len(A),len(legs),j,small]+=3**a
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
            if w not in 'UQ' and len(mate[w])==2 and all(z not in high[w] and not mate[w]<=high[z] for z in (nb(w,1),nb(w,-1))):
                mc-=conflict(nb(w,1),nb(w,-1),Z[w][0],Z[w][0])
        bad=set()
        for x,y in pc:
            for t,q in ((x,y),(y,x)):
                for h,w in pc:
                    if (h,w)==(x,y) or t not in (h,w):continue
                    other=h if t==w else w
                    if any(v not in E[t] and not set(E[t])<=mate[v] for v in set(E[other])&set(E[q])):
                        if deg[t]==2:bad.add(t)
        for p in pc:
            for x,y in (p,p[::-1]):
                if x not in ('Q0','Q1','U0','U1'):continue
                Yz=E[y]
                t,w=('U','V') if x.startswith('Q') else ('Q','P')
                if Yz==(t,) and deg[x]==2 and any((w,)==E[k if z==x else z] for z,k in pc if x in (z,k)):
                    bad.add(x)
        ec=sum(min(v,1 if x in bad else 2) for x,v in deg.items())//2
        if ec==len(pc):
            for Jk,w in [('PQ','U'),('UV','Q')]:
                if set(combinations((Jk,w+'0',w+'1'),2))<=set(pc):
                    ec-=1
                    break
        if full:
            for v,z in [('PQ','U'),('UV','Q'),('BF','A'),('AC','B')]:
                if v not in J.values():continue
                for w,q in zip(v,v[::-1]):
                    for x in (nb(w,-1),nb(w,1)):
                        if x not in A or x==q or x not in high[z] or x in high[q] or x in mate[z]:continue
                        W=next((y for y in J.values() if set(y)=={w,x}),None)
                        if not any(set((x,w))==set((t,nb(t,1))) for vv in full for t in vv): continue
                        if W not in J.values():continue
                        mc-=conflict(q,x,W,v)
        zeros=sum(1 for w,k in zip(act,code) if not k and w not in J and nb(w,-1) not in J)
        cc=len(pa)+mc+ec+rem*(1+zeros)-(a+j+sum(code))
        cc-=max(0,19-(a+j+sum(code)+rem+1))
        if cc<-3:
            best=max(best,cc+3)
            continue
        base=cc-int(('P','V') in pa)+1
        def direct(w,z):return len(pb[z])<=2 and any(w in E[t] and (z,t) not in paid for t in pb[z])
        def penalty(w,z,out,b):
            if len(pb[z])>2:return False
            return any(w in E[t] and (z,t) not in paid and (len(E[t])>1 or (not b and len(pb[out])<=2 and t in pb[out] and (out,t) not in paid)) for t in pb[z])
        result=[]
        for kk in choices:
            price0=base
            for k,x,y,u,v in ((kk[0],'P','Q',vac[1],'A'),(kk[1],'V','U','B',vac[0])):
                if not k:continue
                if k>=2:price0+=3-2*k;continue
                if (x=='P' and 'P' in junc) or (x=='V' and 'U' in junc):
                    price0-=1;continue
                adv=(sum(kk)>1 or ('P','V') in pa)
                # x unit linking y must be absent whenever adv.
                d1=penalty(x,y,u,bool({'U','Q'} & high[u]))
                d2=penalty(y,x,v,bool({x, 'U' if x=='P' else 'Q'} & high[v]))
                price0+=max(0-int(d1)-int(d2), int(adv)-int(direct(x,y))-int(d2))
            result.append((price0,kk))
        for score,kk in result:
            if score<=0:
                best=max(best,score)
                continue
            # Both opposite ordinary ties and an unspent mixed conflict
            # are forced if the analytic final debit is unavailable.
            assert score==1 and kk in [(1,0),(0,1)]
            assert A=='PQAUVB' and len(legs)==4 and j==5 and not small
            assert len(pc)==ec==2 and set(map(frozenset,pc))=={frozenset(('QA','VB')),frozenset(('AU','BP'))}
            assert not paid
            def free(x,t):
                return len(pb[x])<=2 and t in pb[x]
            one=free('Q','AU') and free('U','QA')
            two=free('Q','A0') and free('U','A0')
            three=free('P','VB') and free('V','BP')
            assert one or two or three
            rows.append((legs,junc,code,kk,1 if one else 2 if two else 3))
            best=max(best,score-1)
    assert best<=0
    worst[len(A),len(legs),j,small]=max(best,worst.get((len(A),len(legs),j,small),-100))
cases=[('PQAUVB',['PU','QU','QV','AB'],'AB',{'P':{'U'},'U':{'Q'}}),('PQAUVBF',['PU','QU','QV','AB','AF'],'AF',{'P':{'U'},'U':{'Q'},'B':{'A'}}),('PQACUVB',['PU','QU','QV','AB','BC'],'CB',{'P':{'U'},'U':{'Q'},'A':{'B'}})]
rows=[]
counts=Counter();worst={}
for A,D,vac,ctrl in cases:
    alllegs=[x+A[(A.index(y)+1)%len(A)] for v in ('QV',vac) for x,y in (v,v[::-1])]
    for e in range(1,5):
        for legs in combinations(alllegs,e):
            for j in range(len(A)-e+1,len(A)+1):
                for junc in combinations(A,j):
                    for small in (False,True):test(A,D,vac,ctrl,legs,junc,small)
print('a e j selected_load masks max_excess')
for key in sorted(counts):print(*key,counts[key],worst[key])
print("Total masks",sum(counts.values()))
print("Final debit rows",len(rows))
for r in rows:print(*r)
assert len(rows)==50

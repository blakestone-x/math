from itertools import product

def pair(a,b):
    return ''.join(sorted((a,b)))

def edges(s):
    return frozenset(pair(*p) for p in s.split())

circle='AUBFVG'
rows=[
    ('AU FV UB','AUBFVG','AV FU'),
    ('AU FV VG','FVGAUB','FU AV'),
    ('UB VG AU','BUAGVF','BV GU'),
    ('UB VG FV','GVFBUA','GU BV'),
]
need=[]
for sel,r,miss in rows:
    B,P,K,F,Q,O=r
    assert r in circle*2 or r[::-1] in circle*2
    assert {pair(B,F),pair(P,Q),pair(K,O)}==edges('AF UV BG')
    assert {pair(B,P),pair(F,Q),pair(P,K)}==edges(sel)
    assert {pair(B,Q),pair(P,F)}==edges(miss)
    need.append((edges(sel),edges(miss)))
print('readings',len(need))

for size in (1,2):
    sides,legs=(('AU FV','AV FU') if size==1 else ('AU FV UB VG','AV FU BV GU'))
    sides=sorted(edges(sides))
    legs=sorted(edges(legs))
    def subsets(v):
        for mask in product(range(2),repeat=len(v)):
            yield frozenset(s for s,b in zip(v,mask) if b)
    cases=tight=0
    for u,v,p,q in product(range(4),range(4),range(2),range(2)):
        for selected,missing in product(subsets(sides),subsets(legs)):
            if size==1:
                if selected and not missing and (u+p==0 or v+q==0):
                    continue
            else:
                if selected & edges('AU FV') and not missing & edges('AV FU') and u+p==0:
                    continue
                if selected & edges('UB VG') and not missing & edges('BV GU') and v+q==0:
                    continue
                if u+v<=2 and any(x<=selected and not y<=missing for x,y in need):
                    continue
            cost=len(selected)-len(missing)
            assert cost<=1+u+v+p+q
            cases+=1
            tight+=cost==1+u+v+p+q
    print('jumps',size,'admitted',cases,'cost-tight',tight)

words=0
for h in range(3,10):
    for edge in product([0,1],repeat=h):
        if any(edge[i] and edge[i-1] for i in range(h)):
            continue
        k=sum(edge)
        if 2*k+5*(h-k)>19:
            continue
        words+=1
        groups=[[(i-1)%h,i] for i in range(h) if edge[i]]
        groups+=[[i] for i in range(h) if not edge[i] and not edge[(i+1)%h]]
        assert len(groups)==h-k
        assert sorted(j for g in groups for j in g)==list(range(h))
        ends=[]
        for g in groups:
            ends.extend([(g[0],1),((g[-1]+1)%h,0)])
        assert sorted(ends)==[(i,t) for i in range(h) if not edge[i] for t in range(2)]
        for j,e in enumerate(edge):
            if not e:
                for t in range(4,5+19-2*k-5*(h-k)):
                    assert 1<t-2 and 1<t-1
print('labelled cyclic block words',words)

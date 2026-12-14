from fractions import Fraction as F
from itertools import combinations, product

def analytic_margins():
    assert F(5,3)**2<3 and F(17,10)**2<3 and F(7,6)**2>F(4,3)
    assert F(1,3)*F(3,5)==F(1,5)
    assert F(11,6)>F(13,6)/F(17,10)
    assert F(4,3)<2*F(4,5)
    assert F(11,10)**2<F(4,3) and (1+F(11,10))/3==F(7,10)
    assert F(4,5)*F(7,10)==F(14,25)
    assert (F(14,25)+F(1,5)/F(14,25))/2<F(3,5)
    assert F(1,4)/F(4,5)<F(3,5)**2
    assert 4*F(14,25)*F(4,5)**2>1
    assert F(5,4)*(1-F(7,10))<1
    # Enough for sigma<1/(1+sqrt(3)) and the common-support bound.
    assert F(1,6)*(1+F(7,4))<1 and F(7,4)**2>3
    assert F(17,10)-1>F(1,5)
    print("Scale, angle and common-support constants: exact rational margins pass.")

def crossing(e,f):
    a,b=sorted(e);c,d=sorted(f)
    assert len({a,b,c,d})==4
    return a<c<b<d or c<a<d<b

def roles():
    group_max={}
    repeated=0; boards=0
    # Half-period (W,R),(A,B),(N,S); opposite-shore order A_g,A_h,B_g,B_h.
    order={(0,0):0,(1,0):1,(0,1):2,(1,1):3}
    ends=tuple(order)
    for g,h in product((1,2,3),repeat=2):
        j=(g.bit_count(),h.bit_count())
        live={(r,a) for r,m in enumerate((g,h))for a in (0,1)if m>>a&1}
        missing=set(ends)-live
        f=len(missing)
        candidates=[e for e in (((0,0),(1,1)),((1,0),(0,1))) if set(e)<=live]
        if len(candidates)==2:
            assert not crossing([order[x]for x in candidates[0]],[order[x]for x in candidates[1]])
        dd_cross=min(1,len(candidates))
        dd_same=sum(c==2 for c in j)
        path_shore=sum(c==1 for c in j)
        assert dd_same+path_shore==2
        # Distinct extreme nominations, or allow identification only
        # between two extremes of a repeated *same* support.
        for collapse in (False,True):
            if collapse and f!=2:continue
            if collapse and len({a for r,a in missing})!=1:continue
            nominees={(a,0 if collapse else r)for r,a in missing}
            assert len(nominees)<=f
            if collapse:
                repeated+=1
                assert len(nominees)==1
            # Every permissible tie paid here has an endpoint that is
            # a nominee; its partner must be at the other K2 support.
            singles={(s,0)for s in nominees}
            doubles={(p,1)for p in live}
            support=lambda node:node[0][0] if node[1]==0 else node[0][1]
            edges={frozenset((s,t))for s in singles for t in singles|doubles
                   if s!=t and support(s)!=support(t)}
            ee=tuple(edges);m=0
            for bits in range(1<<len(ee)):
                E=[e for i,e in enumerate(ee)if bits>>i&1]
                if any(sum(s in e for e in E)>1 for s in singles):continue
                assert all(e&singles for e in E)
                assert len(E)<=len(nominees)
                m=max(m,len(E));boards+=1
            total=path_shore+dd_same+dd_cross+m
            target=3+f
            assert target==(3-j[0])+(3-j[1])+1
            assert total<=target
            group_max[tuple(sorted(j))]=max(total,group_max.get(tuple(sorted(j)),0))
    assert group_max=={(1,1):5,(1,2):4,(2,2):3}
    print(f"Two K2 jumps: 9 selection pairs, {repeated} same-site extreme cases, {boards} permitted tie subgraphs; joint bounds {group_max}.")

def algebra():
    n=0
    for k in range(3,19):
        for a,b in product(range(k),range(k+1)):
            j=k+b
            excess=b-(2*k-a)+3*k-j+1-j
            assert excess==-b-(k-1-a)
            n+=1
    print(f"Budget identities: {n} finite checks of b−(2k−a)+3k−2j+1=−b−(k−1−a).")

if __name__=="__main__":
    if not __debug__:raise RuntimeError("assertions must be enabled")
    analytic_margins()
    roles()
    algebra()

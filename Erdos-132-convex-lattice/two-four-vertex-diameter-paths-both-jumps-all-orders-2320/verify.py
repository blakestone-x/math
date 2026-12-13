"""Exact guards and finite diagnostics for the all-order two-hinge argument."""
from collections import Counter
from fractions import Fraction as R
from itertools import combinations, product
assert __debug__

def guards():
    d=R(109,100); s=d-1
    def lower(t):
        return 1-t*t/2+t**4/24-t**6/720
    bounds=(R(288,1000),R(409,1000),R(589,1000))
    for ang,rat in zip(bounds,((1+1/d)/2,1/d,(3-d*d)/(2*d))):
        assert lower(ang)>rat
    assert 4*bounds[0]+2*sum(bounds[1:])>R(22,7)
    assert d*d-1<R(19,100)
    assert 1-1/(4*d*d)<R(89,100)**2 and R(89,100)*R(112,100)<1
    assert 1-R(119,100)/6>R(4,5) and R(112,100)**2*R(4,5)>1
    assert (d+1)**2<R(118,100)*(2+R(173,100)) and R(173,100)**2<3
    assert s*(2*d+1)**2<4 and 1+d-d*d>0
    assert s/4<(R(16,100)-R(16,100)**3/6)**2
    assert d*s/4<(R(17,100)-R(17,100)**3/6)**2
    assert 1-s/4>R(98,100)**2
    assert 2*(1+1/d)*R(98,100)>3
    assert 2*R(8,10)>R(6,10)/(2*R(8,10))
    # Polynomial identities at more points than the cleared degrees:
    # D degree <=8 after multiplication by D^2 and z=sin^2(t) degree <=1.
    for i in range(1,12):
        D=1+R(i,200); sig=D-1; p=D*D-1
        star=p-sig*sig*(2+1/D)
        assert star==3*sig-sig*sig/D-D*sig
        assert D**2*(D**2*star*(2-star)-p-star)==D*sig**2*(1+D-D**2)*(1-sig+sig**3)
        for z in (R(1,16),R(1,8)):
            # (16): coefficients of 1, cos(t)cos(b), sin(t)sin(b).
            lhs=(p+4*(1-z)-4*D*D*z,-4*D*(1-2*z),-8*D*(1-z)+4*D)
            rhs=(-p+2*(1-2*z)*(D*D+1),-4*D*(1-2*z),-4*D*(1-2*z))
            assert lhs==rhs
    print("strict scale and angle guards; cleared identities: pass")

def pair(x,y):
    return tuple(sorted((x,y)))

def strip(a,b,word):
    G=[a+'0'];K=[b+'0'];cells=[(G[0],K[0])]
    for w in word:
        if w in (0,2):G.append(a+str(len(G)))
        if w in (1,2):K.append(b+str(len(K)))
        cells.append((G[-1],K[-1]))
    return G,K,cells

def check(kink,first,second,marks,missing):
    X,Y,xy=strip('x','y',first)
    Z,L,zl=strip('z','l',second)
    H=list('PQ')+X+list('AB')+Z+list('UV')+Y+list('CF')+L
    near={x:{H[i-1],H[(i+1)%len(H)]} for i,x in enumerate(H)}
    strips=[('Q','A','V','C',X,Y),('B','U','F','P',Z,L)]
    arms=[]
    for a,b,c,d,G,K in strips:
        arms.extend([pair(a,K[0]),pair(c,G[0]),pair(b,K[-1]),pair(d,G[-1])])
    lost={arms[j] for j in missing}
    hinges=[('P','Q','U','V',X[0],Y[0],Z[-1],L[-1])]
    if kink:hinges.append(('C','F','A','B',L[0],Z[0],X[-1],Y[-1]))
    else:hinges.append(('A','B','C','F',Z[0],L[0],Y[-1],X[-1]))
    unit=(set(arms)-lost)|{pair(x,y) for x,y in xy+zl}
    diam=set()
    for (p,q,u,v,*rest),mark in zip(hinges,marks):
        diam.update([pair(p,u),pair(q,u),pair(q,v)])
        if mark:unit.add(pair(p,v))
    high={x:set() for x in H}
    for x,y in diam|unit:
        high[x].add(y);high[y].add(x)
    flanks={}
    for x,t in high.items():
        assert not near[x]&t
        flanks[x]=set().union(*(near[u] for u in t))-t
        assert len(flanks[x])==2 and x not in flanks[x]
    C={pair(x,y) for x in H for y in flanks[x] if x in flanks[y]}
    external=C.copy();sat=0
    for a,b,c,d,G,K in strips:
        inside={pair(x,y) for x in [a]+G+[b] for y in [c]+K+[d]}
        external-=inside
        z=C&{pair(a,d),pair(b,c)}
        if z:assert len(G)==len(K)==1
        if len(z)==2:
            sat+=1
            assert not lost&inside
        assert len((inside&C)-lost)<=len(G)+len(K)-1+(len(z)==2)
    allowed=set();panel_arms=[]
    for (p,q,u,v,xf,yf,ze,le),mark in zip(hinges,marks):
        if not mark:allowed.add(pair(p,v))
        for t,o,s,r,m,n in [(p,u,q,v,le,ze),(v,q,u,p,yf,xf)]:
            assert near[t]=={m,s} and near[o]=={r,n}
            assert pair(m,n) in unit and pair(s,n) not in unit|diam
            panel_arms.extend((pair(o,m),pair(t,n)))
            if pair(t,n) in unit:allowed.add(pair(s,n))
            if mark and pair(o,m) in unit:allowed.add(pair(r,m))
    assert sorted(panel_arms)==sorted(arms)
    assert external<=allowed
    return sat

def charges():
    count=Counter()
    for j,v,ell,f,i in product(range(5),range(3),range(4),range(4),range(4)):
        if (4-j)+(2-v)+ell+f+i>3:continue
        # Omit c+s0 on each side.
        n=8+j+i; mu=6-ell-f+v+2*j
        assert mu>n and mu+2*i+f+ell-2+14-v==2*n+2
        assert 4-f-(2-v)>=1
        if i:
            assert f+ell<=2
            if i>=2 and ell: assert (i,ell,f)==(2,1,0)
            if f==2:assert (i,ell)==(1,0)
        count['masks']+=1
    # Pairs of panel flags: 0 both arms, 1 only OM missing,
    # 2 only TN missing, 3 both missing. Test the no-saving case.
    for v0,v1 in product(range(2),repeat=2):
        for panels in product(range(4),repeat=4):
            cost=2-v0-v1+sum(t.bit_count() for t in panels)
            if cost>3:continue
            if 2 in panels or any(t==1 and v for t,v in zip(panels,[v0,v0,v1,v1])):continue
            assert panels[:2]==(0,0) or panels[2:]==(0,0)
            count['intact']+=1
    print("budget profiles",count['masks'],"arm/mark patterns after panel losses excluded",count['intact'])

guards();charges()
words=[w for m in range(4) for w in product(range(3),repeat=m)]
for kink in (0,1):
    hist=Counter()
    for a,b,marks in product(words,words,product((0,1),repeat=2)):
        maximum=1+sum(marks)-(a+b).count(2)
        for k in range(maximum+1):
            for omitted in combinations(range(8),k):
                hist[check(kink,a,b,marks,omitted)]+=1
    print("second central edge",("BC","AF")[kink],"rows",sum(hist.values()),"possible two-leg strips",sorted(hist.items()))

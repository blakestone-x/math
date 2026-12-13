"""Finite consistency tests (not a continuous-geometry proof)."""
from fractions import Fraction as F
from itertools import combinations, product


def pairs(vertices):
    return [frozenset(v) for v in combinations(vertices,2)]


def edge(s):
    return frozenset(s)


A='PSQRT'
junctions='UVLWJ'
sides={v:edge(A[k]+A[(k+1)%5]) for k,v in enumerate(junctions)}
ends={m:frozenset(j for j in junctions if m in sides[j]) for m in A}
controls={u:edge(v) for u,v in zip(junctions,['RT','PT','P','PS','SQ'])}
legs=[edge(s) for s in ['PS','TQ','PT','SR']]
diam=[edge(s) for s in ['PQ','PR','ST']]
rows={
    (1,5):(4,5,0),
    (2,4):(3,6,0),(2,5):(2,4,3),
    (3,3):(3,6,0),(3,4):(2,4,3),(3,5):(1,2,5),
    (4,2):(3,4,0),(4,3):(2,4,3),(4,4):(1,4,4),(4,5):(0,2,6)}


def table():
    total=0
    found=set()
    for em in product((0,1),repeat=4):
        ps,tq,pt,sr=em
        e=sum(em)
        for jm in product((0,1),repeat=5):
            u,v,l,w,r=jm
            j=sum(jm)
            present={a for a,b in zip(junctions,jm) if b}
            missed=set(junctions)-present
            for i in range(e+j-5):
                found.add((e,j))
                total+=1
                au,fu,iu=rows[e,j]
                aa=4-e+(sr and not w)+(tq and not v)+(sr and tq and not u and not r)
                assert aa<=au
                if e<3:
                    ff=(10-j+i if j<5 else (5 if e==1 else 4))
                else:
                    extras=set()
                    for m,n in combinations(A,2):
                        mn=edge(m+n)
                        if mn in legs:
                            continue
                        if not (any(n in controls[z] for z in ends[m]&missed)
                            and any(m in controls[z] for z in ends[n]&missed)):
                            continue
                        assert mn in diam
                        # Two opposite arcs have disjoint endpoint sets.
                        assert not ends[m]&ends[n]
                        if e==4:
                            continue  # additional active-leg comparison
                        assert len(ends[n]&missed)==len(ends[m]&missed)==1
                        extras.add(mn)
                    assert len(extras)<=2
                    ff=4-(u and w)-(v and r)+len(extras)
                assert ff<=fu
                ai=0
                if i:
                    assert e>=2 and j>=3
                    assert len([m for m in A if not ends[m]&present])<= (j==3)
                    if j>=4 and e<4:
                        assert l and (r or u) or (e==3 and r and v) or (e==3 and u and w)
                    if e==4:
                        assert l or (r and v) or (u and w)
                    ai=3*i if e==2 or j==3 else (2*i+(e==3))
                assert ai<=iu
                assert au+fu+iu+10<=19
    assert found==set(rows)
    return total


def fixed():
    # Test the literal endpoint min map in the angular order table.
    ray={'P':'SJQRUT','S':'QRUTVP','T':'PWSJQR',
         'Q':'RTVLPS','R':'TPLWSQ'}
    for m in A:
        j=A.index(m)
        assert ''.join(k for k in ray[m] if k in A)==(A+A)[j+1:j+5]
        assert set(ray[m])-set(A)==ends[m]
    for leg,target in zip(legs,['JV','JV','UW','UW']):
        assert {min(ends[m],key=lambda z:abs(ray[m].index(z)-ray[m].index(n)))
                 for m,n in (tuple(leg),tuple(reversed(tuple(leg))))}==set(target)
    # Every allowed tied junction needs an opposite support, yielding
    # a leg product for all except L's exceptional P-support.
    for u in set(junctions)-{'L'}:
        for x in controls[u]:
            assert any(edge(y+x) in legs for y in sides[u])
    for edge0 in diam:
        valid=[]
        for t in A:
            if t in edge0:
                continue
            if any(edge(t+x) in diam for x in edge0):
                continue
            if edge0==edge('ST') and t in sides['L']:
                continue
            valid.append(t)
        assert all(t in diam for t in pairs(valid))
    return len(ray),len(legs),len(diam)


def exact():
    assert F(7,2)**2>12       # sqrt(3)-1 > 1/sqrt(2)
    assert (F(7,12))**2>F(1,3)  # 1-1/(2sqrt3)>1/sqrt(2)
    assert F(7,3)**2 < 6     # sqrt(2)+1/(3sqrt2)<sqrt3
    assert F(3,2)**2>2      # D-1 < 1/D for D<=sqrt(2)
    count=0
    for k,m in product(range(1,41),range(1,40)):
        x,y=F(k,40),F(m,40)
        p=x*y
        s=1+p
        h2=1-(x-y)**2/4
        assert 2*h2-s==1-(x*x+y*y)/2>0
        assert 2+p-y*y <= (2-p)*s
        assert 3*s-s*s == (2-p)*s
        assert p < 1
        # The e=4 concavity estimate after multiplication by sqrt(2).
        z=y
        assert (1+z*z/4)**2>=1+z*z/2
        assert 2*(1-z*z)*(1+z*z/4)<=2-3*z*z/2
        # Maximum of sqrt(2) z -3 z^2 /2 is 1/3.
        assert (F(1,3)+3*z*z/2)**2>=2*z*z
        count+=1
    return count


if __name__=='__main__':
    print('active, junction, interior ledger rows:',table())
    print('support orders, leg minima, extreme diameter checks:',*fixed())
    print('rational trapezoid and size checks:',exact())

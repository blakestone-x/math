"""Rational margins and necessary ledger profiles, not a realization search."""
from fractions import Fraction as F
from itertools import combinations, product
from collections import Counter

def lo(x):  # cosine lower bound at the small nonnegative arguments used
    return 1-x*x/2+x**4/24-x**6/720

def margins():
    a=F('1.73205')
    assert a*a<3 and F('2.449')**2<6
    for r,D,m,t,B in [
            (6,'1.174','.1962','.387','.808'),
            (7,'1.14','.16','.352','.729'),
            (6,'1.144','.163','.356','.738')]:
        D,m,t,B=map(F,(D,m,t,B))
        assert lo(t)>(1+1/D)/2 and lo(B)>(3-D*D)/(2*D)
        s=2*F('2.449')*t if r==7 else 4*t
        if D==F('1.144'): s+=2*(D-1)/D
        assert s+2*B>F(22,7)
        assert m*(m+a)>D*D-1
        assert 5*m<1 and D+m<a
    D,m=F('1.144'),F('.163')
    assert 6*m<1 and D+2*m<a and 4*m*(D+m)<1
    assert F('1.174')+2*F('.174')<a
    assert F('1.14')+3*F('.16')<a
    assert 4*m<a
    assert 1-a/2<F('.134')
    h=1-F('.134')*m
    assert 1/(2*h)<F('.53') and F('1.18')**2*(1-F('.53')**2)>1
    assert F('1.18')*F('.134')/h<F('.2')
    assert (2/a-1)**2+4*(2/a)**2*(2-a)/4<1
    assert (D/2+1)*F('.134')/h<F('.22')
    assert D/2+F('.22')*m<F('.61')
    assert F('1.27')**2*(1-F('.61')**2)>1 and F('1.27')*F('.22')<F('.28')<1/(2*D)
    assert D*D-D-1<0
    assert F('1.14')+F('.5')<a
    x=F('.82')
    assert 2*x*x+2*x<3 and F('1.14')**2-1<F('.30')
    y=F('.19')
    assert 2*(y-y**3/6)>F('.30')/x
    assert 2*x*lo(F(11,21)+y)>1
    D=F('1.14')
    assert D*(D-1)<F('.16') and F('1.021')**2*F('.96')>1
    assert 1-2*F('1.021')*(D-1)/D>F('.74')
    assert F('2.85')**2<D/(D-1) and F('.351')**2>(D-1)/D
    assert F('2.85')/F('1.021')-2*F('.351')>2
    print('scale, cone, cap-leaf, slot and palette guards: OK')

def units(r):
    u=8-r
    for i in range(12):
        b=11-i
        for c in range(2,b+1):
            for g in range(1,c//2+1):
                for j in range(min(r-2,b-c)+1):
                    for e in range(r-2):
                        if e+4+b-g+j<20: continue
                        assert j>=u+i+g and 2*i<=3+r-c-g
                        assert i<={6:1,7:3,8:4}[r]
                        if i==4:
                            assert (r,c,g,j,e)==(8,2,1,5,5)
                            assert 0+6+3+9+1<20
                        else:
                            assert u+b-1+3*i+(i==3)<20
                        assert 30+3*u+i<40
                        yield i,b,c,g,j,e

def shapes():
    # Two inserted leaves in the r=6 path: when i=1 all three
    # full-angle pairs must include a split.
    covers=[]
    for x in range(2,6):
        for y in range(x,6):
            if all({x,y}&{l,l+1} for l in (2,3,4)):
                covers.append((x,y))
    assert covers==[(2,4),(3,4),(3,5)]
    # Two consecutive m chords cannot both enlarge by signed offsets.
    assert not any(a<b<c for a,b,c in product((-1,1),repeat=3))
    # Four marks and five selected angles among six. Start at a marked
    # equal pair; propagate tau on its marked component(s).
    end=[]
    sites=set(range(2,8))
    for selected in combinations(sorted(sites),5):
        for low in range(2,7):
            edges=[{k,k+1} for k in range(2,7) if k!=low]
            assert any(pair<=set(selected) for pair in edges)
            forced=set(selected)
            for _ in range(6):
                for pair in edges:
                    if pair & forced: forced.update(pair)
            if not {low,low+1}<=forced:
                end.append((low,tuple(sites-forced)))
    assert sorted(end)==[(2,(2,)),(6,(7,))]
    print('six-retained split covers:',covers)
    print('eight-retained (missing mark, nonuniform indices):',sorted(end))

def ledger():
    for r in (6,7,8):
        u=8-r
        rows=list(units(r))
        after=set()
        for i,b,c,g,j,e in rows:
            if r==7 and i==3:
                assert (j,e)==(5,4)
                after.add(('r7 all selected',i,j,e))
                continue
            if r==8 and i==4:
                after.add(('r8 all marked',i,j,e))
                continue
            for v in range(min(u,r-4)+1):
                for eps in range(u-v+1):
                    for theta in range(c,b-j+1):
                        if b-theta>8: continue
                        for k in range(1,b+1):
                            if 20>eps+(b-theta)+(b-k)+3*i+(i==3): continue
                            assert k+theta+v<=10-r+i+(i==3)
                            if r==6:
                                if i==1:
                                    assert (j,e)==(4,3)
                                    if eps: continue  # split-cover argument
                                else:
                                    assert eps==2 and v==0
                                assert k==1 and b-theta==8
                                after.add(('r6 full match',i,j,e))
                                continue
                            if r==8 and i<=1:
                                assert i==1 and k==1 and theta==2 and b-theta==8
                                after.add(('r8 full match',i,j,e))
                                continue
                            for h in range(3 if c==2 else 5):
                                for L in range(3+2*v):
                                    if h*L or 2*j>2*k+2*(theta-c)+h+L: continue
                                    if r==7:
                                        assert j==i+2 and e==4 and g==1 and c<=3
                                        if v:
                                            assert (c,h,L)==(2,0,4)
                                            tag='r7 reflection'
                                        elif h:
                                            assert L==0 and h==(2 if c==2 else 4)
                                            tag='r7 terminal cut'
                                        else:
                                            assert L==2
                                            tag='r7 terminal leaf'
                                    else:
                                        assert (e==5 and j>=3) or (e,j)==(4,5)
                                        tag='r8 all marked' if e==5 else 'r8 missing end'
                                    after.add((tag,i,j,e))
        print('r',r,'unit profiles by i:',sorted(Counter(t[0] for t in rows).items()))
        for tag in sorted(set(t[0] for t in after)):
            print(' ',tag,'(i,j,e):',sorted(t[1:] for t in after if t[0]==tag))
        assert after

if __name__=='__main__':
    margins()
    shapes()
    ledger()

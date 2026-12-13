#!/usr/bin/env python3
"""Exact checks for the nineteen-point no-cut P7 proof.

Run with Python 3.10+ and assertions enabled:
    python3 -B verify.py | diff -u replay.txt -
"""
from fractions import Fraction as F
from itertools import product
from collections import Counter

def pair(i,j):
    return ''.join(map(str,sorted((i,j))))

def full_marks():
    def poly(p):
        return p**4-p**3-3*p**2-p+1
    lo,hi = F('.42208244'),F('.42208245')
    assert poly(lo)>0>poly(hi)
    def value(i,j,p):
        i,j=sorted((i,j))
        return [0,1+p,p*p if i%2 else p/(1+p),1,
                p*(1+p) if i%2 else F(1),p,F(1)][j-i]
    def interval(i,j):
        return value(i,j,lo),value(i,j,hi)
    def around(z):
        return F(z-1,1000),F(z+1,1000)
    old=[178,297,422,600]
    for ij,z in zip(((1,3),(2,4),(1,6),(1,5)),old):
        a,b=interval(*ij)
        l,r=around(z)
        assert l<a<=b<r
    table={(1,3):[(2,38),(4,250),(5,699),(6,752)],
           (2,4):[(1,151),(3,40),(6,736),(7,415)],
           (1,6):[(2,108),(3,831),(4,492),(5,455)]}
    for (i,j),row in table.items():
        vals=sorted(old+[v for k,v in row])
        assert all(1<v<999 for v in vals)
        assert all(b-a>2 for a,b in zip(vals,vals[1:]))
        q,Q=interval(i,j)
        for k,v in row:
            r,R=interval(i,k)
            s,S=interval(j,k)
            a,b=1+(r+s-Q)/2,1+(R+S-q)/2
            u,U=r-S+q,R-s+Q
            low_sq=0 if u<=0<=U else min(u*u,U*U)
            high_sq=max(u*u,U*U)
            t=(4-Q)*(r-high_sq/(4*q))
            T=(4-q)*(R-low_sq/(4*Q))
            assert 0<t<=T and a>1
            l,h=around(v)
            assert b-h>0 and (b-h)**2<t and a-l>0 and T<(a-l)**2
    print("full marks: root bracket and twelve extra squared-distance bounds pass")

def subsets(items):
    for mask in product((0,1),repeat=len(items)):
        yield frozenset(v for b,v in zip(mask,items) if b)

def masks():
    D={'12','23','34','45','56','67'}
    M=['14','25','36','47','17','26']
    J=['13','24','35','46','57','27','16']
    cycles=[1,3,5,7,2,4,6]
    tests=[]
    for omit in cycles:
        H=[a for a in cycles if a!=omit]
        for R in (H,H[::-1]):
            for l in range(6):
                B,P,K,T,Q,O=R[l:]+R[:l]
                if not {pair(B,T),pair(P,Q),pair(K,O)}<=D:
                    continue
                req={pair(B,P),pair(T,Q),pair(P,K)}
                ban={pair(B,Q),pair(P,T)}&set(M)
                if req<=set(J) and ban:
                    tests.append((req,ban))
    rows=[]
    for active in subsets(M):
        if len(active)==6:
            continue
        for occ in subsets(J):
            if any(req<=occ and ban&active for req,ban in tests):
                continue
            for i in range(1,len(active)+len(occ)-7):
                rows.append((active,occ,i))
    assert len(rows)==33 and {i for _,_,i in rows}=={1}
    print("after local six-letter readings: 33 masks, all i=1")
    return M,J,rows

def turns():
    M,J,rows=masks()
    records=Counter()
    orders=[z for z in product(range(5),repeat=5)
            if set(z)==set(range(max(z)+1))]
    for active,occ,i in rows:
        assert i==1
        S={l for l in range(5) if J[l] in occ}
        assert len(S)>=3
        for z in orders:
            selected={z[l] for l in S}
            if len(selected)!=1:
                continue
            x=next(iter(selected))
            if sum(z[l]>=x for l in range(5) if l not in S)>1:
                continue
            pairs=[tuple(sorted(z[l:l+2])) for l in range(4)]
            # A pair coordinatewise below a marked pair is impossible
            # unless it is the same pair and is also marked.
            if any(M[h] in active and
                   all(a<=b for a,b in zip(pairs[l],pairs[h])) and
                   (pairs[l]!=pairs[h] or M[l] not in active)
                   for h,l in product(range(4),repeat=2)):
                continue
            assert x==1 and set(z)=={0,1}
            assert S=={l for l in range(5) if z[l]==1}
            word=''.join('x' if t else 'y' for t in z)
            standard=('xyxyx','xyxxx','xxyxx','xyxxy','yxyxx')
            if word not in standard:
                word=word[::-1]
            assert word in standard
            assert all(M[h] in active for h in range(4)
                       if z[h]!=z[h+1])
            if word!='xyxyx':
                assert {'17','26'}<=active
            records[word]+=1
    assert sum(records.values())==19
    print("after weak orders:",sorted(records.items()))

def margins():
    def cos_lower(x):
        assert 0<=x<=1
        return 1-x*x/2+x**4/24-x**6/720
    def sin_lower(x):
        assert 0<=x<=1
        return x-x**3/6
    D=F('1.20')
    assert cos_lower(F('.41'))>(1+1/D)/2
    assert cos_lower(F('.58'))>1/D
    assert F('2.44')**2<6
    assert 2*F('2.44')*F('.41')+2*F('.58')>F(22,7)
    p=F('.44')
    assert D*D-1==p < F('.23')**2+F('.23')*F('1.732')
    assert F('1.732')**2<3 and (D+2*F('.23'))**2<3
    for r,s,r2 in (('.70','.482','.875'),('.875','.422','.905'),
                   ('.905','.414','.91')):
        r,s,r2=map(F,(r,s,r2))
        assert (1/(2*r)+p)**2 < 4*s*s*(1+p)
        assert s*s+r2*r2<1
    r,s=F('.91'),F('.414')
    assert 1/(2*r)<F('.55') and 2*sin_lower(F('.28'))>F('.55')
    assert sin_lower(F('.43'))>s
    assert cos_lower(F('.99'))>F('.53')
    assert F('.53')**2*(4-F('.55')**2)>1
    assert F('.53')*(1+2*s)<1 and 1-2*s*F('.53')>F('.56')
    assert 2*r*F('.56')>1
    assert 1/(4*r*r-1)<F('.433') and 2*r/(4*r*r-1)<F('.79')
    assert F('.79')**2+F('.433')*F('.79')<1
    assert F('.53')**2*p < F(1,4)/D**2
    assert F('1.19')**2-1 < 1/(2*D)
    assert F('.19')**2+(1-F('.19')**2)/(4*D**2)>p*p
    print("scale, turn and eight-length comparisons: pass")

if __name__=='__main__':
    if not __debug__:
        raise SystemExit("Enable assertions.")
    full_marks()
    turns()
    margins()

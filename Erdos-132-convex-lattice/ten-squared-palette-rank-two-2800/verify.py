"""2800: check all normalized ten-site solutions and four-cell determinants."""
from collections import Counter
from itertools import product, permutations
import json
import sys
from fractions import Fraction as F
from hashlib import sha1
from itertools import combinations
from math import isqrt
from pathlib import Path
if not __debug__:
    raise RuntimeError("enable assertions")

def grab(blob, expected):
    assert sha1(b'blob '+str(len(blob)).encode()+b'\0'+blob).hexdigest()==expected
    return json.loads(blob)

def rank(rows):
    A=[a[:] for a in rows]
    r=0
    for j in range(len(A[0])):
        s=next((i for i in range(r,len(A)) if A[i][j]),None)
        if s is None:continue
        A[s],A[r]=A[r],A[s]
        for i in range(r+1,len(A)):
            t=A[i][j]/A[r][j]
            A[i]=[x-t*y for x,y in zip(A[i],A[r])]
        r+=1
    return r

def catalogue(P,S):
    patterns=grab(P,'b49a49d183e5d6a8187af99674c472ea651765d8')['patterns']
    records=grab(S,'1846a0723a220a7f1db69ff42a62055ca57402cb')
    assert len(patterns)==len(records)==228
    ordinary=Counter()
    algebraic=Counter()
    for p,sol in zip(patterns,records):
        assert len(p)==45 and sol
        edge=dict(zip(combinations(range(10),2),p))
        for q in sol:
            vals=q['lengths']
            assert set(p)==set(range(len(vals))) and len(vals)<=6
            if q['f'] is None:
                a=[F(x)for x in vals]
                assert min(a)>0 and a[0]==1
                L=tuple(sorted(x/min(a)for x in a))
                assert len(set(L))==len(L) and all(x.denominator==1 for x in L)
                assert L[:5]==(1,3,4,7,9)
                assert any(edge[i,j]==edge[i,k]==edge[j,k]for i,j,k in combinations(range(10),3))
                ordinary[int(L[5])if len(L)>5 else 0]+=1
            else:
                f=[F(x)for x in q['f']]
                v=[[F(x)for x in y]for y in vals]
                d=len(f)-1
                assert d>=2 and f[-1]==1
                assert v[0]==[1]+[0]*(d-1) and all(len(y)==d for y in v)
                assert rank(v)==d
                choice=0
                if d==2:
                    for a in (3,5):
                        g=(f[1]**2-4*f[0])/a
                        if g>0 and all(isqrt(x)**2==x for x in (g.numerator,g.denominator)):
                            assert choice==0
                            choice=a
                    assert choice!=0
                algebraic[d,choice]+=1
    assert sum(ordinary.values())+sum(d*k for (d,q),k in algebraic.items())==282
    assert ordinary=={0:15,12:53,13:129,16:1,19:1}
    assert algebraic=={(2,3):17,(2,5):5,(3,0):1,(4,0):2,(5,0):2,(6,0):3}
    print('rational records by extra square (0 if none):',sorted(ordinary.items()))
    print('other records by degree and quadratic class:',sorted(algebraic.items()))

def four():
    tests={
        '0000':lambda t:4,
        '0011':lambda t:-2*t*(t-3),
        '0112':lambda t:-2*(t*t-4*t+1),
        '0222':lambda t:-2*t*t*(t-3),
        '1111':lambda t:-4*t*t*(t-2),
        '1113':lambda t:2*(3*t-1),
        '1122':lambda t:-2*(t+1)*(t*t-3*t+1),
        '1223':lambda t:-2*t*(t*t-4*t+1),
        '2222':lambda t:4*(2*t-1),
        '2233':lambda t:2*t*(3*t-1),
        '3333':lambda t:4*t**3
    }
    I=range(4)
    seen=Counter()
    for vals in product((0,1),repeat=6):
        B=dict(zip(combinations(I,2),vals))
        key=''.join(map(str,sorted(sum(int(i in e)*x for e,x in B.items())for i in I)))
        seen[key]+=1
        for t in (0,1,2,3):
            def dist(i,j):
                return 0 if i==j else t if B[tuple(sorted((i,j)))]else 1
            def g(i,j):
                return dist(0,i+1)+dist(0,j+1)-dist(i+1,j+1)
            z=0
            for p in permutations(range(3)):
                sign=(-1)**sum(p[i]>p[j]for i,j in combinations(range(3),2))
                z+=sign*g(0,p[0])*g(1,p[1])*g(2,p[2])
            assert z==tests[key](t)
    assert set(seen)==set(tests)
    print('four-cell determinant classes:',sorted(seen.items()))

if __name__=='__main__':
    if len(sys.argv)==3:
        P,S=(Path(n).read_bytes()for n in sys.argv[1:])
    else:
        assert len(sys.argv)==1
        P,S=(s.encode()for s in json.load(sys.stdin))
    catalogue(P,S)
    four()

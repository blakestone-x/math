"""2806: extract exact ten-site Gram ranks (Amit--Claude data)."""
from collections import Counter
import json
import sys
from fractions import Fraction as F
from hashlib import sha1
from itertools import combinations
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
                def D(i,j,c):
                    return 0 if i==j else v[edge[min(i,j),max(i,j)]][c]
                stacked=[[D(0,i,c)+D(0,j,c)-D(i,j,c)for j in range(1,10)]
                         for c in range(d)for i in range(1,10)]
                algebraic[d,rank(stacked)]+=1
    assert sum(ordinary.values())+sum(d*k for (d,q),k in algebraic.items())==282
    assert ordinary=={0:15,12:53,13:129,16:1,19:1}
    assert algebraic=={(2,4):22,(3,6):1,(4,8):2,(5,9):2,(6,9):3}
    print('rational records by extra square (0 if none):',sorted(ordinary.items()))
    print('other records by degree and stacked rank:',sorted(algebraic.items()))

if __name__=='__main__':
    if len(sys.argv)==3:
        P,S=(Path(n).read_bytes()for n in sys.argv[1:])
    else:
        assert len(sys.argv)==1
        P,S=(s.encode()for s in json.load(sys.stdin))
    catalogue(P,S)

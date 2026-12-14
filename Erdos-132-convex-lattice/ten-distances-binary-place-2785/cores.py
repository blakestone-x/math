"""Exact core extraction from the two upstream data files; see theorem.md."""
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

def core(P,S):
    pat=grab(P,'b49a49d183e5d6a8187af99674c472ea651765d8')['patterns']
    records=grab(S,'1846a0723a220a7f1db69ff42a62055ca57402cb')
    assert len(pat)==len(records)==228
    deg=lambda q:1 if q['f'] is None else len(q['f'])-1
    assert sum(deg(q) for reps in records for q in reps)==282
    hits=[]
    for j,(p,reps) in enumerate(zip(pat,records)):
        assert len(p)==45 and reps
        A=dict(zip(combinations(range(10),2),p))
        if any(A[i,k]==A[k,h]==A[i,h] for i,k,h in combinations(range(10),3)):continue
        for q in reps:
            f=list(map(F,q['f']))
            v=[list(map(F,t)) for t in q['lengths']]
            d=deg(q)
            assert f[-1]==1 and d>=2 and set(p)==set(range(len(v)))
            assert v[0]==[1]+[0]*(d-1) and all(len(t)==d for t in v)
            assert rank(v)==d
            if d==2:
                g=(f[1]**2-4*f[0])/5
                assert g>0 and all(isqrt(x)**2==x for x in (g.numerator,g.denominator))
            else:
                assert all(x.denominator%2 for x in f)
                assert f[0].numerator%2 and sum(f).numerator%2
            hits.append((j,d))
    assert hits==[(4,4),(8,2),(19,2),(20,2),(20,2),(25,6),(63,2),(66,6),(76,5),(139,5),(219,6)]
    print('10-site AC rows 228 solutions 282')
    print('no-equilateral (zero-based pattern, dimension)',hits)
    print('full normalized span, all residue obstructions PASS')

def board():
    rows=[]
    for n in range(21,27):
        for a in range(1,14):
            for b in range(a+1):
                for c in range(a+1):
                    d=n-a-b-c
                    if not 0<=d<=c or (a==c and b<d) or a+c>13:continue
                    m=a*b+c*d
                    if m<2*(n+1)+4 or m>n*(n-1)//2-7*(n+1):continue
                    if any((u>=7 and v>=4)or (u>=6 and v>=5) for u,v in [(a,b),(c,d)]):continue
                    rows.append((n,a,b,c,d,m-2*(n+1)))
    assert rows==[(21,8,3,5,5,5)]
    print('three roots: (n,a,b,c,d,diameter cap)',rows)

if __name__=='__main__':
    # Either two local paths or a JSON pair of the two verbatim UTF-8 file strings on stdin.
    if len(sys.argv)==3:
        P,S=(Path(n).read_bytes() for n in sys.argv[1:])
    else:
        assert len(sys.argv)==1
        P,S=(s.encode() for s in json.load(sys.stdin))
    core(P,S)
    board()

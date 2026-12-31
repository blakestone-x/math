"""Exact checker of all 8,960 nonnegative rational LP dual certificates."""
from itertools import product
from fractions import Fraction
from pathlib import Path
import json

N=8
words=[(0,)+s for s in product(range(2),repeat=N-1)]
justified_words=[s for s in words if s.count(0)==4]
cert=json.loads(Path(__file__).with_name('certificates.json').read_text())
assert len(words)==128 and len(justified_words)==35
assert len(cert)==len(words)*len(justified_words)

def constraints(j,l):
    rows=[];rhs=[]
    for i in range(N-1):
        rows.append(tuple(-1 if a==i else 1 if a==i+1 else 0 for a in range(N)))
        rhs.append(0)
    for word,justified in [(j,True),(l,False)]:
        c=[0,0]
        for i,r in enumerate(word):
            if not justified or c[r]>=c[1-r]:
                rows.append(tuple(0 if a>=i else 1 if word[a]==r else -1 for a in range(N)))
                rhs.append(0)
            c[r]+=1
    for r in (0,1):
        rows.append(tuple(int(a==r) for a in j));rhs.append(1)
    return rows,rhs

checked=0;worst=Fraction(0)
for idx,j in enumerate(justified_words):
    for h,l in enumerate(words):
        rows,rhs=constraints(j,l)
        block=cert[idx*len(words)+h]
        assert len(block)==2
        for target,y in enumerate(block):
            sums=[Fraction(0)]*N;value=Fraction(0)
            seen=set()
            for e,nu,de in y:
                assert isinstance(e,int) and isinstance(nu,int) and isinstance(de,int)
                assert 0<=e<len(rows) and e not in seen and nu>=0 and de>0
                seen.add(e);d=Fraction(nu,de)
                value+=d*rhs[e]
                for a in range(N):sums[a]+=rows[e][a]*d
            assert all(sums[a]>=int(l[a]==target) for a in range(N))
            assert value<=Fraction(11,10)
            worst=max(worst,value);checked+=1
assert checked==8960 and worst==Fraction(11,10)
print(f'PASS {checked} rational dual certificates; largest bound {worst}')

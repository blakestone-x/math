"""Exact checker of 8,960 rational dual certificates for minimum load."""
from itertools import product
from fractions import Fraction
from pathlib import Path
import json

N=8
words=[(0,)+s for s in product(range(2),repeat=N-1)]
js=[s for s in words if s.count(0)==4]
cert=json.loads(Path(__file__).with_name('certificates.json').read_text())
assert len(words)==128 and len(js)==35 and len(cert)==4480

def constraints(j,l,target):
    rows=[];rhs=[]
    def add(row,b=0):rows.append(tuple(row));rhs.append(b)
    for i in range(N-1):
        add([-1 if a==i else 1 if a==i+1 else 0 for a in range(N)]+[0])
    for word,justified in [(j,True),(l,False)]:
        counts=[0,0]
        for i,r in enumerate(word):
            if not justified or counts[r]>=counts[1-r]:
                add([0 if a>=i else 1 if word[a]==r else -1 for a in range(N)]+[0])
            counts[r]+=1
    for r in (0,1):
        add([-int(a==r) for a in j]+[1])
    add([int(a==target) for a in l]+[0],1)
    return rows,rhs

checked=0;worst=Fraction(0)
for idx,j in enumerate(js):
    for h,l in enumerate(words):
        block=cert[idx*len(words)+h]
        assert len(block)==2
        for target,y in enumerate(block):
            rows,rhs=constraints(j,l,target)
            sums=[Fraction(0)]*(N+1);value=Fraction(0)
            seen=set()
            for e,nu,de in y:
                assert isinstance(e,int) and isinstance(nu,int) and isinstance(de,int)
                assert 0<=e<len(rows) and e not in seen and nu>=0 and de>0
                seen.add(e);d=Fraction(nu,de);value+=d*rhs[e]
                for a in range(N+1):sums[a]+=rows[e][a]*d
            assert all(sums[a]>=int(a==N) for a in range(N+1))
            assert value<=Fraction(10,9)
            worst=max(worst,value);checked+=1
assert checked==8960 and worst==Fraction(10,9)
print(f'PASS {checked} rational dual certificates; largest bound {worst}')

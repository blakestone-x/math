"""Filter the 993-label receipt on stdin, Python 3, assertions enabled."""
import sys,hashlib
from collections import Counter
H=set(range(9))
def pair(s):return tuple(map(int,s))
def parse(row):
    raw=row.split()
    assert raw[0]=='V' and raw[2]=='D' and raw[-1]=='open'
    j=raw.index('gap')
    assert raw[j+2]=='marks'
    return (set(pair(raw[1])),set(map(pair,raw[3:j])),pair(raw[j+1]),
            set(map(pair,raw[j+3:-1])))

def shape(N):
    left=H.copy()
    sizes=[]
    while left:
        seen={left.pop()}
        while True:
            new=set.union(*(N[i] for i in seen))-seen
            if not new:break
            left-=new
            seen|=new
        sizes.append(len(seen))
    return tuple(sorted(sizes))

def test(row):
    V,G,(a,b),M=parse(row)
    C=H-V
    N=[{sum(e)-i for e in G if i in e} for i in H]
    mid={i for i in H if a<i<b}
    between=H-mid-{a,b} if mid&C else mid
    assert between<=V and len(M)==4
    for E,label in ((G,'diameter'),(M,'mark')):
        for v in sorted(V-between):
            for i in sorted(H-{v}):
                if not N[i]&C and tuple(sorted([i,v])) in E:
                    return label,v,i
    key=shape(N)
    assert len(G)==9-len(key)
    assert max(map(len,N))<=2
    assert key in ((1,2,2,2,2),(2,2,2,3),(2,2,5))
    iso={i for i in C if not N[i]&C}
    if iso:
        i,=iso
        assert N[i]<=between
        assert all(len(N[j]&C)==1 for j in C-{i})
        return 'open',key,'matching'
    assert V=={0,2} and (a,b)==(5,6)
    assert G=={(0,5),(1,5),(1,6),(2,6),(3,7),(4,8)}
    assert M=={(0,4),(0,6),(2,5),(2,7)}
    return 'open',key,'fork'

data=sys.stdin.read()
assert hashlib.sha256(data.encode()).hexdigest()=='697c6aadc8672064fa4dc298d49240d5e47c9fc5caaad623cb868d7d6bd3756e'
rows=[s for s in data.splitlines() if s.endswith(' open')]
assert len(rows)==len(set(rows))==993
ct=Counter();remain=Counter()
for s in rows:
    label,x,y=test(s)
    ct[label]+=1
    if label=='open':remain[x,y]+=1
    if '--ledger' in sys.argv:print(s,label,x,y)
    elif '--residual' in sys.argv and label=='open':print(s)
assert ct==Counter(diameter=831,mark=2,open=160)
print('input',len(rows),'diameter cuts',ct['diameter'],'mark cuts',ct['mark'],'remaining',ct['open'])
for (x,y),n in sorted(remain.items()):print(x,y,n)

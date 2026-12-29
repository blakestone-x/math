from itertools import product, combinations_with_replacement
from collections import deque
from math import comb
def nxt(S,f):
    return frozenset(f[x] for x in S)
def sync_dist(n,fs):
    S=frozenset(range(n));q=deque([(S,0)]);seen={S}
    while q:
        x,d=q.popleft()
        if len(x)==1:return d
        for f in fs:
            y=nxt(x,f)
            if y not in seen:seen.add(y);q.append((y,d+1))
def strong(n,fs):
    for s in range(n):
        seen={s};q=deque([s])
        while q:
            x=q.popleft()
            for f in fs:
                y=f[x]
                if y not in seen:seen.add(y);q.append(y)
        if len(seen)!=n:return False
    return True
def weak(f,P):
    return all(P[x]==P[y] or f[x]==f[y] or P[f[x]]!=P[f[y]] for x in range(len(P)) for y in range(x))
def owner(f,P,k):
    g=[]
    for j in range(k):
        out={f[x] for x in range(len(P)) if P[f[x]]==j}
        if len(out)<2:g.append(-1)
        else:
            owners={P[x] for x in range(len(P)) if P[f[x]]==j}
            assert len(owners)==1
            g.append(owners.pop())
    return tuple(g)
def mortal(gs,k):
    S=frozenset(range(k));q=deque([(S,())]);seen={S}
    while q:
        x,w=q.popleft()
        if not x:return w
        for i,g in enumerate(gs):
            y=frozenset(g[j] for j in x if g[j]>=0)
            if y not in seen:seen.add(y);q.append((y,w+(i,)))
def parts(a):
    return [j for j,m in enumerate(a) for _ in range(m)]
tot=ss=0
for a in [(1,1),(1,2),(1,1,1),(2,2),(2,1,1),(1,1,1,1)]:
    P=parts(a);n=len(P);k=len(a);h=sum(m>1 for m in a)
    fs=[f for f in product(range(n),repeat=n) if weak(f,P)]
    for f,g in combinations_with_replacement(fs,2):
        rt=sync_dist(n,[f,g])
        if rt is None:continue
        tot+=1
        if k<=3:assert rt<=(n-1)**2
        if not strong(n,[f,g]):continue
        ss+=1;inv=[owner(w,P,k) for w in (f,g)]
        if not h: w=()
        else:w=mortal(inv,k)
        assert w is not None and len(w)<=h*(h+1)//2
        q=frozenset(range(n))
        for z in reversed(w):q=nxt(q,(f,g)[z])
        assert len({P[x] for x in q})==len(q)
print(tot,'exact synchronizing pairs,',ss,'strong; all owner/reversal tests pass')
for k in range(4,201):
    W=k*(k+1)//2;F=(k**3-k)//6-1
    n=F+W+2
    assert n==comb(k+2,3)+1
    assert W+F*(W+n-1)<=(n-1)**2
    assert (n-2)*(n-1)//2+W+F*(W+1)<=(n-1)**2
print('197 exact threshold endpoint checks passed')

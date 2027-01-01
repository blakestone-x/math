from itertools import combinations
from collections import defaultdict, deque, Counter
B='0278 0279 0289 0368 0369 0389 0467 0469 0479 0567 0568 0578 1238 1239 1247 1249 1257 1258 1346 1349 1356 1358 1456 1457 2389 2479 2578 3469 3568 4567'
M='0469|a 0467|b 049a|c 046|ab 68|035 057|68 05|368 34|169 17|245 79|024 03|689 456|17 678|05 78|025 289|03 069|8a 45|127 027|45 09a|8c 089|3c 06a|8b 08a|bc 35|168 028|35 36|189 156|78 146|79 058|36 7b|046 068|3b 389|1c 08|3bc 89c|1a 356|08 38c|1b 029|34'
color=dict(zip('0123456789abcd',[0,0,1,2,3,4,1,2,3,4,2,4,1,0]))
F={frozenset(t) for t in B.split()}
def report(F):
    faces=defaultdict(list)
    for f in sorted(tuple(sorted(t)) for t in F):
        for i in range(4):
            faces[f[:i]+f[i+1:]].append((f,(-1)**i))
        assert len({color[v] for v in f})==4
    assert all(len(l)==2 for l in faces.values())
    adj=defaultdict(list)
    for l in faces.values():
        (x,s),(y,t)=l
        adj[x].append((y,-s*t));adj[y].append((x,-s*t))
    seed=min(adj); orient={seed:1}; Q=deque([seed])
    while Q:
        f=Q.popleft()
        for g,s in adj[f]:
            v=orient[f]*s
            if g not in orient: orient[g]=v;Q.append(g)
            else: assert orient[g]==v
    assert len(orient)==len(F)
    D=Counter(); A=Counter(); R=Counter(); negative=[]
    for f,s in orient.items():
        seq=[color[v] for v in f]
        inv=sum(seq[i]>seq[j] for i,j in combinations(range(4),2))
        missing=next(iter(set(range(5))-set(seq)))
        sign=s*(-1)**(inv+missing)
        D[missing]+=sign
        (A if sign>0 else R)[missing]+=1
        if sign<0:negative.append(''.join(f))
    assert len(set(D.values()))==1
    if next(iter(D.values()))<0:
        A,R=R,A; D={i:-D[i] for i in range(5)}
        negative=sorted(''.join(f) for f in orient if ''.join(f) not in negative)
    return len(set.union(*(set(t) for t in F))),len(F),[D[i] for i in range(5)],[A[i] for i in range(5)],[R[i] for i in range(5)],sorted(negative)
print('base',report(F))
for k,move in enumerate((M+' 469a|d').split(),1):
    A,B=map(frozenset,move.split('|'))
    assert not A&B and len(A|B)==5 and 1<=len(A)<=4
    assert all(not B<=f for f in F)
    old={A|(B-{b}) for b in B}; new={(A-{a})|B for a in A}
    assert old=={f for f in F if A<=f}
    assert len(old)==len(B) and len(new)==len(A)
    assert not new&(F-old)
    F=(F-old)|new
    result=report(F)
    if k>=36 or k<=3: print(k,move,result)
print('PASS independent legality, orientation, proper colouring after every move')
from itertools import combinations
coords=[
(0,0,0,100000),(0,0,0,0),(100000,0,0,0),(0,100000,0,0),
(-21417,-59396,-58376,85392),(46957,-65111,69682,67044),(-62397,-31388,59191,60267),
(-2445,-72333,13987,86775),(0,0,100000,0),(-42365,-11815,-70971,30098),
(-57652,-8282,-59478,35491),(-87702,32038,605,41001),(-50947,9757,-59628,25574)]
def det_bareiss(rows):
    A=[list(x) for x in rows]; n=len(A); d=1; s=1
    for k in range(n-1):
        j=next((i for i in range(k,n) if A[i][k]),None)
        if j is None:return 0
        if j!=k:A[j],A[k]=A[k],A[j];s=-s
        p=A[k][k]
        for i in range(k+1,n):
            for j in range(k+1,n):
                v=A[i][j]*p-A[i][k]*A[k][j]
                assert v % d == 0
                A[i][j]=v//d
            A[i][k]=0
        d=p
    return s*A[-1][-1]
def hull(C):
    faces=set();checks=0;mins=[]
    for f in combinations(range(len(C)),4):
        A=C[f[0]]; span=[tuple(x-y for x,y in zip(C[i],A)) for i in f[1:]]
        vals=[]
        for j,Q in enumerate(C):
            if j in f: continue
            D=det_bareiss(span+[tuple(x-y for x,y in zip(Q,A))])
            assert D
            vals.append(D); checks+=1
        if all(v>0 for v in vals) or all(v<0 for v in vals):
            faces.add(frozenset(format(i,'x') for i in f));mins+=list(map(abs,vals))
    return faces,checks,min(mins)
F9=F; F8=(F9-{frozenset(t) for t in ['469d','46ad','49ad','69ad']})|{frozenset('469a')}
H8,n8,min8=hull(coords); assert H8==F8; print('hull8',len(H8),n8,min8,report(H8))
coords9=[tuple(5200*x for x in p) for p in coords]+[(-240658231,-145160633,-170189490,275242056)]
H9,n9,min9=hull(coords9); assert H9==F9; print('hull9',len(H9),n9,min9,report(H9))
assert n8+n9==16445
print('PASS independent exact Bareiss convex hull verification')


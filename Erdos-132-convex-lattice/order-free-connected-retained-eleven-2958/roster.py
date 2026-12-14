"""Exact retained-eleven roster without a fixed original population."""
from fractions import Fraction as Q
from collections import Counter


def cos6(x):
    return 1-x*x/2+x**4/24-x**6/720


D=Q(10673,10000)
assert cos6(Q(2517,10000))>(D+1)/(2*D)
assert cos6(Q(1,2))>(3-D*D)/(2*D)
assert Q(89442,10000)**2<80
assert Q(89442,10000)*Q(2517,10000)+1>Q(22,7)
assert Q(2,26)/Q(10761,10000)>Q(71,1000)
for n in [21,22]:
    assert 10+10*(n+1)>n*(n-1)//2
print('original occupied-wrap, raw split and order-21/22 guards: pass')


def reverse_mask(x):
    return sum(((x>>k)&1)<<(7-k) for k in range(8))+(x&768)


def parity(links):
    G=[[] for _ in range(11)]
    for a,b,e in links:
        G[a].append((b,e)); G[b].append((a,e))
    ids={}; labels={};fixed=set();p=0
    for a in range(1,11):
        if a in ids:
            continue
        ids[a]=a;labels[a]=0;p+=1
        queue=[a]
        for b in queue:
            for c,e in G[b]:
                v=labels[b]^e
                if c not in ids:
                    ids[c]=a;labels[c]=v;queue.append(c)
                elif labels[c]!=v:
                    fixed.add(a)
    return ids,labels,fixed,1+p-len(fixed)


total=ignored=0; dimensions=Counter()
for s in range(1,64):
    sel=tuple(j for k,j in enumerate((2,4,6,8)) if s&(1<<k))
    if not sel:
        continue
    o=s>>4
    for m in range(1024):
        J=s.bit_count(); e=m.bit_count()
        I=e+J-12
        assert I<=4<=10-J
        if I<1:
            continue
        R=tuple(10-j for j in reversed(sel)); v=(2 if o&1 else 0)+(1 if o&2 else 0); w=reverse_mask(m)
        a=''.join(map(str,sel))+':'+str(o)+':'+str(m)
        b=''.join(map(str,R))+':'+str(v)+':'+str(w)
        if a>b:
            continue
        links=[(k+1,k+2,1) for k in range(8) if m&(1<<k)]
        links.extend((j,10,0) for j in sel)
        ids,labels,fixed,dim=parity(links)
        total+=1
        if any((ids[k+1]==ids[k+2] and labels[k+1]!=labels[k+2]) or
               (ids[k+1] in fixed and ids[k+2] in fixed)
               for k in range(8) if not m&(1<<k)):
            ignored+=1
            continue
        dimensions[dim]+=1
assert dimensions=={2:53,3:73,4:14}
print('original marks, handoff and roster:', total, 'representatives,', ignored, 'forced-absent contradictions,', sorted(dimensions.items()))

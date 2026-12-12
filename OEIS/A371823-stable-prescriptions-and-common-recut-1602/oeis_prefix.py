"""Check published data as an arbitrary-tie maximum-insertion prefix.
Use rank-when-appended words, never a canonical tie assumption.
Data: github.com/oeis/oeisdata, A371822 #58 and A371823 #43."""
from itertools import accumulate
def split(x):
    for n in range(1,16):
        if not x:return
        yield tuple(x[:n])
        x=x[n:]
P=list(split([1,1,2,3,1,2,3,1,4,2,2,5,3,1,4,2,5,3,6,1,4,3,6,1,4,7,2,5,2,5,8,3,6,1,4,7,6,1,9,4,7,2,5,8,3,7,2,10,5,8,3,6,1,9,4,7,2,10,5,8,3,11,6,1,9,4,8,3,11,6,1,9,4,12,7,2,10,5,11,6,1,9,4,12,7,2,10,5,13,8,3,11,6,1,14,9,4,12,7,2,10,5,13,8,3]))
T=list(split([1,1,1,1,2,1,1,2,4,1,1,2,6,5,1,1,2,6,12,6,1,1,2,6,17,21,7,1,1,2,6,22,41,28,8,1,1,2,6,24,69,73,36,9,1,1,2,6,24,94,156,113,45,10,1,1,2,6,24,109,273,291,162,55,11,1,1,2,6,24,118,408,614,477,220,66,12,1,1,2,6,24,120,526,1094,1127,699,286,78,13,1]))
def codes(p):
    ws=[0]
    for i,x in enumerate(p):
        before=sum(1<<j for j,y in enumerate(p[:i]) if y<x)
        more=[(v<<4)+1+(a&before).bit_count() for a,v in enumerate(ws)]
        ws+=more
    return set(ws)
def children(p):
    c=set()
    for i in range(len(p)+1):
        a=p[:i]+(len(p)+1,)+p[i:]
        for j in range(len(a)):c.add(a[j:]+a[:j])
    return c
mismatch=[]
for n,q in enumerate(P,1):
    p=P[n-2] if n>1 else ()
    pool=children(p)
    values={r:len(codes(r)) for r in pool}
    high=max(values.values())
    best=sorted(r for r in pool if values[r]==high)
    C=codes(q)
    if n<=len(T):
        actual=tuple(sum(1 for v in C if (v.bit_length()+3)//4==k) for k in range(1,n+1))
        assert actual==T[n-1],(n,actual,T[n-1])
    print(n,len(pool),len(best),len(C),high,q in best,q==best[0])
    assert q in best
    if q!=best[0]:mismatch.append((n,q,best[0]))
print('Given order differs from standard tuple-lex minimizer at', [r[0] for r in mismatch])
print('First difference',mismatch[0])

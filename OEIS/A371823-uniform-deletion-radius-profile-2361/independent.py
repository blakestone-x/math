from itertools import permutations
from collections import defaultdict

def pattern(seq):
    ranks={v:i+1 for i,v in enumerate(sorted(seq))}
    return tuple(ranks[v] for v in seq)

def extend(p,r,s):
    shifted=tuple(a+(a>s) for a in p)
    return shifted[:r]+(s+1,)+shifted[r:]

def pick(p,mask):
    return tuple(v for i,v in enumerate(p) if mask>>i&1)

def delete(p,r,s):
    assert p[r]==s+1
    return tuple(a-(a>s+1) for i,a in enumerate(p) if i!=r)

edits=exchanges=gaps=0
for n in range(1,7):
    for p in permutations(range(n)):
        masks=range(1<<n)
        types=[pattern(pick(p,mask)) for mask in masks]
        old=set(types)
        for z in range(n):
            # For each output identity, the old bit determines the original type.
            for mask,a in enumerate(types):
                r=(mask&((1<<z)-1)).bit_count()
                s=sum((mask>>j&1) and p[j]<p[z] for j in range(n))
                for desired in (0,1):
                    out=types[(mask&~(1<<z))|(desired<<z)]
                    back=out if (mask>>z&1)==desired else (delete(out,r,s) if desired else extend(out,r,s))
                    assert a==back
                    edits+=1
        for i in range(n):
            for j in range(i+1,n):
                lo,hi=sorted((p[i],p[j]))
                forbidden=sum(1<<k for k in range(n) if i<k<j or lo<p[k]<hi)
                support=forbidden|(1<<i)|(1<<j)
                assert support.bit_count() <= j-i+hi-lo
                for mask in masks:
                    if mask&support: continue
                    a=mask|1<<i
                    b=mask|1<<j
                    assert types[a]==types[b]
                    assert (a&((2<<i)-1)).bit_count()==1+(b&((2<<i)-1)).bit_count()
                    exchanges+=1
        if n<=5:
            S=defaultdict(set)
            for a in old-{()}:
                r=a.index(len(a))
                S[a[:r]+a[r+1:]].add(r)
            for g in range(n+1):
                R=defaultdict(set)
                for mask,a in enumerate(types):
                    R[a].add((mask&((1<<g)-1)).bit_count())
                q=p[:g]+(n,)+p[g:]
                child={pattern(pick(q,mask)) for mask in range(1<<(n+1))}
                assert len(child)==len(old)+sum(len(R[a]-S[a]) for a in old)
                gaps+=1
print(f'{edits} reversible bit prescriptions; {exchanges} visible arc exchanges; {gaps} exact extension budgets')

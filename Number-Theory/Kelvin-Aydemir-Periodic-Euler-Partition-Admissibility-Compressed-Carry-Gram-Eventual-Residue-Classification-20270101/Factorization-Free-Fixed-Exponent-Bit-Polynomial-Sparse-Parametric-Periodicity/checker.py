from itertools import combinations_with_replacement, product
from math import lcm
from collections import Counter
def check(ds,bs):
    M=lcm(*ds)
    B=sum(max(b,0) for b in bs)
    D=B*M-sum(b*d for b,d in zip(bs,ds))
    N=D+(2*B-1)*M-1 if B else D
    # Test farther than the cutoff on every residue, exact signed integer arrays.
    L=N+3*M
    f=[1]+[0]*L
    for d,b in zip(ds,bs):
        for _ in range(max(b,0)):
            for n in range(d,L+1): f[n]+=f[n-d]
        for _ in range(max(-b,0)):
            for n in range(L,d-1,-1): f[n]-=f[n-d]
    a=[sum(b for d,b in zip(ds,bs) if n%d==0) for n in range(1,M+1)]
    ES=sum(b*c*(M//lcm(d,e)) for d,b in zip(ds,bs) for e,c in zip(ds,bs))-sum(b*(M//d) for d,b in zip(ds,bs))
    assert ES==sum(x*(x-1) for x in a)
    F=sum(x*(x-1) for x in f[:N+1])
    assert (F==0)==all(x in (0,1) for x in f)
    # Signed lattice-count moment formula via enumerated weak-knapsack patterns.
    pos=[d for d,b in zip(ds,bs) for _ in range(max(b,0))]
    neg=[d for d,b in zip(ds,bs) for _ in range(max(-b,0))]
    g=[0]*(N+1)
    shifted=[]
    for mask in product((0,1),repeat=len(neg)):
        z=sum(d*e for d,e in zip(neg,mask)); sign=(-1)**sum(mask)
        counts=Counter()
        def fill(j,k):
            if j==len(pos):
                g[k]+=sign
                counts[k]+=1
                return
            for y in range(k,N+1,pos[j]): fill(j+1,y)
        if z<=N: fill(0,z)
        shifted.append((sign,counts))
    assert g==f[:N+1]
    def moments(limit):
        first=sum(s*sum(c for n,c in h.items() if n<=limit) for s,h in shifted)
        second=sum(s*t*sum(c*j.get(n,0) for n,c in h.items() if n<=limit)
                   for s,h in shifted for t,j in shifted)
        return first,second
    a1,a2=moments(N)
    assert (a1,a2)==(sum(f[:N+1]),sum(x*x for x in f[:N+1]))
    assert a2-a1==F
    if F:
        lo,hi=0,N
        while lo<hi:
            mid=(lo+hi)//2
            m1,m2=moments(mid)
            if m2-m1:hi=mid
            else:lo=mid+1
        assert lo==next(n for n,x in enumerate(f) if x not in (0,1))
        assert sum(s*h.get(lo,0) for s,h in shifted)==f[lo]
    if ES:
        lo,hi=1,M
        while lo<hi:
            mid=(lo+hi)//2
            ep=sum(b*c*(mid//lcm(d,e)) for d,b in zip(ds,bs) for e,c in zip(ds,bs))-sum(b*(mid//d) for d,b in zip(ds,bs))
            if ep:hi=mid
            else:lo=mid+1
        assert lo==next(n for n,x in enumerate(a,1) if x not in (0,1))
    return ES==0,F==0
count=valid=both=zeroB=0
for s in range(1,4):
    for ds in combinations_with_replacement((1,2,3,4,6),s):
        for bs in product((-2,-1,1,2),repeat=s):
            if sum(map(abs,bs))>4:continue
            a,b=check(ds,bs);count+=1; valid+=b;both+=a and b;zeroB+=all(x<0 for x in bs)
print(f"PASS {count} signed fixtures; {valid} binary multiplicity; {both} both binary; {zeroB} zero-denominator cases")

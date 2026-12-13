from itertools import combinations

def ranks(seq):
    order = {v:i for i,v in enumerate(sorted(seq))}
    return tuple(order[v] for v in seq)

def boundary(R,n):
    return tuple(sum((b^(1<<i)) not in R for b in R for i in range(n)
                     if ((b>>i)&1)==side) for side in (0,1))

def slots(k,l):
    # Give each occupied slot a fixed ID, as the low-mask decoder does.
    entries=[]
    for g in range(k):
        i=g*(l-1)
        entries.extend([(i,g*l),(i,g*l+l-1)])
        entries.extend((i+j,g*l+j) for j in range(1,l-1))
    n=k*l
    D={}
    for b in range(1<<n):
        pos=tuple(i for i in range(n) if b>>i&1)
        key=tuple(entries[i][0] for i in pos),ranks([entries[i][1] for i in pos])
        D.setdefault(key,[]).append(pos)
    R=set()
    gapcount=0
    for lists in D.values():
        first=min(lists)
        R.add(sum(1<<i for i in first))
        for z in range(1,n):
            counts={sum(i<z for i in pos) for pos in lists}
            if len(counts)>1:
                assert (z-1)%l==0
                gapcount+=1
    N=(1<<l)-1
    ideal={b for b in range(1<<n) if all((b>>(g*l))&N!=2 for g in range(k))}
    assert R==ideal and len(R)==N**k
    S=k*N**(k-1)
    assert gapcount==S and boundary(R,n)==(S,(l-1)*S)
    return 1<<n

def grid(t):
    a=2*t
    allsets=[{a*c+r for c in range(i,i+t) for r in range(j,j+t)}
             for i in (0,t) for j in (0,t)]
    required=set()
    for Q in allsets:
        for r in range(a):
            for f in (lambda q:q//a,lambda q:q%a):
                mask=sum(1<<z for z in Q if f(z)==r)
                if mask: required.add(mask)
    good=0
    for b in range(1<<(a*a)):
        if not all(b&w for w in required): continue
        good+=1
        pts=[divmod(z,a) for z in range(a*a) if b>>z&1]
        pat=ranks([a*(r+1)-c for c,r in pts])
        c=0
        cols=[]
        for j,v in enumerate(pat):
            c+=int(j>0 and v<pat[j-1])
            cols.append(c)
        order=sorted(range(len(pts)),key=pat.__getitem__)
        r=0
        rows=[None]*len(pts)
        for j,h in enumerate(order):
            r+=int(j>0 and h>order[j-1])
            rows[h]=r
        assert list(zip(cols,rows))==pts
    return good

def toggle_test():
    n=3; total=0
    for b in range(1<<(1<<n)):
        R={i for i in range(1<<n) if b>>i&1}
        before=boundary(R,n)
        for i in range(1<<n):
            after=boundary(R^{i},n)
            assert all(abs(x-y)<=n for x,y in zip(before,after))
            total+=1
    return total

if __name__=="__main__":
    models=[(k,l) for l in range(2,8) for k in range(1,6) if k*l<=14]
    print("slot models, masks:",len(models),sum(slots(k,l) for k,l in models))
    print("ample t=2 grid masks:",grid(2))
    print("three-cube membership changes:",toggle_test())

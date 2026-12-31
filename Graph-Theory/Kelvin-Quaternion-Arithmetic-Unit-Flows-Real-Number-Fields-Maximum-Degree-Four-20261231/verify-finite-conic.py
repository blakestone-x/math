from itertools import combinations

def mod(a,b):
    while a.bit_length() >= b.bit_length(): a ^= b<<(a.bit_length()-b.bit_length())
    return a

def irred(n):
    for p in range((1<<n)|1,1<<(n+1),2):
        if all(mod(p,d) for h in range(1,n//2+1) for d in range(1<<h,1<<(h+1))): return p
    raise ValueError()

def check(f):
    q=1<<f
    p=irred(2*f)
    def mul(a,b):
        c=0
        while b:
            if b&1:c^=a
            a<<=1
            if a&(q*q): a^=p
            b>>=1
        return c
    def power(a,e):
        z=1
        while e:
            if e&1:z=mul(z,a)
            a=mul(a,a); e>>=1
        return z
    U=[u for u in range(1,q*q) if power(u,q+1)==1]
    assert len(U)==q+1
    masks=[sum(((a&u).bit_count()%2)<<i for i,u in enumerate(U)) for a in range(1,q*q)]
    full=(1<<len(U))-1
    witness=next(((a+1,b+1) for a,b in combinations(range(len(masks)),2) if (masks[a]|masks[b])==full),None)
    assert (witness is not None)==(q<=32)
    if witness:
        a,b=witness
        assert all(((a&u).bit_count()&1) or ((b&u).bit_count()&1) for u in U)
    pairs={}
    for a,b in combinations(U,2):
        s=a^b
        assert s not in pairs
        pairs[s]=(a,b)
    print(q,hex(p),len(U),witness,len(pairs),flush=True)

for f in range(1,7): check(f)


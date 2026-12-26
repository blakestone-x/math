def L(a):
    x,y,z = (a&1), ((a>>1)&1), ((a>>2)&1)
    return ((1-y)*z) | ((x*(1-z))<<1) | (((1-x)*y)<<2)

def V(a):
    b = sum(((a>>(3*i))&1)<<i for i in range(3))
    t = L(b)
    return sum((L((a>>(3*i))&7) ^ (7*((t>>i)&1)))<<(3*i)
               for i in range(3))

v = [V(a) for a in range(512)]
flags = [[None,None] for _ in range(9)]
for a in range(512):
    for c in range(a+1,512):
        assert (a^c) & ~(v[a]^v[c]), (a,c)
    for j in range(9):
        c = a^(1<<j)
        assert ((v[a]^v[c])>>j)&1 == 0
        if v[a]!=v[c]:
            u=(v[a]>>j)&1
            if flags[j][u] is None:
                flags[j][u]=(a,c,v[a],v[c])
assert all(all(row) for row in flags)
print("PASS: 130816 pairwise consistency certificates and 18 witnesses")
print(flags)

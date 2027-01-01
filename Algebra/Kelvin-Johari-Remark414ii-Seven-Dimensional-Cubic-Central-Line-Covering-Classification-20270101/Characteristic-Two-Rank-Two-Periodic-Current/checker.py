"""Finite exact diagnostics: all F2 elements for c=3,...,8."""
def mul(a,b,m):
    out=0
    while b:
        if b&1:out^=a
        a<<=1;b>>=1
    return out&((1<<m)-1)
def inv(a,m):
    assert a&1
    # In characteristic 2, inverse of 1+u is sum u^j, u nilpotent.
    u=a^1;term=1;ans=1
    for _ in range(1,m):
        term=mul(term,u,m);ans^=term
    assert mul(a,ans,m)==1
    return ans
def bracket(z,zp,m,n):
    a,b,h=z;A,B,H=zp
    return ((mul(h,A,m)^mul(H,a,m))<<1 & ((1<<m)-1),
            (mul(h,B,m)^mul(H,b,m))<<1 & ((1<<m)-1),
            mul(a,B,n)^mul(b,A,n))
def apply(z,G,m,n):
    a,b,h=z;p,q,r,s=G
    return mul(p,a,m)^mul(q,b,m),mul(r,a,m)^mul(s,b,m),h
cases=automorphisms=brackets=0
for c in range(3,9):
    m=(c+1)//2;n=c//2
    basis=[(1<<i,0,0) for i in range(m)]+[(0,1<<i,0) for i in range(m)]+[(0,0,1<<i) for i in range(n)]
    seen=set()
    for a in range(1<<m):
      for b in range(1<<m):
        if a or b:
          r=((a|b)&-(a|b)).bit_length()-1
          p=a>>r;q=b>>r
          G=(p,0,q,inv(p,m)) if p&1 else (p,inv(q,m),q,0)
          assert mul(G[0],G[3],m)^mul(G[1],G[2],m)==1
          u=1<<r
        else:
          G=(1,0,0,1);u=0
        if G not in seen:
          seen.add(G);automorphisms+=1
          for i,z in enumerate(basis):
            for zp in basis[i:]:
              assert apply(bracket(z,zp,m,n),G,m,n)==bracket(apply(z,G,m,n),apply(zp,G,m,n),m,n)
              brackets+=1
        for h in range(1<<n):
          assert apply((u,0,h),G,m,n)==(a,b,h);cases+=1
print(f"PASS c=3..8 target elements={cases} distinct matrices={automorphisms} basis bracket checks={brackets}")

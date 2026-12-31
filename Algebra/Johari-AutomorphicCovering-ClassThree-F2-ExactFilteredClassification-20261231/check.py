# Independent finite arithmetic replay over F_4 in polynomial basis 1,a; a^2+a+1=0.
from itertools import product
from collections import Counter, deque
def mul(a,b):
    c=0
    while b:
        if b&1:c^=a
        b>>=1;a<<=1
        if a&4:a^=7
    return c
def sq(a):return mul(a,a)
def ax(v,w):return tuple(a^b for a,b in zip(v,w))
def sc(a,v):return tuple(mul(a,b) for b in v)
def mv(A,v):p,q,r,s=A;x,y=v;return mul(p,x)^mul(q,y),mul(r,x)^mul(s,y)
def det(A):p,q,r,s=A;return mul(p,s)^mul(q,r)
def mm(A,B):a,b,c,d=A;p,q,r,s=B;return mul(a,p)^mul(b,r),mul(a,q)^mul(b,s),mul(c,p)^mul(d,r),mul(c,q)^mul(d,s)
def br(x,y,lam):
    v=x[:2];w=x[2];u=y[:2];s=y[2]
    c=lambda z,V:(mul(sq(z[0]),V[1]),mul(sq(z[1]),V[0]))
    T=ax(ax(sc(w,u),sc(s,v)),sc(lam,ax(c(u,v),c(v,u))))
    return (0,0,det(v+u),*T)
GL=[A for A in product(range(4),repeat=4) if det(A)]
basis=[tuple((1 if j%2==0 else 2) if i==j//2 else 0 for i in range(5)) for j in range(10)]
def phi(A,x,lam):
    p,q,r,s=A;v=x[:2];w=x[2];t=x[3:];d=det(A)
    l=mul(mul(p,r),sq(v[0]))^mul(mul(q,s),sq(v[1]))
    return (*mv(A,v),mul(d,w)^mul(lam,l),*sc(d,mv(A,t)))
def psi(a,b,x):
    v=x[:2];w=x[2];t=x[3:]
    return (*v,w^mul(a,v[0])^mul(b,v[1]),*ax(t,sc(w,(b,a))))
def xi(i,j,x):
    # bit i of V into bit j of T
    v=x[:2];w=x[2];t=list(x[3:])
    if (v[i//2]>>(i%2))&1:t[j//2]^=1<<(j%2)
    return (*v,w,*t)
for l in (0,1,2):
    gens=[lambda x,A=A:phi(A,x,l) for A in GL]+[lambda x,a=a,b=b:psi(a,b,x) for a,b in product(range(4),repeat=2)]+[lambda x,i=i,j=j:xi(i,j,x) for i,j in product(range(4),repeat=2)]
    count=0
    for G in gens:
        for x in basis:
            for y in basis:
                assert G(br(x,y,l))==br(G(x),G(y),l)
                count+=1
    sizes=[]
    for seed in [(1,0,0,0,0),(0,0,1,0,0),(0,0,0,1,0)]:
        Q=deque([seed]); seen={seed}
        while Q:
            x=Q.popleft()
            for G in gens:
                y=G(x)
                if y not in seen:seen.add(y);Q.append(y)
        sizes.append(len(seen))
    assert sizes==[960,48,15]
    print(f'lambda={l}: {count} basis-pair automorphism checks; covering orbit sizes {sizes}')
centralizers=Counter()
for D in product(range(4),repeat=4):
    centralizers[sum(mm(A,D)==mm(D,A) for A in GL)]+=1
assert centralizers==Counter({9:120,12:60,15:72,180:4}),centralizers
print('centralizer sizes across 256 matrices:',sorted(centralizers.items()))

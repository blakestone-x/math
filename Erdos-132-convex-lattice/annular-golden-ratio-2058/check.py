"""Independent exact placement checks for the golden-ratio annulus proof."""
from math import isqrt
from collections import Counter
from itertools import product, combinations

M=10**7
# Floor exact golden-ratio cosine and the three relevant radicals.
C=(isqrt(5*M*M)-M)//4
# The tiny interval for C gives two endpoints for sin72; take the lower.
S=isqrt(M*M-(C+1)**2)
A=isqrt(3*M*M)//2
assert 0 < C < M//2 and 0 < S < M
# Errors C<1 unit, S<2, A<1. Each listed site has <30 L1 units of error.
o=(809*M//1000,249*M//100)
P=((0,0),(C,-S),(M+C,-S),(M+2*C,0))
T=(2*M+2*C,0)
def vector(turn):
    if turn > 0: return (C,S) if turn==72 else (-M//2,A)
    x,y=vector(-turn)
    return x,-y
def plus(a,b):return (a[0]+b[0],a[1]+b[1])
def rot(a,b):
    return ((a[0]*b[0]-a[1]*b[1])//M,(a[0]*b[1]+a[1]*b[0])//M)
def ns(x,y): return isqrt(x*x+y*y)
def unit_frame(t,u):
    q=vector(t)
    U=plus(T,q)
    return P+(T,U,plus(U,rot(q,vector(u))))
H=unit_frame(72,-72)

def center(points, accept=None):
    # Half-width 6.7108864 covers the full eligible upper half-disk.
    # One square, exact closed quarter splits.
    h0=2**26
    todo=[(0,h0,h0)]
    hits=Counter()
    while todo:
        x,y,h=todo.pop()
        q=[ns(x-a,y-b) for a,b in points]
        # sqrt(2) <= 3/2 gives a different error bound.
        e=3*h//2+100
        lo=max(151*M//100,max(q)-e-(A+1))
        hi=min(13*M//4,min(q)+e+1)
        if lo>hi:
            hits['outside']+=1
        elif accept is not None and accept(x,y,h,q[-1]-e,hi):
            hits['proved']+=1
        else:
            assert h>1 and h%2==0, (x,y,h,lo,hi)
            s=h//2
            todo += [(x+u*s,y+v*s,s) for u,v in product((-1,1),repeat=2)]
    return dict(hits)

print('oblique fifth', center(P+(plus(P[-1],rot(vector(72),vector(72))),)))
print('high fifth', center(P+(T,), lambda x,y,h,minr,maxr:minr>maxr+2*M//5))
for t,u in product((72,-72,120,-120),(72,-72)):
    cond=None if (t,u)!=(72,-72) else (
        lambda x,y,h,minr,maxr:maxr<267*M//100 and ns(x-o[0],y-o[1])+1+3*h//2<M//8)
    print('turns',t,u,center(unit_frame(t,u),cond))

# All relative rotations in two closed Cayley charts; one translation axis
# split at a time. Bound chord variation using the exact Cayley denominator.
K=2**20
h0=2**22
assert h0>M//4
rad=max(ns(x-o[0],y-o[1])+1 for x,y in H)
phi_lo=(M+isqrt(5*M*M))//2
intv=[(ns(x-u,y-v)+201,ns(x-u,y-v)-200)
      for (x,y),(u,v) in combinations(H,2)]
def classify(s,t,w,x,y,hx,hy):
    d=K*K+t*t
    near=max(0,abs(t)-w)
    den=isqrt(d*(K*K+near*near))
    err=2*K*w*rad//den+ns(hx,hy)+240
    A=s*(K*K-t*t)
    B=s*2*K*t
    pairs=intv[:]
    for j,(a,b) in enumerate(H):
        u,v=a-o[0],b-o[1]
        p=o[0]+x+(A*u-B*v)//d
        q=o[1]+y+(A*v+B*u)//d
        for i,(c,e) in enumerate(H):
            L=ns(c-p,e-q)-err
            R=L+2*err
            if R<M and (L>0 or i==j==0):return 'short'
            if M<L and R<phi_lo:return 'gap'
            if L>0:pairs.append((R,L))
    end,count=0,0
    for R,L in sorted(pairs):
        if L>end:
            end,count=R,count+1
            if count==16:return 'distinct'
    return 'split'
for s in (1,-1):
    todo=[(0,K,0,0,h0,h0)]
    hits=Counter()
    while todo:
        t,w,x,y,hx,hy=todo.pop()
        z=classify(s,t,w,x,y,hx,hy)
        hits[z]+=1
        if z!='split':continue
        _,axis=max((8*M*w//K,0),(hx,1),(hy,2))
        if axis==0:
            assert w>1 and w%2==0
            todo += [(t+j*(w//2),w//2,x,y,hx,hy) for j in (-1,1)]
        if axis==1:
            assert hx>1 and hx%2==0
            todo += [(t,w,x+j*(hx//2),y,hx//2,hy) for j in (-1,1)]
        if axis==2:
            assert hy>1 and hy%2==0
            todo += [(t,w,x,y+j*(hy//2),hx,hy//2) for j in (-1,1)]
    print('chart',s,dict(hits))

"""Finite exact diagnostics for H=7,9,11. Run python3 -IB verify.py.
A phase is an ordinary angular offset, not a traversal stride.
"""
from itertools import combinations
from math import isqrt

assert __debug__
S=1<<100

def cosines(H):
    # Largest root of U_{H-1}, the Chebyshev polynomial of the second kind.
    # 1-cos(pi/H)<6/H^2 and 1-cos(2pi/H)>=8/H^2.
    l=S-(6*S//(H*H)+1)
    h=S
    while h-l>1:
        z=(l+h)//2
        p,q=0,1
        for _ in range(H-1):p,q=q,2*z*q-S*S*p
        assert q
        if q>0:h=z
        else:l=z
    a=[(S,S),(l,h)]
    for _ in range(H-1):
        b,c=a[-1]
        e,f=a[-2]
        v=[2*x*y for x in (b,c) for y in (l,h)]
        a.append((min(v)//S-f,-((-max(v))//S)-e))
    return a

def guards(H):
    # Coordinates in units of 1/S, squares in units of 1/S^2.
    a=cosines(H)
    c,C=a[1],a[3]
    def positive(t):
        lo,hi=t
        x,y=c
        return isqrt(lo-S*S+x*x)-y,1+isqrt(hi-S*S+y*y)-x
    r=positive(tuple(2*S*(S+x) for x in C))
    q=positive(tuple(S*S+x*x+2*x*y for x,y in zip(r,C)))
    assert 0<q[0]<=q[1]<r[0]<=r[1]<S
    R=[(S,S),r,q]
    m=(H-1)//2
    def tile(i,j,k):
        b,e=R[i]
        t,u=R[j]
        v=[2*x*y*z for x in (b,e) for y in (t,u) for z in a[2*k]]
        return b*b+t*t+(-max(v))//S,e*e+u*u-min(v)//S
    # Every intended tie at the leading ranks follows from a defining equation.
    assigned={(0,0,m):0,(0,0,m-1):1,(0,1,m):1,(0,1,m-1):2,
              (0,2,m):2,(1,1,m):3}
    levels=[tile(0,0,m),tile(0,0,m-1),tile(0,1,m-1),tile(1,1,m)]
    assert all(levels[i][0]>levels[i+1][1] for i in range(3))
    g=tile(1,2,0)
    a0=tile(0,1,0)
    assert 0<g[0] and g[1]<a0[0]
    for i in range(3):
        for j in range(i,3):
            for k in range(int(i==j),m+1):
                x=(i,j,k)
                lo,hi=tile(i,j,k)
                assert 0<lo<=hi
                if x in assigned:
                    v,w=levels[assigned[x]]
                    assert lo<=w and v<=hi
                else:
                    assert hi<levels[3][0]
                if H==7 and x==(2,2,1):
                    assert hi<g[0]
                elif x!=(1,2,0):
                    assert lo>g[1]
                if j<2 and x!=(0,1,0):assert lo>a0[1]
    return assigned

def check(H):
    mark=guards(H)
    V=range(H)
    m=(H-1)//2
    sets=[{k for k in V if mask>>k&1} for mask in range(1<<H)]
    rows=rich=small=holes=0
    for T in sets:
        # Include a deletion at 0, without quotienting remaining rotations.
        if 0 not in T or any((j+k)%H in T for j in T for k in (1,2)):continue
        holes+=1
        A=set(V)-T
        h=len(T)
        e=sum((j+3)%H in T for j in T)
        M=H-4*h+e
        broken={(j+b)%H for j in T for b in (-1,1)}
        assert len(broken)==2*h
        for Z in sets:
            n=2*H-h+len(Z)
            t=len(Z)
            b=len(Z&broken)
            sites=[(i,j) for i,P in enumerate([A,V,Z]) for j in P]
            count=[0,0,0,0]
            hit=adj=rad=0
            for (i,x),(j,y) in combinations(sites,2):
                k=(m*(y-x))%H
                k=min(k,H-k)
                u=mark.get((i,j,k))
                if u is not None:
                    count[u]+=1
                    if u==1:assert i==0
                if i==j==2 and k==1:adj+=1
                if (i,j,k)==(1,2,0):hit+=1
                if (i,j,k)==(0,1,0):rad+=1
            assert count==[H-2*h,n+M-(t-h),n+t-h-b,H]
            assert hit==t and rad==H-h
            minimum=rad if not t else (adj if H==7 and adj else hit)
            assert 0<minimum<=H
            rows+=1
            if min(count[1:3])>n:
                rich+=1
                assert 2*H+1<=n<=2*H+M-1 and t-b>h
                if h>=2 and n==19:
                    assert H==9 and h==2 and e==1 and t==3 and b==0
                    assert count==[5,20,20,9] and minimum==3
                    small+=1
    print(H,holes,rows,rich,small)
print('H anchored_hole_sets configurations both_rich n19_multi_rich')
for H in (7,9,11):check(H)

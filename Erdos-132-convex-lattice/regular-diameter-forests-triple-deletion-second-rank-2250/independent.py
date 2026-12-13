"""Additional exact construction checks. No symbolic or numeric libraries."""
from math import isqrt
from functools import lru_cache
from collections import Counter
S=1<<92

def radii(N):
    # Locate x=cos(pi/N), largest root of U_{N-1}.  1-x < 6/N^2
    # and 1-cos(2pi/N) >= 8/N^2, by sin(t) >= 2t/pi.
    lo=S-(6*S//(N*N)+1)
    hi=S
    while hi-lo>1:
        z=(lo+hi)//2
        p,q=0,1
        for _ in range(N-1):p,q=q,2*z*q-S*S*p
        assert q
        if q>0:hi=z
        else:lo=z
    # Bracket T_i(x) for i through N. Recursive propagation of
    # errors with x>0; endpoints clipped to the cosine range.
    C=[(S,S),(lo,hi)]
    while len(C)<=N:
        a,b=C[-1];c,d=C[-2]
        prod=[u*v for u in (lo,hi) for v in (a,b)]
        C.append((max(-S,2*min(prod)//S-d),min(S,-((-2*max(prod))//S)-c)))
    # N=3H. One angular unit is pi/N. L^2=2+2cos(9pi/N).
    L,U=[2*S*(S+t) for t in C[9]]
    R={9:(S,S)}
    for i in range(9):
        a,b=C[i]
        assert a>0
        R[i]=(isqrt(L-S*S+a*a)-b,1+isqrt(U-S*S+b*b)-a)
    @lru_cache(None)
    def value(x,y,t):
        # t is the deviation from opposition. Return 2 for D, 1 for L.
        if x==9 or y==9:
            if x==y==9 and t==3:return 2
            assert t>=min(x,y)
            if t==min(x,y):return 1
        r,R1=R[x];s,R2=R[y]
        c=C[t][1]
        assert S*(R1*R1+R2*R2)+2*c*(r*s if c<0 else R1*R2)<L*S
        return 0
    return value

def runs(n):
    if n==0:
        yield ''
    for k in (1,2,3):
        for a in range(2,n-k+1):
            for t in runs(n-k-a):
                yield '0'*k+'1'*a+t

for H in range(7,22,2):
    N=3*H
    val=radii(N)
    z=Counter()
    def angle(j):return (3*(H-1)*j)%(2*N)
    for w in runs(H):
        def gone(i):return w[i%H]=='0'
        T=[j for j in range(H) if all(gone(i) for i in (j-1,j,j+1))]
        b=len(T)
        z['words']+=1
        z['triples']+=b
        A=sorted(angle(j) for j in range(H) if not gone(j))
        k=H-len(A)
        h=sum(gone(j) and not gone(j-1) for j in range(H))
        e=sum(gone(j) and gone(j+3) for j in range(H))
        L0=H-2*k+e
        points=[(t,9) for t in A]
        for x,y in zip(A,A[1:]+[A[0]+2*N]):
            assert y-x in (6,12,18)
            u=((x+y)//2+N)%(2*N)
            if all(abs((u-angle(j)+N//2)%N-N//2)>3 for j in T):
                points.append((u,(y-x)//2))
        assert len(points)==2*len(A)-2*b
        for j in T:
            points.extend(((angle(j),9),(angle(j+1),3),(angle(j-1),3)))
        assert len(points)==2*len(A)+b
        # Four interior points on the two open boundary pieces at
        # a selected triple, or on opposite sides of an active antipode.
        for t in (-2,-1,1,2):
            points.append((((angle(T[-1]) if b else A[-1]+N)+t)%(2*N),9-abs(t) if b else abs(t)))
        assert len(set(points))==len(points)
        count=[0,0,0]
        for i,(x,u) in enumerate(points):
            for y,v in points[:i]:
                count[val(u,v,abs(abs(x-y)-N))]+=1
            f=i+1-len(A)
            if f>=0:
                assert count[2]==len(A)-h and count[1]==L0+f+min(f,len(A)+b)
                z['prefixes']+=1
        z['pairs']+=sum(count)
    print(H,*[z[key] for key in ('words','triples','pairs','prefixes')])

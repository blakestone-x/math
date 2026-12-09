"""C9 (3,3,2,1) N17 closure: exact integer angle boxes."""
from functools import lru_cache
from fractions import Fraction as Q
from math import factorial
import json,hashlib
import math
D=15*(1<<24); T=1<<52; U=D//3; ONE=(T,T)
def fl(x):return x.numerator//x.denominator
def ce(x):return -fl(-x)
# Fix exact pi bracket by Machin and alternating sums. Use 32 and 16 terms.
def atan(u,n):
    s=sum(((-1)**k)*u**(2*k+1)/(2*k+1) for k in range(n))
    return s,s+u**(2*n+1)/(2*n+1)
a,b=atan(Q(1,5),32);c,d=atan(Q(1,239),16)
P0=16*a-4*d; P1=16*b-4*c
P=fl(T*P0); PP=ce(T*P1)
assert PP-P<=2 and P<4*T
@lru_cache(maxsize=250000)
def trig(k,q):
    # q=0 cosine, q=1 sine. Horner coefficients exact scaled by T.
    assert 0<=k<=D
    xlo=P*k//D; xhi=(PP*k+D-1)//D
    # Interleaved power recurrence; sum through exponent <= 41.
    lo=hi=0; zlo=zhi=T
    for m in range(42):
        if m%2==q:
            fact=FF[m]; tl=zlo//fact; th=(zhi+fact-1)//fact
            if (m//2)%2==0:lo+=tl;hi+=th
            else:lo-=th;hi-=tl
        zlo=zlo*xlo//T;zhi=(zhi*xhi+T-1)//T
    return lo-1,hi+1
FF=[factorial(m) for m in range(42)]
assert Q(4**42,factorial(42))<Q(1,T)
def sides(k):
    a,b=trig(k,0);return 2*(T-b),2*(T-a)
def three(a,b):
    x,y=trig(a,0);z,w=trig(b,0);c,d=trig(a+b,0)
    return 3*T-2*(y+w-c),3*T-2*(x+z-d)
def closure(w,L,H,W):
    for i in range(9):
        x0=x1=T;y0=y1=0; m=[0]*7
        for j in range(1,9):
            m[w[(i+j-1)%9]]+=1
            r0=max(sum(k*a for k,a in zip(m,L)),D-sum((v-k)*b for v,k,b in zip(W,m,H)))
            r1=min(sum(k*b for k,b in zip(m,H)),D-sum((v-k)*a for v,k,a in zip(W,m,L)))
            if r0>r1:return False
            c=trig(r1,0)[0]; d=trig(r0,0)[1]
            s0=trig(r0,1); s1=trig(r1,1)
            a=min(s0[0],s1[0]);b=T if 2*r0<=D<=2*r1 else max(s0[1],s1[1])
            if j&1: x0-=d;x1-=c;y0+=a;y1+=b
            else:x0+=c;x1+=d;y0-=b;y1-=a
        if not (x0<=0<=x1 and y0<=0<=y1):return False
    return True

def vs(y):return 2-2*math.cos(math.pi*y/D)
def ic(x):return math.acos(min(1,max(-1,x)))*D/math.pi
def ift(y):return ic(1-y/2)
def iv(b,t,diag):
    if diag:return ic((1+math.sqrt(max(0,vs(t))))/2)
    s=math.sin(math.pi*b/(2*D))
    if s==0:return 0
    return math.asin(max(-1,min(1,(1+4*s*s-vs(t))/(4*s))))*D/math.pi-b/2

def four(a,b,c):
    ij=[(a,-1),(b,-1),(c,-1),(a+b,1),(b+c,1),(a+b+c,-1)]
    lo=hi=4*T
    for x,s in ij:
        u,v=trig(x,0)
        if s>0:lo+=2*u;hi+=2*v
        else:lo-=2*v;hi-=2*u
    return lo,hi
def span(theta,s,L,H):
    n=len(theta)
    e0=[L[x] if k>0 else H[x] for x,k in zip(theta,s)]
    e1=[H[x] if k>0 else L[x] for x,k in zip(theta,s)]
    f=three if n==2 else four
    return f(*e0)[0],f(*e1)[1]
def labels(w,Uj,Vj):
    E=sorted({tuple(sorted((w[i],w[(i+1)%9]))) for i in range(9)})
    def K(i):
        a,b,c=(w[(i+j)%9] for j in range(3))
        return (min(a,c),b,max(a,c))
    G=sorted({K(i) for i in range(9)})
    p=[E.index(tuple(sorted((w[i],w[(i+1)%9])))) for i in range(9)]
    trip=[len(E)+G.index(K(i)) for i in range(9)]
    ways=[(trip[i],p[(i+4)%9],p[(i+6)%9]) for i in range(9)]
    I=E+G
    sign=[(-1,-1)]*len(E)+[(1,-1,1)]*len(G)
    D0=[set(range(Vj+1)) for _ in E]+[set(range(g[2]+1,Uj+1)) for g in G]
    arcs=[]
    for f,a in enumerate(I):
      for j,b in enumerate(I):
        if len(a)==len(b) and a!=b and all((x-y)*s<=0 for x,y,s in zip(a,b,sign[f])):
            arcs.append((f,j)) # numeric label f strictly less than j
            if len(a)==2:D0[f].discard(Vj)
    return E,G,I,sign,D0,arcs,ways
def row(v,gap,budget=1000,depth=25):
    old=list(range(6));old.insert(gap,6)
    w=[old.index(x) for x in v]
    Uj,Vj=old.index(4),old.index(5)
    W=[w.count(i) for i in range(7)]
    E,G,I,sign,D0,arcs,ways=labels(w,Uj,Vj)
    todo=[([D*7//(22*(1<<(7-j))) for j in range(7)],[U]*7,D0,0)]
    work=dp=0
    def process(L,H,dom):
        for e in range(9):
            old=(tuple(L),tuple(H),tuple(tuple(sorted(x)) for x in dom))
            for j in range(1,7):L[j]=max(L[j],L[j-1])
            for j in range(5,-1,-1):H[j]=min(H[j],H[j+1])
            sl=sum(wt*l for wt,l in zip(W,L));sh=sum(wt*h for wt,h in zip(W,H))
            if sl>D or sh<D:return False
            for j,wt in enumerate(W):
                if not wt:continue
                lj,hj=L[j],H[j]
                L[j]=max(lj,hj+(D-sh)//wt)
                H[j]=min(hj,lj-((sl-D)//wt))
            if any(l>h for l,h in zip(L,H)):return False
            lob=[sides(x)[0] for x in L]; hib=[sides(x)[1] for x in H]
            for i in range(7):
                if 4*hib[i]<(lob[i+1] if i<6 else T):return False
            box=[span(a,s,L,H) for a,s in zip(I,sign)]
            for j,(lo,hi) in enumerate(box):
                dom[j]={k for k in dom[j] if lo<=hib[k] and hi>=lob[k]}
                if not dom[j]:return False
            for a,b in arcs:
                if not (dom[a] and dom[b]):return False
                dom[a]={x for x in dom[a] if x<max(dom[b])}
                if not dom[a]:return False
                dom[b]={x for x in dom[b] if x>min(dom[a])}
                if not dom[b]:return False
            for g,a,b in ways:
                lo=min(dom[g]);hi=max(max(dom[a]),max(dom[b]))
                dom[g]={x for x in dom[g] if x<hi}
                if not dom[g]:return False
                if max(dom[b])<=lo:
                    dom[a]={x for x in dom[a] if x>lo}
                    if not dom[a]:return False
                if max(dom[a])<=lo:
                    dom[b]={x for x in dom[b] if x>lo}
                    if not dom[b]:return False
            fcap=[j for j in range(len(E)) if Vj in dom[j]]
            gcap=[j for j in range(len(E),len(I)) if Uj in dom[j]]
            if not fcap or not gcap:return False
            if len(fcap)==1:dom[fcap[0]]={Vj}
            if len(gcap)==1:dom[gcap[0]]={Uj}
            def cut(j, upper, test, pos=None):
                lo,hi=L[j],H[j]
                if hi-lo<2:return
                if pos is not None:
                    x=math.ceil(pos)+8 if upper else math.floor(pos)-8
                    if lo<x<hi and test(x):
                        if upper:H[j]=x
                        else:L[j]=x
                    return
                # Outward checked binary trial. All partial child changes
                # are fenced by a geometric feasibility test.
                for _ in range(8):
                    if hi-lo<2:break
                    mid=(lo+hi)//2
                    a=test(mid)
                    if upper==a:hi=mid
                    else:lo=mid
                if upper:H[j]=hi
                else:L[j]=lo
            for r,(a,s) in enumerate(zip(I,sign)):
                lo,hi=span(a,s,L,H)
                dmin,dmax=min(dom[r]),max(dom[r]); slo=sides(L[dmin])[0];shi=sides(H[dmax])[1]
                if hi<slo or shi<lo:return False
                if dmin==dmax:
                    # Inverse approximations only propose cuts; test exact.
                    cut(dmin,True,lambda x:sides(x)[0]>hi,ift(hi/T))
                    cut(dmin,False,lambda x:sides(x)[1]<lo,ift(lo/T))
                ev=three if len(a)==2 else four
                # Repeated occurrences may have opposed monotonicity.
                # Vary only one occurrence at a time, fixing the others
                # at their independent extremal values.
                for j,(c,sg) in enumerate(zip(a,s)):
                    smin=[L[x] if k>0 else H[x] for x,k in zip(a,s)]
                    smax=[H[x] if k>0 else L[x] for x,k in zip(a,s)]
                    def up(x):t=smin.copy();t[j]=x;return ev(*t)[0]>shi
                    def dn(x):t=smax.copy();t[j]=x;return ev(*t)[1]<slo
                    if len(a)==2:
                        cut(c,True,dn,iv(smax[1-j],L[dmin],False))
                        cut(c,False,up,iv(smin[1-j],H[dmax],False))
                    elif sg>0:
                        cut(c,True,up);cut(c,False,dn)
                    else:
                        cut(c,True,dn);cut(c,False,up)
            if (tuple(L),tuple(H),tuple(tuple(sorted(x)) for x in dom))==old:break
        return closure(w,L,H,W)
    while todo:
        L,H,dom,d=todo.pop();work+=1;dp=max(dp,d)
        if not process(L,H,dom):continue
        if d>=depth or work>=budget:return work,dp,L,H,dom
        j=max(sorted(set(w)),key=lambda j:H[j]-L[j]);m=(L[j]+H[j])//2
        if not L[j]<m<H[j]:return work,dp,L,H,dom
        LH=H.copy();LH[j]=m;HL=L.copy();HL[j]=m
        todo.extend(((L.copy(),LH,[x.copy() for x in dom],d+1),(HL,H.copy(),[x.copy() for x in dom],d+1)))
    return work,dp,None,None,None


def words():
    from itertools import permutations
    S=set(permutations("AAABBBCC"))
    def sw(w):return tuple({'A':'B','B':'A','C':'C'}[i] for i in w)
    W=sorted(w for w in S if w==min(w,w[::-1],sw(w),sw(w)[::-1]) and w!=w[::-1])
    assert len(W)==148
    origin={}
    for w in W:
        for perm in permutations(range(4)):
            a=tuple(perm[ord(x)-65] for x in w+("D",))
            b=min(a[i:]+a[:i] for i in range(9))
            c=a[::-1]; b=min(b,min(c[i:]+c[:i] for i in range(9)))
            origin[b]="".join(w)
    return W,origin

def main():
    W,origin=words()
    rows=sorted(origin)
    assert len(rows)==3360
    aswords=["".join(map(str,w)) for w in rows]
    print("named / ranked words:",len(W),len(rows))
    print("named word digest:",hashlib.sha256(json.dumps(["".join(w) for w in W],separators=(",",":")).encode()).hexdigest())
    print("ranked word digest:",hashlib.sha256(json.dumps(aswords,separators=(",",":")).encode()).hexdigest())
    total=0;depth=0;maxwork=0;boxes=[0]*7
    for w in rows:
        for g in range(7):
            n,d,l,h,dom=row(w,g,90,16)
            assert l is None,(w,g,n,d,l,h,dom)
            total+=n;depth=max(depth,d);maxwork=max(maxwork,n);boxes[g]+=n

    assert boxes==[3364,3364,3384,3468,4130,3516,3364],boxes
    assert (total,maxwork,depth)==(24590,35,9),(total,maxwork,depth)
    print("palette charts / eliminated / remaining:",7*len(rows),7*len(rows),0)
    print("boxes by novel insertion gap:",boxes)
    print("exact boxes / max chart boxes / max chart depth:",total,maxwork,depth)
if __name__ == "__main__":
    main()

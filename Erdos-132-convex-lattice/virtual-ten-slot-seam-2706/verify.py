#!/usr/bin/env python3
"""Virtual ten-rank exclusion, batch 2706: exact integer endpoints only."""
import math
from itertools import combinations_with_replacement
from collections import Counter

if not __debug__:
    raise RuntimeError("Enable assertions")

N=10
nneed=19
S=2**16
T=1024000  # exact coarse grid, including the factor 1.932 at A0
mi=N-2
di=N-1
F=86*S//100
one=(S,S)
zeroone=(0,S)

# Fine endpoints are integers multiplied by 1/S.
def plus(x,y):return x[0]+y[0],x[1]+y[1]
def minus(x,y):return x[0]-y[1],x[1]-y[0]
def mul(x,y):
    p=[a*b for a in x for b in y]
    return min(p)//S,-(-max(p)//S)
def sq(x):
    a,b=x
    return (0 if a<=0<=b else min(a*a,b*b)//S,-(-max(a*a,b*b)//S))
def scale(x,k):return k*x[0],k*x[1]
def div(x,k):return x[0]//k,-(-x[1]//k)
def ratio(x,y):
    assert y[0]>0 and x[0]>=0
    return (S*x[0]//y[1],-(-S*x[1]//y[0]))
def root(x):
    assert x[1]>=0
    return math.isqrt(max(x[0]*S,0)),math.isqrt(x[1]*S)+1
def inter(x,y):return max(x[0],y[0]),min(x[1],y[1])
def ok(x):return x[0]<=x[1]
def hit(x,y):return x[0]<=y[1] and y[0]<=x[1]
def labels(B,y,last):return [j for j in range(last+1) if hit(B[j],y)]

def prescan(e):
    # No input upper bound on M. The coarse maximum is checked below.
    A=[T]
    C=[0]*(N-3)+[989*T//100,11*T,1186*T//100]
    for i in range(1,N):
        u=(1932*A[-1]//1000 if i==1 else 2*A[-1])
        A.append(min(u,T+A[e[i]]) if e[i]<i else u)
    for i in range(di,0,-1):
        C[i-1]=max(C[i-1],C[i]//2)
        if e[i]<i:C[e[i]]=max(C[e[i]],C[i]-T)
    C=[max(C[:i+1]) for i in range(N)]
    if any(l>r for l,r in zip(C,A)):return
    cap=[0]
    t=e[di]
    W={(i,j):2 for i in range(N) for j in range(e[i],i) if i==di or j<t}
    for i in range(N):
        h=cap[-1]+sum(W[i,j] for (r,j) in W if r==i)
        if 20*A[i]<17*11*T:
            used=sum(a+A[i]>=1186*T//100 for a in A)
            h=min(h,used**2-2)
        for j in range(i):
            if 5*C[j]>=4*12*T:
                crossing=sum(w for (r,t),w in W.items() if t<j<=r<=i)
                h=min(h,cap[j]+crossing+(i+1-j)**2//2)
        cap.append(h)
    if cap[-1]<nneed:return
    B=[(S*l//T,-(-S*r//T)) for l,r in zip(C,A)]
    stats['largest_M_grid']=max(stats['largest_M_grid'],B[mi][1])
    assert B[mi][1] <= 17*S
    return B

def test(B,e,qind,xind):
    # Return 1 for interval rejection, 2 for population, 3 for flanks,
    # 4 for prefix. A return of 0 requires subdivision.
    for _ in range(4):
        for i in range(1,N):
            a,b=B[i]
            a=max(a,B[i-1][0])
            b=min(b,-(-1932*B[i-1][1]//1000) if i==1 else 2*B[i-1][1])
            if e[i]<i:b=min(b,S+B[e[i]][1])
            if e[i]:a=max(a,S+B[e[i]-1][0])
            if a>b:return 1
            B[i]=(a,b)
        for i in range(di,0,-1):
            a,b=B[i]
            if b<a:return 1
            B[i-1]=inter(B[i-1],(a//2,b))
            if e[i]<i:
                l,r=B[e[i]]
                B[e[i]]=max(l,a-S),r
            if e[i]:
                l,r=B[e[i]-1]
                B[e[i]-1]=l,min(r,b-S)
        if not ok(B[0]):return 1
        M=B[mi]
        X=inter(B[xind],(0,M[1]))
        if not ok(X):return 1
        f=root(minus(sq(M),div(sq(X),4)))
        H=plus(one,f); P=plus(one,scale(f,2)); DS=plus(sq(M),P); D=root(DS)
        B[di]=inter(B[di],D)
        B[mi]=inter(B[mi],(B[di][0]-S,B[di][1]-F))
        B[mi-1]=inter(B[mi-1],(math.isqrt(max(0,(sq(M)[0]-P[1])*S)),B[mi-1][1]))
        if any(not ok(x) for x in B):return 1
        u=ratio(root(P),M)
        u2=sq(u);u4=sq(u2);u6=mul(u4,u2)
        poly=minus(plus(minus(one,div(u2,3)),div(u4,5)),div(u6,7))
        if 7*(8*mul(u,poly)[0]+ratio(X,D)[0])>22*S:return 1
    B[:]=[(max(v[0] for v in B[:i+1]),min(v[1] for v in B[i:])) for i in range(N)]
    if any(not ok(b) for b in B):return 1
    # The metric intervals may be wider than the final rank boxes.
    # Only the rank list uses the final monotone endpoint clipping.
    mates=min(2*(di-e[di]),xind+2)
    W={}
    flanks={}
    possible=0
    for i in range(1,di):
        for j in range(e[i],i):
            r,s=B[i],B[j]
            x=inter(minus(r,s),zeroone)
            y=plus(r,s)
            if not ok(x) or y[1]<S:continue
            y=max(S,y[0]),y[1]
            a=div(plus(one,mul(x,y)),2)
            z=root(div(mul(minus(sq(y),one),minus(one,sq(x))),4))
            base=minus(plus(DS,sq(r)),scale(mul(H,a),2))
            l=minus(base,mul(X,z));g=plus(base,mul(X,z))
            if l[1]<=0 or DS[1]<g[0]:continue
            L,G=root(l),root(g)
            left=labels(B,L,mi);right=labels(B,G,mi if i==mi else di)
            if not left or not right:continue
            toward=(i>=qind and a[1]>=S and g[0]<=sq(M)[1])
            if not toward and not hit(g,DS):continue
            W[i,j]=2 if labels(B,scale(z,2),di) else 1
            if not toward:continue
            possible+=W[i,j]
            right=labels(B,G,mi)
            if not right or min(left)>=max(right):continue
            L=inter(L,(B[min(left)][0],B[max(right)-1][1]))
            G=inter(G,(B[min(left)+1][0],B[max(right)][1]))
            u=ratio(plus(minus(sq(r),one),mul(X,z)),scale(H,2))
            a=max(a[0],S+u[0]),a[1]
            if a[0]>min(a[1],r[1]):continue
            z=inter(z,(0,1+math.isqrt(max(0,(sq(r)[1]-sq(a)[0])*S))))
            if all(map(ok,[z,L,G])):flanks[i,j]=(a,z,L,G)
    if possible<6 or mates+sum(W.values())<nneed:return 2
    # In crossing counts into a high block, allow two for each mate record.
    W.update({(di,j):2 for j in range(e[di],di)})
    cap=[0]
    for i in range(N):
        w=cap[-1]+(mates if i==di else sum(v for (p,q),v in W.items() if p==i))
        if i<di and B[i][1]<H[0]:
            supports=[t for t in range(N) if B[t][1]+B[i][1]>=D[0]]
            assert di in supports
            if 2*X[1]*B[i][1]<P[0]*S:supports.remove(di)
            if B[i][1]>=S:assert mi in supports
            w=min(w,len(supports)**2-int(di in supports)-int(B[i][1]>=S))
        for j in range(i):
            if 5*B[j][0]>=4*D[1]:
                w=min(w, cap[j]+sum(v for (p,q),v in W.items() if q<j<=p<=i)+(i+1-j)**2//2)
        cap.append(w)
    if cap[-1]<nneed:return 4
    # Directed flank links, then all composable two-step paths.
    arcs=set()
    for p,(a,z,L,G) in flanks.items():
        for q,(b,w,U,V) in flanks.items():
            if not (p[0]<q[0] and p[1]<q[1]):continue
            if min(B[q[0]][1]-B[p[0]][0],b[1]-a[0],L[1]-U[0],G[1]-V[0])<=F:continue
            if labels(B,root(plus(sq(minus(a,b)),sq(minus(z,w)))),mi):arcs.add((p,q))
    chains={(p,q,r) for p,q in arcs for t,r in arcs if t==q}
    mid={q for p,q,r in chains}
    head={p for p,q,r in chains}
    tail={r for p,q,r in chains}
    def match(A,C):
        for p in A:
            for q in C:
                if p==q and W[p]<2:continue
                a,z,*_=flanks[p]
                b,w,*_=flanks[q]
                if hit(plus(sq(minus(a,b)),sq(plus(z,w))),DS):return True
        return False
    return 0 if match(mid,mid) and match(head,tail) else 3

stats=Counter()
maxdepth=0
for tail in combinations_with_replacement(range(N-1),N-1):
    e=(0,)+tail
    if any(j>i for i,j in enumerate(e)):continue
    stats['words']+=1
    if sum(i-j for i,j in enumerate(e)) < (nneed+1)//2:continue
    stats['enough']+=1
    BB=prescan(e)
    if BB is None:continue
    stats['retained']+=1
    for qind in range(mi):
        if not hit(one,BB[qind]):continue
        for xind in range(mi):
            B=BB.copy()
            B[qind]=one
            stats['roots']+=1
            todo=[(B,0)]
            while todo:
                B,dep=todo.pop()
                maxdepth=max(maxdepth,dep)
                v=test(B,e,qind,xind)
                stats[v]+=1
                if v:continue
                w,i=max((r-l,-i) for i,(l,r) in enumerate(B[:di]))
                if w<=1 or dep>=100:
                    raise ArithmeticError(("unresolved box", e, qind, xind, B))
                i=-i
                C=B.copy()
                u,v=B[i];m=(u+v)//2
                C[i]=u,m;B[i]=m,v
                todo.extend([(B,dep+1),(C,dep+1)])
assert stats['roots']+stats[0]==sum(stats[i] for i in range(1,5))
assert (stats['words'],stats['enough'],stats['retained']) == (11934,10283,82)
assert stats['largest_M_grid']==17*S
assert (stats['roots'], stats[0], maxdepth)==(1008,3982,19)
assert [stats[i] for i in range(1,5)]==[2729,1096,375,790]
print('words / enough records / retained:',stats['words'],stats['enough'],stats['retained'])
print('max implied M:',stats['largest_M_grid']//S)
print('roots / splits / depth:',stats['roots'],stats[0],maxdepth)
print('bound / population / flanks / prefix:',*[stats[i] for i in range(1,5)])
print('open: 0')

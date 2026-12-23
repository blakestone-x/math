#!/usr/bin/env python3
"""Unbounded symbolic finite-partition proof of an exact Grundy formula.
Eight representative (a,beta) pairs cover every odd a>=3 and positive even
beta<a by the affine threshold-gap classification in the manuscript.
"""
MOVES=lambda a,beta:((0,1),(1,0),(a,1),(beta,-1))
def formula_reduced(a,r,s):
    return (r+s)%2 + 2*int(r>=a and s>=1)

def thresholds(a,beta):
    p=a+beta
    R={0,p,a};S={0,1,2}
    for u,v in MOVES(a,beta):
        R|={u,u+p}
        S|={v,v+2}
        for d in (-1,0,1):
            R.add(u+a+p*d)
            S.add(v+1+2*d)
    return sorted(i for i in R if i>=0),sorted(i for i in S if i>=0)
def representatives(vals):
    # threshold intervals [l,h), all nonnegative; tail unbounded.
    assert vals[0]==0
    out=[]
    for i,l in enumerate(vals):
        h=vals[i+1] if i+1<len(vals) else l+2
        for z in (l,l+1):
            if z<h:out.append(z)
    return out

def mex(nums):
    ans=0
    while ans in nums:ans+=1
    return ans

def symbolic(a,beta):
    p=a+beta
    R,S=thresholds(a,beta)
    cnt=[0,0];hist={}
    for r in representatives(R):
        for s in representatives(S):
            if r>=p and s>=2:continue
            expect=formula_reduced(a,r,s)
            for positive_m in (0,1):
                opts=set()
                for u,v in MOVES(a,beta):
                    if not positive_m and (r<u or s<v):continue
                    d=min((r-u)//p,(s-v)//2)
                    assert -1<=d<=1 and positive_m+d>=0
                    rr=r-u-p*d;ss=s-v-2*d
                    assert rr>=0 and ss>=0 and (rr<p or ss<2)
                    opts.add(formula_reduced(a,rr,ss))
                assert mex(opts)==expect,(a,r,s,positive_m,opts,expect)
                cnt[positive_m]+=1
                h=(positive_m,expect,tuple(sorted(opts)))
                hist[h]=hist.get(h,0)+1
    print("a",a,"beta",beta,"r thresholds",R,"s thresholds",S,"checks",cnt)
    print("option-set histogram",sorted(hist.items()))
for a,beta in ((5,2),(7,2),(9,4),(11,4),(3,2),(5,4),(7,4),(9,6)):symbolic(a,beta)

# Independent ordinary integer Grundy check under safe truncated boundary.
def ordinary(a,beta,X,K):
    G=[]
    for x in range(X):
        c=[]
        # Negative vertical coordinate in a move may increase k by 1 while
        # horizontal decreases by >=a-1, so this sloping ceiling is safe.
        for k in range(K-2*x):
            opts=[]
            for u,v in MOVES(a,beta):
                if x>=u and k>=v:
                    opts.append(c[k-v] if u==0 else G[x-u][k-v])
            c.append(mex(opts))
        G.append(c)
    n=0;p=a+beta
    for x,c in enumerate(G):
        for k,v in enumerate(c):
            m=min(x//p,k//2);r=x-p*m;s=k-2*m
            assert v==formula_reduced(a,r,s),(a,x,k,v)
            n+=1
    return n
cnt=sum(ordinary(a,beta,60,180) for a in range(3,22,2) for beta in range(2,a,2))
print("ordinary exact Grundy entries",cnt)
print("ODD TRANSFER FAMILY SYMBOLIC CHECK PASS")


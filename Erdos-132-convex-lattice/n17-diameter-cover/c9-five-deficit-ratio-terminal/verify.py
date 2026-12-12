"""Exact interval closure of the N17 five-deficit diameter nine-cycle ledger."""
ROWS="\"use strict\";\nconst assert=require(\"node:assert/strict\");\nconst N=9,K=5,pair=(a,b)=>a<b?[a,b]:[b,a],strictSmaller=(a,b)=>a[0]<=b[0]&&a[1]<=b[1]&&(a[0]!==b[0]||a[1]!==b[1]);\nfunction norm(w){\n let str=w.join(\"\"),r=str;\n for(const t of [str,str.split(\"\").reverse().join(\"\")])for(let j=0;j<N;j++){let a=t.slice(j)+t.slice(0,j);if(a<r)r=a;}\n return r;\n}\nconst c=[0,0,0],pat={},maxP={},W=[];\nfunction f(w,mask){\n if(w.length<N){for(let a=1;a<=K;a++)f(w.concat(a),mask|(1<<a));return;}\n if(mask!==62||w[0]!==1||norm(w)!==w.join(\"\"))return;\n c[0]++;\n const g=[];\n for(let i=0;i<N;i++){\n  let a=w[i],b=w[(i+1)%N],d=w[(i+2)%N];\n  if(a===K||d===K)g.push([i,b,Math.min(a,d)]);\n }\n if(g.some((a,i)=>g.slice(i+1).some(b=>Math.sign(a[1]-b[1])!==Math.sign(a[2]-b[2]))))return;\n c[1]++;\n const e=w.map((a,i)=>pair(a,w[(i+1)%N])),Fmin=e.map(p=>!e.some(q=>strictSmaller(q,p)));\n if(g.some(([i])=>!Fmin[(i+4)%N]&&!Fmin[(i+6)%N]))return;\n c[2]++;\n const counts=Array.from({length:K},(_,i)=>w.filter(t=>t===i+1).length);\n const k=counts.slice().sort((a,b)=>b-a).join(\"\");\n pat[k]=(pat[k]??0)+1; maxP[counts.at(-1)]=(maxP[counts.at(-1)]??0)+1;W.push(w.join(\"\"));\n}\nf([1],2);\nconst sample=W.filter(w=>w.split(\"5\").length-1===2);\nassert.deepEqual(c,[46400,7769,1392]);\nassert.deepEqual(pat,{\"22221\":112,\"32211\":699,\"33111\":199,\"42111\":342,\"51111\":40});\nassert.deepEqual(maxP,{\"1\":1380,\"2\":12});\nassert.deepEqual(sample,[\"121235452\",\"121345543\",\"122135453\",\"123215445\",\"123455432\",\"124215335\",\"125335214\",\"125445213\",\"132315445\",\"132455423\",\"135422453\",\"142355324\"]);\nconsole.log(JSON.stringify(W));"
from functools import lru_cache
from fractions import Fraction as Q
from math import factorial
from collections import Counter
import subprocess,json,hashlib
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
        x0=x1=T;y0=y1=0; m=[0]*5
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
def labels(w):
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
    D0=[set(range(7)) for _ in E]+[set(range(g[2]+1,6)) for g in G]
    arcs=[]
    for f,a in enumerate(I):
      for j,b in enumerate(I):
        if len(a)==len(b) and a!=b and all((x-y)*s<=0 for x,y,s in zip(a,b,sign[f])):
            arcs.append((f,j)) # numeric label f strictly less than j
            if len(a)==2:D0[f].discard(6)
    return E,G,I,sign,D0,arcs,ways
def row(w, budget=1000, depth=25):
    W=[w.count(i) for i in range(5)]
    E,G,I,sign,D0,arcs,ways=labels(w)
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
            fcap=[j for j in range(len(E)) if 6 in dom[j]]
            gcap=[j for j in range(len(E),len(I)) if 5 in dom[j]]
            if not fcap or not gcap:return False
            if len(fcap)==1:dom[fcap[0]]={6}
            if len(gcap)==1:dom[gcap[0]]={5}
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
        j=max(range(5),key=lambda j:H[j]-L[j]);m=(L[j]+H[j])//2
        if not L[j]<m<H[j]:return work,dp,L,H,dom
        LH=H.copy();LH[j]=m;HL=L.copy();HL[j]=m
        todo.extend(((L.copy(),LH,[x.copy() for x in dom],d+1),(HL,H.copy(),[x.copy() for x in dom],d+1)))
    return work,dp,None,None,None

def main():
    cmd=subprocess.run(["node","-"],input=ROWS,check=True,capture_output=True,text=True)
    words=sorted(json.loads(cmd.stdout))
    assert len(words)==1392 and len(set(words))==1392
    h=hashlib.sha256(json.dumps(words,separators=(",",":")).encode()).hexdigest()
    print("input canonical rank words:",len(words))
    print("input word digest:",h)
    sizes=Counter();maxtypes=Counter(); work=0;dep=0; maxwork=0
    for w in words:
        v=list(int(a)-1 for a in w)
        n,d,l,h,dom=row(v,180,18)
        assert l is None,(w,n,d,l,h,dom)
        work+=n;dep=max(dep,d);maxwork=max(maxwork,n)
        sizes["".join(map(str,sorted(Counter(w).values(),reverse=True)))]+=1
        maxtypes[w.count("5")]+=1
    assert work==2056
    assert maxtypes=={1:1380,2:12},maxtypes
    print("eliminated / remaining:",len(words),0)
    print("exact boxes / max row boxes / max row depth:",work,maxwork,dep)
    print("eliminated by multiplicity:",sorted(sizes.items()))
    print("eliminated by maximum multiplicity:",sorted(maxtypes.items()))
main()

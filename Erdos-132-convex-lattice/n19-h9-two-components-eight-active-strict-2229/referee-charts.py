"""Independent interval cross-check of the listed 2229 charts, 43 fractional bits."""
from itertools import combinations as C
from math import isqrt
import sys
Q=2**43
O=(Q,Q)
def edge(a,b):return (min(a,b),max(a,b))
def read(s):return () if s=='-' else tuple((int(s[i]),int(s[i+1])) for i in range(0,len(s),2))
class Reject(Exception):pass
def plus(a,b):return a[0]+b[0],a[1]+b[1]
def minus(a,b):return a[0]-b[1],a[1]-b[0]
def scale(a,r=1,s=1):return a[0]*r//s,-((-a[1]*r)//s)
def times(a,b):
    z=a[0]*b[0],a[0]*b[1],a[1]*b[0],a[1]*b[1]
    return min(z)//Q,-((-max(z))//Q)
def sq(a):
    x=max(0,a[0],-a[1])
    y=max(-a[0],a[1])
    return x*x//Q,(y*y+Q-1)//Q
def root(a):
    if a[1]<0:raise Reject
    return isqrt(max(0,Q*a[0])),1+isqrt(Q*a[1])
def ratio(a,b):
    assert b[0]>0
    n=a[0]*Q
    p=-a[1]*Q
    return min(n//b[0],n//b[1]),-min(p//b[0],p//b[1])
def cap(a,b):
    x=max(a[0],b[0])
    y=min(a[1],b[1])
    if y<x:raise Reject
    return x,y
def ranks(values):
    # Sorted by upper bound. Compute the required rank jumps by bit length.
    # As intervals are ordered by upper bound, the current largest
    # rank can absorb a new interval or a later rank can be used.
    capx=0; left=7
    for upper,lower in sorted((v[1],v[0]) for v in values):
        if not capx:capx=upper;continue
        if lower>capx:
            delta=((lower-1)//capx).bit_length()
            jumps=(delta+1)//2
            left-=jumps
            if left<=0:raise Reject
            capx=min(upper,capx<<(2*jumps))
    if capx<<(2*left)<Q:raise Reject
def rootarea(t,x,y):
    if y[1]<x[1]:x,y=y,x
    return root(minus(scale(times(t,x),4),sq(minus(plus(t,x),y))))
def other(t,x,y,u,v,change):
    q=minus(plus(x,v),plus(y,u))
    a=rootarea(t,x,y);b=rootarea(t,u,v)
    return ratio(plus(sq(q),sq((minus if change else plus)(a,b))),scale(t,4))
def derive(D,M,S,U,H):
    cost={e:3 for e in D+M}
    cost.update({e:8 for e in S+U})
    cost.update({e:18 for e in H})
    V=range(8)
    r=[]
    for a,b in C(V,2):
        for i,j in C([v for v in V if v not in (a,b)],2):
            same=((a<i<b)==(a<j<b))
            r.append(((i,j),((a,b),edge(a,i),edge(b,i),edge(a,j),edge(b,j)),same,tuple(sorted((a,b,i,j)))))
    def score(rule):
        ij,(t,x,y,u,v),sam,sig=rule
        return 1+(cost[t]+max(cost[x],cost[y])+max(cost[u],cost[v]))*(1 if t in D+M else 4)
    plan=[];used=set()
    while True:
        p=min((e for e in r if e[0] not in cost and all(t in cost for t in e[1])),key=score,default=None)
        if not p:break
        cost[p[0]]=score(p)
        used.add(p[-1]);plan.append(p)
    rest=sorted([e for e in r if e[0] in cost and all(t in cost for t in e[1])],key=lambda y:score(y)+cost[y[0]])
    additional=[]
    for e in rest:
        if e[-1] not in used:additional.append(e);used.add(e[-1])
    return plan,additional[:16],set(cost)
def run(line):
    vals=line.split()
    D,M,S,U,H=map(read,vals[:5]);free=int(vals[5])
    plan,extras,bases=derive(D,M,S,U,H)
    assert len(bases)==int(vals[7])
    lows=bases-set(D+M)
    extra=[]
    for a,b in S:
        c,=[i for i in range(8) if edge(i,a) in D and edge(i,b) in D]
        for i in set(range(8))-{a,b,c}:
            q=edge(a,i),edge(b,i),edge(c,i)
            if set(q)<=bases:extra.append(q)
    def evaluate(p,z,sign):
        D2=plus(O,p)
        zz=sq(z)
        x=scale(zz,1,4)
        R0=root(minus(O,x))
        R1=root(minus(D2,x))
        shift=ratio(p,plus(R0,R1))
        m=sq(shift)
        low=(max(Q//16384,m[0] if not free else 0),Q)
        m=cap(m,low);zz=cap(zz,low)
        f={e:O for e in M};f.update({e:D2 for e in D})
        for e in S:f[e]=zz
        for e in U:f[e]=cap(f.get(e,low),m)
        if H:
            y=times(z,root(minus(O,scale(m,1,4))))
            x=times(m,(plus if sign else minus)(plus(scale(O,2),scale(minus(p,m),1,2)),y))
            k=ratio(sq(p),scale(x,4))
            h2=minus(O,scale(x,1,4))
            loft=minus(scale(p,1,2),k)
            dif=ratio(loft,plus(root(h2),root(plus(h2,loft))))
            f[H[0]]=cap(plus(k,sq(dif)),low)
        for test in (plan,extras):
            for edge0,(t,x,y,u,v),sam,sig in test:
                p0=other(f[t],f[x],f[y],f[u],f[v],sam)
                f[edge0]=cap(f.get(edge0,low),p0)
            ranks([m]+[f[e] for e in lows])
        q=ratio(shift,R1)
        chain=[m]+[f[e] for e in lows]
        for a,b,c in extra:
            midpoint=scale(plus(f[a],f[b]),1,2)
            res=minus(plus(f[c],m),times(q,minus(plus(D2,f[c]),midpoint)))
            chain.append(cap(res,low))
        ranks(chain)
    perfect=any(len(set(sum(t,())))==8 for t in C(D,4))
    lim=255 if perfect else (441 if free else 346)
    # Start at the same lower limits and round the upper ones up.
    stack=[((Q//75,(lim*Q+999)//1000),(Q//128,Q),s,0) for s in range(1+bool(H))]
    count=maxd=0
    while stack:
        p,z,s,d=stack.pop()
        count+=1;maxd=max(maxd,d)
        try:evaluate(p,z,s)
        except Reject:continue
        assert d<18,(line,p,z,s,d)
        def half(x):
            y=sum(x)//2
            return (x[0],y),(y,x[1])
        stack += [(u,v,s,d+1) for u in half(p) for v in half(z)]
    return count,maxd
def main(rows):
    counts=[]
    for i,line in enumerate(rows):
        counts.append(run(line))
    print(len(rows),'charts',sum(bool(read(s.split()[4])) for s in rows),'dual signs',sum(x for x,y in counts),'boxes',max(y for x,y in counts),'max depth; no open box')
if __name__=='__main__':
    raw=sys.stdin.read().splitlines()
    main(raw[raw.index('D M S U leg free records known boxes depth')+1:-1])

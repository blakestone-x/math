"""Unpacked reference for the rounded decisions. Costs are in units of g.
This intentionally uses ordinary Python lists and sorting, without RAM tables.
The decomposition and the exact direct cases are from the parent folder.
"""
from pathlib import Path
import sys
sys.path.insert(0,str(Path(__file__).resolve().parent.parent))
from p4 import prepare,witness,optimum

def stats(u):
    # maximum internal degree and order of a largest connected component
    if u.kind=='V': return (0,1)
    if u.terminal():
        return len(u)-u.k-1+(1 if u.kind=='T' else u.k-1),len(u)
    x,y=u.left,u.right
    a,b=stats(x),stats(y)
    if u.join: return max(a[0]+len(y),b[0]+len(x)),len(u)
    return max(a[0],b[0]),max(a[1],b[1])

def ordered(u):
    a,b=u.left,u.right
    return (a,b) if len(a)>=len(b) else (b,a)

def plan(u,d,g,p=0):
    # Terminals, binary forks, and homogeneous side batches on unary paths.
    if len(u)<=g:
        return ('leaf',u),[p//g]*len(u)
    if u.terminal():
        return ('spider',u),[d[x]//g for x in u.vertices()]
    a,b=ordered(u)
    if len(b)>g:
        x,dx=plan(a,d,g,p+u.join*len(b))
        y,dy=plan(b,d,g,p+u.join*len(a))
        return ('fork',u.join,x,y,dx,dy),dx+dy
    lo,hi=p//g,(p+len(u)-1)//g
    steps=[]
    used=0
    side=[]
    while len(u)>g and not u.terminal():
        a,b=ordered(u)
        if used+len(b)>g: break
        used+=len(b)
        c=hi if u.join else lo
        steps.append((u.join,b,c))
        side.extend([c]*len(b))
        if u.join: p+=len(b)
        u=a
    y,dy=plan(u,d,g,p)
    return ('packet',steps,y,dy),side+dy

def consume(mark,support):
    # Use each supply to remove the highest affordable demand.
    from bisect import bisect_right
    z=sorted(mark)
    for y in support:
        j=bisect_right(z,y)-1
        if j>=0:z.pop(j)
    return z

def diff(a,b):
    from collections import Counter
    c=Counter(a)
    c.subtract(b)
    assert all(i>=0 for i in c.values())
    return list(c.elements())

def step(join,kept,side,red,cap):
    if join:
        return consume(red,side+[cap-x for x in side])
    white=diff(kept+side,red)
    w=[-x for x in consume([-x for x in white],[-x for x in side])]
    if len(w)!=len(white)-len(side):return None
    return diff(kept,w)

def leaf_ok(u,c,R,cap):
    deg,component=stats(u)
    return len(R)<=(component if 2*c<=cap else deg+1)

def walk(tree,D,R,cap):
    ty=tree[0]
    if ty=='leaf':
        u=tree[1]
        if leaf_ok(u,D[0],R,cap):
            if len(u)==1:return u.lo
            # Choose max internal degree, or any quasi-star center of
            # a largest component when all pairs are affordable.
            if 2*D[0]>cap:
                def best(v):
                    if v.terminal():return v.lo
                    a,b=v.left,v.right
                    return best(max([a,b],key=lambda c:stats(c)[0]+v.join*(len(v)-len(c))))
                return best(u)
            while u.kind=='U':u=max([u.left,u.right],key=lambda v:stats(v)[1])
            if u.terminal():return u.lo
            return min([u.left,u.right],key=len).lo
        return None
    if ty=='spider':
        u=tree[1]
        if D[0]+D[u.k]<=cap or sum(y>=D[u.k] for y in diff(D,R))>=len(u.requests()):
            return u.lo
        return None
    if ty=='fork':
        _,join,x,y,dx,dy=tree
        for a,da,db in ((x,dx,dy),(y,dy,dx)):
            r=step(join,da,db,R,cap)
            if r is not None:
                z=walk(a,da,r,cap)
                if z is not None:return z
        return None
    _,steps,y,dy=tree
    for join,b,c in steps:
        side=[c]*len(b)
        D=D[len(b):]
        # Check the exit directly by counts, without building its profile.
        if join:
            w=sum(x>=c for x in diff(D+side,R))+sum(x+c<=cap for x in D)
            q=max(0,len(b)-w)
        else:
            q=len(R) if all(x<=c for x in R) else len(b)+1
        if q<=len(b) and leaf_ok(b,c,[c]*q,cap):
            return walk(('leaf',b),side,[c]*q,cap)
        R=step(join,D,side,R,cap)
        if R is None:return None
    return walk(y,dy,R,cap)

def trial(t,g):
    u,d=prepare(t)
    tree,D=plan(u,d,g)
    def test(cap):return walk(tree,D,D,cap)
    return test

def solve(t,start=None):
    u,d=prepare(t)
    if u.terminal() or max(d)==len(d)-1 or (len(u.kids)==2 and min(map(len,u.kids))==2 and all(c.kind=='U' for c in u.kids)):
        return optimum(t)
    if start is None:start=1<<(len(d).bit_length()-1)
    assert start>=1 and start&(start-1)==0
    g=start
    lower,upper=0,2*len(d)
    while g:
        yes=trial(t,g)
        l,h=max(0,lower//g-4),upper//g+2
        while l<h:
            mid=(l+h)//2
            if yes(mid) is None:l=mid+1
            else:h=mid
        lower,upper=max(lower,l*g-2*(g-1)),min(upper,l*g+4*(g-1))
        assert lower<=upper
        g//=2
    z=yes(l)
    k=max(max(d),l-2)
    return k,witness(u,d,k,z)

if __name__=='__main__':
    print(solve(('J',('U',(),()),('U',(),(),()),('U',(),(),()))))

"""Exact STC for P4-sparse graphs on a reduced decomposition.
Tree syntax: () leaf, ('J',...) join, ('U',...) union, ('T',k,head)
thin spider or ('F',k,head) thick spider, with None for the empty head.
Spider leaves are numbered body, legs, head, each from left to right.
"""
from bisect import bisect_left
from cotree import Profile

class Node:
    def __init__(self,kind,lo):
        self.kind,self.lo,self.kids=kind,lo,[]
        self.join=kind=='J'
    def __len__(self): return self.hi-self.lo
    def vertices(self): return range(self.lo,self.hi)
    def requests(self):
        return range(self.lo+self.k+(self.kind=='T'), self.lo+(2*self.k if self.kind=='T' else self.k+1))
    def terminal(self): return self.kind not in ('J','U')

def prepare(t):
    stack=[(t,None)]
    n=0
    while stack:
        s,v=stack.pop()
        if s is None:
            v.hi=n
            if not v.terminal():
                a=v.kids[0]
                for b in v.kids[1:]:
                    c=v if b is v.kids[-1] else Node(v.kind,a.lo)
                    c.left,c.right,c.hi=a,b,b.hi
                    a=c
            continue
        u=Node(s[0] if s else 'V',n)
        if v is None: root=u
        else: v.kids.append(u)
        if not s:
            n+=1
            u.hi=n
        else:
            stack.append((None,u))
            if u.terminal():
                u.k=s[1]
                n+=2*u.k
                if s[2] is not None: stack.append((s[2],u))
            else:
                stack.extend((child,u) for child in reversed(s[1:]))
    d=[0]*n
    stack=[(root,0)]
    while stack:
        u,p=stack.pop()
        if u.kind=='V':
            d[u.lo]=p
        elif u.terminal():
            k=u.k
            ell=1 if u.kind=='T' else k-1
            for i in range(u.lo,u.lo+k):
                d[i]=p+len(u)-k-1+ell
                d[i+k]=p+ell
            if u.kids: stack.append((u.kids[0],p+k))
        else:
            for c in u.kids: stack.append((c,p+(len(u)-len(c) if u.join else 0)))
    return root,d

def finish(node,deg,K,available):
    if node.kind=='V': return True
    needed=len(node.requests())
    limit=K+2-deg[node.lo+node.k]
    return deg[node.lo]<=limit or available(limit)>=needed

def centers(root,deg,K):
    """Representative feasible centers (one body vertex per spider) for K >= maximum degree."""
    if K<max(deg): raise ValueError('threshold below maximum degree')
    q=[K+2-d for d in deg]
    result=[]
    def walk(node,keys,counts):
        # One heavy path. The initial counts describe external free neighbors.
        if len(node)==1:
            result.append(node.lo)
            return
        diff=[v-(counts[i-1] if i else 0) for i,v in enumerate(counts)]
        plus=diff.copy()
        minus=diff.copy()
        for x in node.vertices():
            i=bisect_left(keys,deg[x])
            if i<len(keys): plus[i]+=1
            minus[bisect_left(keys,q[x])]-=1
        R,P,B=Profile(diff),Profile(plus),Profile(minus)
        while not node.terminal():
            h,l=node.left,node.right
            if len(h)<len(l): h,l=l,h
            # For the light continuation exclude its leaves from both
            # prospective profiles. The heavy side is now the whole batch.
            small=sorted(set(q[x] for x in l.vertices()))
            idx=[bisect_left(keys,t) for t in small]
            pos=[(bisect_left(keys,deg[x]),bisect_left(keys,q[x]))
                 for x in l.vertices()]
            for i,j in pos:
                if i<len(keys): P.add(i,-1)
                B.add(j,1)
            if node.join:
                walk(l,small,[P.value(j) for j in idx])
            elif B.m[1]>=0:
                walk(l,small,[B.suffix_min(j) for j in idx])
            # P and B already contain just the heavy side and the old R.
            # Process the light side explicitly for the heavy continuation.
            for i,j in pos:
                if node.join:
                    if i==len(keys): continue
                    col,delta=i,1
                else:
                    col,delta=R.last(j),-1
                    if col is None: return
                for tree in (R,P,B): tree.add(col,delta)
            node=h
        if finish(node,deg,K,lambda z:R.value(bisect_left(keys,z))):
            result.append(node.lo)
    keys=sorted(set(q))
    walk(root,keys,[0]*len(keys))
    return result

def witness(root,deg,K,r):
    """Replay the selected root-to-leaf path with actual vertex IDs."""
    bins=[[] for _ in deg]
    count=Profile([0]*len(deg))
    u=root
    edges=[]
    while not u.terminal():
        a,b=u.left,u.right
        if r>=b.lo: a,b=b,a
        for x in b.vertices():
            if u.join:
                bins[deg[x]].append(x)
                count.add(deg[x],1)
                edges.append((r,x))
            else:
                j=count.last(min(len(deg)-1,K+2-deg[x]))
                if j is None: raise ValueError('infeasible center')
                edges.append((bins[j].pop(),x))
                count.add(j,-1)
        u=a
    if u.kind!='V':
        assert r==u.lo
        req=u.requests()
        edges.extend((r,y) for y in u.vertices() if y!=r and y not in req)
        for x in req:
            if deg[r]+deg[x]-2<=K:
                y=x-u.k if u.kind=='T' else r+1
            else:
                j=count.last(min(len(deg)-1,K+2-deg[x]))
                assert j is not None
                y=bins[j].pop()
                count.add(j,-1)
            edges.append((y,x))
    return edges

def plain(C):
    if C.kind=='V': return C.lo,[]
    if C.terminal():
        r=C.lo
        req=C.requests()
        return r, ([(r,x) for x in C.vertices() if x!=r and x not in req]+
                   [(x-C.k if C.kind=='T' else r+1,x) for x in req])
    P=min(C.kids,key=len)
    r=P.lo
    Y=[x for x in C.vertices() if x not in P.vertices()]
    return r,[(r,x) for x in Y]+list(zip(Y,range(r+1,P.hi)))

def sparse(root,d,low):
    # Group supplies by the next batch of demands and retain t cheapest.
    n=len(d)
    bydeg=[[] for _ in d]
    for x,c in enumerate(d): bydeg[c].append(x)
    order=[x for b in bydeg for x in b]
    best=2*n+1
    chosen=None
    for r in range(n):
        t=n-1-d[r]
        if t>d[r] or t*(d[r]+1)>sum(d): continue
        u=root
        release=[-1]*n
        requests=[]
        while not u.terminal():
            a,b=u.left,u.right
            if r>=b.lo: a,b=b,a
            if u.join:
                for y in b.vertices(): release[y]=len(requests)
            else:
                requests.extend(b.vertices())
            u=a
        if r!=u.lo: continue
        if u.kind!='V':
            for y in range(r+1,r+u.k): release[y]=len(requests)
            requests.extend(u.requests())
        assert len(requests)==t
        groups=[[] for _ in range(t)]
        for y in order:
            j=release[y]
            if 0<=j<t and len(groups[j])<t: groups[j].append(y)
        def test(K,record=False):
            pairs=[]
            free=[]
            for i,x in enumerate(requests):
                free.extend(groups[i])
                j=max((j for j,c in enumerate(free) if d[c]+d[x]<=K+2),
                      key=lambda j:d[free[j]],default=None)
                if j is None: return False
                y=free.pop(j)
                if record: pairs.append((y,x))
            if record:
                # The terminal spider's body vertices are interchangeable
                # in the cost test. Restore the actual incident edges.
                if u.kind!='V':
                    pairs=[((x-u.k if u.kind=='T' else r+1) if y in u.vertices() else y,x)
                           for y,x in pairs]
                non=[False]*n
                for x in requests: non[x]=True
                return [(r,y) for y in range(n) if y!=r and not non[y]]+pairs
            return True
        a,b=low,2*n+1
        while a<b:
            mid=(a+b)//2
            if test(mid): b=mid
            else: a=mid+1
        if a<best: best,chosen=a,test(a,True)
    return best,chosen

def optimum(t,mode='auto'):
    u,d=prepare(t)
    n=len(d)
    assert u.kind!='U'
    if n==1: return 0,[]
    if u.terminal():
        return d[0]+d[u.k]-2,plain(u)[1]
    if max(d)==n-1:
        r=d.index(n-1)
        return max(d[x] for x in range(n) if x!=r),[(r,y) for y in range(n) if y!=r]
    if len(u.kids)==2 and min(map(len,u.kids))==2 and all(c.kind=='U' for c in u.kids):
        hubs,H=sorted(u.kids,key=len)
        a,b=hubs.vertices()
        C=min(H.kids,key=len)
        r,T=plain(C)
        T.extend([(r,a),(r,b)])
        T.extend((a,x) for x in H.vertices() if x not in C.vertices())
        return n-2,T
    if mode=='sparse' or (mode=='auto' and sum(d)<n*n.bit_length()**3):
        return sparse(u,d,max(d))
    else:
        k,b=max(d),2*n
        while k<b:
            m=(k+b)//2
            if centers(u,d,m): b=m
            else: k=m+1
        r=centers(u,d,k)[0]
    return k,witness(u,d,k,r)

if __name__=='__main__':
    print(optimum(('J',('U',(),()),('T',3,None))))

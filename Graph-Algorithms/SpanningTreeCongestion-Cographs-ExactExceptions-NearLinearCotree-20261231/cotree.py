"""Exact unweighted spanning-tree congestion from a reduced cotree.
A leaf is (). A nonleaf is a tuple of >=2 children. Labels alternate, with
join at the root. Vertex numbers are zero-based, in left-to-right order.
The graph is never expanded. Python 3.10+, standard library only.
"""
from bisect import bisect_left

class Node:
    __slots__ = ('lo','hi','join','kids','left','right')
    def __init__(self, lo, join):
        self.lo, self.join, self.kids = lo, join, []
    def __len__(self):
        return self.hi-self.lo
    def vertices(self):
        return range(self.lo,self.hi)

def prepare(shape):
    # Keep the original children for detecting the exceptional root.
    stack=[(shape,True,None)]
    n=0
    while stack:
        t,j,parent=stack.pop()
        if t is None:
            parent.hi=n
            a=parent.kids[0]
            for b in parent.kids[1:]:
                c=parent if b is parent.kids[-1] else Node(a.lo,parent.join)
                c.left,c.right,c.hi=a,b,b.hi
                a=c
            continue
        u=Node(n,j)
        if parent is None: root=u
        else: parent.kids.append(u)
        if not t:
            n+=1
            u.hi=n
        else:
            if len(t)<2: raise ValueError('unary cotree node')
            stack.append((None,None,u))
            stack.extend((child,not j,u) for child in reversed(t))
    deg=[0]*n
    stack=[(root,0)]
    while stack:
        u,d=stack.pop()
        if len(u)==1:
            deg[u.lo]=d
        else:
            a,b=u.left,u.right
            stack.append((a,d+(len(b) if u.join else 0)))
            stack.append((b,d+(len(a) if u.join else 0)))
    return root,deg

class Profile:
    """Store differences of a cumulative array, with minimum nonempty prefix."""
    __slots__=('n','s','m')
    def __init__(self,diffs):
        self.n=n=1<<(len(diffs)-1).bit_length()
        self.s=s=[0]*n+diffs+[0]*(n-len(diffs))
        self.m=m=s.copy()
        for i in range(n-1,0,-1):
            s[i]=s[2*i]+s[2*i+1]
            m[i]=min(m[2*i],s[2*i]+m[2*i+1])
    def add(self,j,delta):
        s,m=self.s,self.m
        i=self.n+j
        s[i]+=delta
        m[i]=s[i]
        i//=2
        while i:
            s[i]=s[2*i]+s[2*i+1]
            m[i]=min(m[2*i],s[2*i]+m[2*i+1])
            i//=2
    def value(self,j):
        i=self.n+j
        total=self.s[i]
        while i>1:
            if i&1: total+=self.s[i-1]
            i//=2
        return total
    def suffix_min(self,j):
        i=self.n+j
        s,m=self.s,self.m
        val=s[i]
        best=val
        while i>1:
            if i&1:
                val+=s[i-1]
                best+=s[i-1]
            else:
                best=min(best,val+m[i+1])
                val+=s[i+1]
            i//=2
        return best
    def last(self,j):
        # Used only when every difference is nonnegative.
        rank=self.value(j)
        if not rank: return None
        i=1
        while i<self.n:
            i*=2
            if rank>self.s[i]:
                rank-=self.s[i]
                i+=1
        return i-self.n

def centers(root,deg,K):
    """All centers of feasible quasi-stars for K >= maximum degree."""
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
        while len(node)>1:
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
    while len(u)>1:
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
    return edges

def optimum(shape):
    root,d=prepare(shape)
    n=len(d)
    if n==1: return 0,[]
    if max(d)==n-1:
        r=d.index(n-1)
        return max(d[x] for x in range(n) if x!=r),[(r,y) for y in range(n) if y!=r]
    if len(root.kids)==2 and min(map(len,root.kids))==2:
        hubs,H=sorted(root.kids,key=len)
        u,v=hubs.vertices()
        C=min(H.kids,key=len)
        P=min(C.kids,key=len) if len(C)>1 else C
        r=P.lo
        Y=[x for x in C.vertices() if x not in P.vertices()]
        T=[(r,x) for x in Y]+list(zip(Y,range(r+1,P.hi)))
        T.extend([(r,u),(r,v)])
        T.extend((u,x) for x in H.vertices() if x not in C.vertices())
        return n-2,T
    low,high=max(d),2*n
    while low<high:
        k=(low+high)//2
        if centers(root,d,k): high=k
        else: low=k+1
    r=centers(root,d,low)[0]
    return low,witness(root,d,low,r)

if __name__=='__main__':
    edge=((),())
    print(optimum(((edge,edge),((),()))))

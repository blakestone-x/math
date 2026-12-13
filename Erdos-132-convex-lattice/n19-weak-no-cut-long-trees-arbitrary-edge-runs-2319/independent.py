"""Independent checks of the 2319 groups. Python 3 standard library only.
Use literal oriented block lists and a separate bit-mask allocation count.
"""
from itertools import combinations, product
from collections import Counter
from fractions import Fraction as F

def e(a,b):return tuple(sorted((a,b)))
def jump(p,q):
    return {e(p[0],q[1]),e(p[1],q[0])}
def cyclic(a):
    b=sorted(a)
    return len(set(a))==len(a) and any(b[i:]+b[:i]==a for i in range(len(a)))
def checkcycle(blocks):
    # E, L+, L- expand to individual cells. L has three alternating
    # steps; all other expansions preserve the same extreme labels in order.
    h=len(blocks)
    n0=h+sum(2 if x==1 else int(x!=0) for x in blocks)
    x,y=-1,n0-1
    b=[]
    for kind in blocks:
        x+=1;y+=1
        v=[(x,y)]
        if kind:
            for d in (kind,-kind,kind):
                x+=int(d==1);y+=int(d==-1)
                v.append((x,y))
        b.append(v)
    assert x==n0-1 and y==sum(5 if q else 2 for q in blocks)-1
    B=b+[[p[::-1] for p in v] for v in b]
    slots=set().union(*(jump(B[j][-1],B[j+1][0]) for j in range(h)))
    D={e(*p) for v in b for p in v}
    assert len(slots)==2*h
    paid=set(); consumed=[]
    for j,t in enumerate(blocks):
        if not t:continue
        g=j+1
        while len(B[g])==1:g+=1
        k=g-j-1
        consumed.extend(x%h for x in range(j,g))
        terminals={(j,1),(g%h,0)}
        assert not (terminals&paid)
        paid|=terminals
        if k<2:continue
        assert k<=7
        C['groups k>=2']+=1
        for s in range(j+1,g):
            a,m,b=B[s-1][-1],B[s][0],B[s+1][0]
            Z,T=a; W,R=m; N,S=b
            assert cyclic([W,N,T,R,S,Z])
            assert {e(l,r) for l in a for r in b}.isdisjoint(D|slots)
            assert len({(s-1)%h,s%h,(s+1)%h})==3
            more=[B[d][0] for d in range(j+1,g)]
            more.extend(B[g][q] for q in (0,-1)) if s+1==g else more.extend(B[j][q] for q in (0,-1))
            assert len(more)==k+2
            inds=set(sum(more,()))
            assert set(a+m+b)<=inds
            assert len(inds)==2*k+4
            assert len({v for v in D if set(v)<=inds})==k+2
            C['direction triples']+=1
    assert sorted(consumed)==list(range(h))
    assert len(paid)==2*sum(bool(z) for z in blocks)
    C['cyclic words']+=1
C=Counter()
for h in range(3,9):
    for B in product((0,-1,1),repeat=h):
        if any(B) and sum(5 if t else 2 for t in B)<=19:
            checkcycle(B)
print("literal cyclic expansions:",sorted(C.items()))

# Splitting by selected counts first gives an independent traversal,
# no use of the author's order, DFS or test script.
def table(k):
    tested=0; survivors=[];orientations=0
    for j in product(range(3),repeat=k+1):
        if sum(j)>14-2*k or sum(j)<2:continue
        for b in product(range(3),repeat=k+1):
            raw=sum(j)-sum(b)
            if raw<2: continue
            tested+=1
            c=[0]*(k+2) # insertion debts indexed by actual diameter blocks
            clean=True
            for l,r in zip(range(k),range(1,k+1)):
                if k>=3 and b[l]+b[r]==0 and j[l]+j[r]>0:
                    clean=False;break
                for a,d in ((l,r),(r,l)):
                    if j[a]!=2:continue
                    if (b[a]==0 and b[d]<=1) or (b[a]==1 and b[d]==0):
                        clean=False;break
                    if j[d]>0 and b[a]<2:
                        if l==0:c[0]=3
                        elif r==k:c[k+1]=3
                        else:clean=False;break
                if not clean:break
            if not clean or sum(c)+sum(j)+2*k>14:continue
            for q,w in [(0,0),(k,k+1)]:
                if b[q]==0 and j[q]: c[w]=max(c[w],1)
            if raw<2+sum(c):continue
            survivors.append(' '.join('FAB'[v]+str(u) for u,v in zip(j,b)))
            # Each selected side specifies a row. Each missing leg
            # specifies the row of its left endpoint; its right endpoint
            # has opposite row. Orient every possible assignment in turn.
            assert k==4
            def masks(v): return list(combinations((0,1),v))
            for bits in product(*(masks(v) for v in j+b)):
                sel,miss=bits[:k+1],bits[k+1:]
                eligible=[]
                for row in sel[2]:
                    # Read right: the outside endpoint is on the left.
                    if row in miss[2] and not miss[3] and sel[3]:
                        eligible.append((+1,row))
                    # Read left: the outside endpoint is on the right.
                    if 1-row in miss[2] and not miss[1] and sel[1]:
                        eligible.append((-1,row))
                assert eligible
                orientations+=1
    print("k",k,"budget/raw-net candidates",tested,"before LAST",sorted(survivors),"oriented LAST allocations",orientations)
for k in range(2,8):table(k)

# Last chart: rational signed-turn identities in a separate frame,
# only RW and WZ are needed. Given gamma below arccos(c/2), Y is
# drawn by the clockwise choice about W, not the other solution.
def J(u):return (-u[1],u[0])
def dot(u,v):return sum(a*b for a,b in zip(u,v))
def scale(v,a):return tuple(a*b for b in v)
def add(v,w):return tuple(a+b for a,b in zip(v,w))
def turn(v,t):
    return scale(add(scale(v,1-t*t),scale(J(v),2*t)),1/(1+t*t))
def norm(v):return dot(v,v)
D=F(51,50)
a=(F(0),D)
count=0
for j in range(1,16):
    y=turn((F(0),F(1)),-F(j,100))
    assert norm(y)==1 and dot(J(a),y)<0
    for k in range(1,11):
        z=turn(y,F(k+20,40))
        if dot(J(a),z)<=0:continue
        v=scale(z,2*dot(y,z))
        if norm(v)>=1 or norm(add(v,scale(a,-1)))>=1:continue
        assert norm(add(v,scale(y,-1)))==1
        # Projection in the Y basis is +c^2/2 on Y and +c L(c) on JY.
        sq=norm(v)
        assert 2*dot(v,y)==sq and dot(v,J(y))>0
        assert dot(v,J(y))**2==sq*(1-sq/4)
        count+=1
print("LAST control tests:",count)
assert count

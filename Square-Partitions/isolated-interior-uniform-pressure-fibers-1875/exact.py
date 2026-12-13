"""Fresh combinatorial and algebraic tests for the radial/angle fiber theorem.
No geometric realizability or infinite-family conclusion is inferred from this.
"""
from fractions import Fraction as Q
from itertools import combinations
def cycliccross(a,b,c,d):
    return a<c<b<d or c<a<d<b
def check(n):
    all_edges=list(combinations(range(n),2))
    total=passes=flex=0
    for mask in range(1,1<<len(all_edges)):
        if mask.bit_count()<n-1:continue
        ed=[e for i,e in enumerate(all_edges) if mask>>i&1]
        if any(cycliccross(*e,*f) for e,f in combinations(ed,2)):continue
        nbr=[[] for i in range(n)]
        for i,j in ed:
            nbr[i].append(j);nbr[j].append(i)
        S={0}
        for _ in range(n):
            S.update(v for u in tuple(S) for v in nbr[u])
        if len(S)<n:continue
        total+=1
        # Visit both sides of every edge in the convex embedding.
        # The clockwise next ray keeps the traversed face to the left.
        seen=set()
        faces=[]
        for e in ed:
            for start in (e,e[::-1]):
                if start in seen:continue
                walk=[];a,b=start
                while (a,b) not in seen:
                    seen.add((a,b))
                    walk.append(a)
                    a,b=b,nbr[b][nbr[b].index(a)-1]
                assert (a,b)==start
                faces.append(walk)
        # Vertices (i,i^2) are in direct cyclic order.
        def signed(w):return sum(a*b*b-b*a*a for a,b in zip(w,w[1:]+w[:1]))
        outer,=[w for w in faces if signed(w)<=0]
        assert len(set(outer))==n
        bounded=[w for w in faces if w is not outer]
        if any(len(w) not in (3,6) for w in bounded):continue
        passes+=1
        # Independently count cut multiplicity: after deleting one vertex,
        # each extra connected component contributes one free relative angle.
        angles=0
        for i in range(n):
            S=set(range(n))-{i}
            parts=0
            while S:
                reach={S.pop()}
                while True:
                    nx={b for a in reach for b in nbr[a] if b in S}
                    if not nx:break
                    S.difference_update(nx)
                    reach.update(nx)
                parts+=1
            angles+=parts-1
        assert angles==len(outer)-n
        flex+=bool(angles)
    return total,passes,flex
def derivative():
    # Simultaneous d_j=u: cos(alpha)=1-1/(2 t^2), t^2=1-Du(1-u).
    # The endpoint is (x,+- y/sqrt(3)), y=sqrt(3)x/sqrt(4t^2-1).
    # By cyclic symmetry the derivative of this one edge under u
    # equals the derivative of the total with respect to any one d_j.
    for i in range(1000):
        D=Q(3*i,999)
        tp=-D/2
        x=y=Q(1,2)
        xp=-Q(1,2)-tp*x-D*(x*x+y*y/3)/2
        yp=xp-4*tp*x/3
        perimeter=2*yp
        area=xp*y+x*yp+D/36
        assert perimeter==-1+5*D/6
        assert area==-Q(1,2)+5*D/18
if __name__=="__main__":
    derivative()
    print("uniform derivative checks",1000)
    for n in range(2,7):
        print("exposed",n,"connected outerplanar, 3/6-cells, angle freedom",*check(n))

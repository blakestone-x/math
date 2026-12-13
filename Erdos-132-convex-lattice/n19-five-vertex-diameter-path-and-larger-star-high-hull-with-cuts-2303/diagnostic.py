"""Independent diagnostic for the original P5+star two-rank ledger."""
from itertools import combinations,product
from fractions import Fraction as Q
from collections import Counter

# Insert a new leaf or path endpoint into each gap, requiring crossing
# with every disjoint diameter as we go.  Keep the original third star
# leaf for the check that both jumps survive pruning unaltered.
def crosses(order,x,y,u,v):
    n=len(order)
    pos={v:k for k,v in enumerate(order)}
    a,b=pos[x],pos[y]
    def inside(i):return 0<(pos[i]-a)%n<(b-a)%n
    return inside(u)!=inside(v)
dd=[(0,4),(4,1),(1,5),(5,2),(3,6),(3,7),(3,8)]
cycles={(0,)}
for k in (4,1,5,2,3,6,7,8):
    F=set()
    for c in cycles:
        for j in range(1,len(c)+1):
            o=c[:j]+(k,)+c[j:]
            if all(crosses(o,a,b,x,y) for (a,b),(x,y) in combinations(dd,2)
                   if len({a,b,x,y})==4 and {a,b,x,y}<=set(o)):F.add(o)
    cycles=F
assert len(cycles)==24
usable=[]
for o in cycles:
    # 8 is specifically the deleted leaf.
    j=o.index(8)
    if {o[j-1],o[(j+1)%len(o)]}!={6,7}:continue
    slots=[]
    for x,y in combinations(range(len(o)),2):
        p=o[:x+1]+('X',)+o[x+1:y+1]+('Y',)+o[y+1:]
        if all(crosses(p,'X','Y',a,b) for a,b in dd):
            assert 8 not in (o[x],o[y],o[(x+1)%len(o)],o[(y+1)%len(o)])
            slots.append((o[x],o[y]))
    assert len(slots)==2
    usable.append(o)
assert len(usable)==8
print("crossing embeddings with three leaves",len(cycles),"fixed interior leaf",len(usable))

# Independently recover all active unit candidates by strict diagonal sums.
D={tuple(sorted(e)) for e in dd}
O=(0,1,2,3,4,5,6,8,7)
assert O in usable
def possible(e):
    for f in D:
        if set(e)&set(f) or crosses(O,*e,*f):continue
        a,b,c,d=sorted(e+f,key=O.index)
        if not {tuple(sorted((a,c))),tuple(sorted((b,d)))}<=D:return False
    return True
marks={e for e in combinations(range(9),2) if e not in D and possible(e)}
assert all(8 not in e for e in marks)
assert len(marks)==6
jumps=[(2,5),(3,7)]
loss=[]
for x,y in jumps:
    j,k=O.index(x),O.index(y)
    P=O[:j+1]+('X',)+O[j+1:k+1]+('Y',)+O[k+1:]
    assert all(crosses(P,'X','Y',*e) for e in D)
    absent={e for e in marks if not crosses(P,'X','Y',*e)}
    assert len(absent)==2
    loss.append(absent)
assert not loss[0]&loss[1]
print("uncut candidate marks",sorted(marks),"lost at jumps",list(map(sorted,loss)))

# Use actual subsets of gap labels, both jump choices, and separate
# nonnegative unit- and minimum-edge deficits. No short-pair total assumed.
seams=((0,1),(1,2),(4,5),(6,7))
pivots={e:next(iter({v for v in O if all(tuple(sorted((x,v))) in D for x in e)}))
        for e in seams}
assert sorted(pivots.values())==[1,3,4,5]
ordinary=[((2,3),(5,6)),((3,4),(0,7))]
pre=Counter();post=Counter()
for jumps_used in [(0,),(1,),(0,1)]:
    r=len(jumps_used)
    gaps=seams+tuple(e for j in range(2) if j not in jumps_used for e in ordinary[j])
    for choose in product([0,1],repeat=len(gaps)):
        T={x for x,y in zip(gaps,choose) if y}
        s=len(T&set(seams));o=len(T)-s
        for u in range(1,10):
            for c in range(2*r,12-u):
                for singles in range(12-u-c-len(T)):
                    b=c+singles+len(T)
                    i=11-u-b
                    unit_extra=(6-2*r)+(c-r)+4*r+singles+2*len(T)-20
                    if unit_extra<0:continue
                    pre[u,i]+=1
                    assert i<=2 and s
                    # Minimum upper count: all consecutive sibling gaps,
                    # all singles and seam images, one B path, 3i incident I.
                    surplus=(u+1)+(s+singles)+(b-1)+3*i-20
                    if surplus<0:continue
                    assert surplus==unit_extra==0
                    assert u==r==1 and c==2 and s==4 and o==i-1
                    assert 9-2*i==s+singles and set(seams)<=T
                    post[u,i]+=1
print("labeled selected-gap rows before and after minimum test",
      sorted(pre.items()),sorted(post.items()))
assert post=={(1,1):2,(1,2):4}

# The hinge expansion as an identity of quadratic forms in one coordinate:
# check all diagonal and mixed coefficients on basis vectors and their sums.
def identity(z):
    a,b,c,d=z
    assert (a-c)**2+(b-d)**2-(b-c)**2-(a-d)**2==2*(a-b)*(d-c)
for v in product((0,1),repeat=4):identity(v)
assert Q(4,3)<Q(116,100)**2<Q(5,4)**2
# w/m < 2/sqrt(3) once m >= sigma; p/sqrt(3) <= 1/(3 sqrt(3)).
assert Q(1,27)<Q(3,64)
assert Q(4,3)<2<3
print("two-rank saturation, exact hinge coefficients and strict margins: pass")

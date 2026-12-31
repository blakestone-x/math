# Dependency-free exact arithmetic certificate for the finite representation calculations.
from itertools import product, combinations

H = [tuple((a*i+b)%5 for i in range(5)) for a in range(1,5) for b in range(5)]
assert len(set(H)) == 20
def act(h,v):
    w=[0]*5
    for i,j in enumerate(h): w[j]=v[i]
    return tuple(w)
V=[v for v in product(range(3),repeat=5) if sum(v)%3==0]
assert len(V)==81

def orbit_invariants(group,vectors,action):
    unseen=set(vectors); ans=1; data=[]
    while unseen:
        v=min(unseen)
        orbit={action(g,v) for g in group}
        stab=[g for g in group if action(g,v)==v]
        assert len(orbit)*len(stab)==len(group)
        fixed=sum(all(action(g,w)==w for g in stab) for w in vectors)
        n=fixed; d=0
        while n>1:
            assert n%3==0
            n//=3; d+=1
        ans+=d-1
        data.append((len(orbit),d))
        unseen-=orbit
    return ans,sorted(data)

dim4,o4=orbit_invariants(H,V,act)
assert dim4==9
signed=list(product(H,(1,2)))
def sact(g,v):
    h,s=g
    return tuple(s*x%3 for x in act(h,v))
dim4s,o4s=orbit_invariants(signed,V,sact)
assert dim4s==3 and o4s==[(1,0),(10,1),(10,1),(20,2),(20,2),(20,2)]
v=(1,2,0,0,0)
stab=[g for g in signed if sact(g,v)==v]
assert len(stab)==2 and sum(all(sact(g,w)==w for g in stab) for w in V)==9

C4=range(4)
P=list(product(range(3),repeat=2))
def rot(k,v):
    x,y=v
    for _ in range(k): x,y=(-y)%3,x
    return x,y
def det(x,y): return (x[0]*y[1]-x[1]*y[0])%3
dim2,o2=orbit_invariants(C4,P,rot)
assert dim2==2
assert all(det(rot(k,x),rot(k,y))==det(x,y) for k in C4 for x in P for y in P)

c5=tuple((i+1)%5 for i in range(5))
reflection=tuple((-i)%5 for i in range(5))
assert sum(act(c5,v)==v for v in V)==1
# Exterior-square action on the basis e_i-e_4, i=0,...,3.
basis=[tuple(int(j==i)-int(j==4) for j in range(5)) for i in range(4)]
wedges=list(combinations(range(4),2))
def wedge_action(h,w):
    cols=[act(h,b)[:4] for b in basis]
    return tuple(sum(w[k]*(cols[a][i]*cols[b][j]-cols[a][j]*cols[b][i])
                     for k,(a,b) in enumerate(wedges))%3
                 for i,j in wedges)
W=list(product(range(3),repeat=6))
fixed_c5=[w for w in W if wedge_action(c5,w)==w]
fixed_d5=[w for w in fixed_c5 if wedge_action(reflection,w)==w]
assert len(fixed_c5)==9 and len(fixed_d5)==1
# The same invariant counts hold for the dual because D5 and C5 orders are prime to 3.

def dot(x,y): return sum(a*b for a,b in zip(x,y))%3
zero=(0,)*5
for x in V:
    assert x==zero or any(dot(x,y) for y in V)
    for y in V:
        assert all(dot(act(h,x),act(h,y))==dot(x,y) for h in H)
        assert all(dot(sact(g,x),sact(g,y))==dot(x,y) for g in signed)
        # For opposite signs, cross pairing scales by the central sign.
        assert all(dot(act(h,x),sact((h,s),y))==s*dot(x,y)%3 for h,s in signed)
print('PASS F20 orbit data',o4,'W invariants',dim4)
print('PASS signed F20×C2 orbit data',o4s,'W invariants',dim4s)
print('PASS C4 plane orbit data',o2,'W invariants',dim2)
print('PASS exterior-square fixed vectors under C5 and D5:',len(fixed_c5),len(fixed_d5))
print('PASS determinant, nondegenerate dot form, invariant and twisted pairing checks')


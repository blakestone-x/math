#!/usr/bin/env python3
"""Exact verification of a 17-vertex mono-monostatic 0-skeleton.
Uses only Python's unbounded integer arithmetic and itertools.
"""
from itertools import combinations
def add(a,b):return tuple(x+y for x,y in zip(a,b))
def sub(a,b):return tuple(x-y for x,y in zip(a,b))
def mul(k,a):return tuple(k*x for x in a)
def dot(a,b):return sum(x*y for x,y in zip(a,b))
def cross(a,b):
    return (a[1]*b[2]-a[2]*b[1],
            a[2]*b[0]-a[0]*b[2],
            a[0]*b[1]-a[1]*b[0])
P=[(0,0,1000000)]
for x,y,z in [(348100,0,141592),(269356,-60605,-78130),
              (200905,-56006,-137719),(94813,-6966,-175743)]:
    P.extend([(x,y,z),(-y,x,z),(-x,-y,z),(y,-x,z)])
assert len(set(P)) == len(P) == 17
assert tuple(map(sum,zip(*P))) == (0,0,0)
# Full dimension from the noncollinear bottom square and top vertex.
assert dot(cross(sub(P[14],P[13]),sub(P[15],P[13])),
           sub(P[0],P[13])) != 0
F={}
for i,j,k in combinations(range(17),3):
    N=cross(sub(P[j],P[i]),sub(P[k],P[i]))
    if N==(0,0,0):continue
    h=dot(N,P[i])
    vals=[dot(N,p)-h for p in P]
    if min(vals)<0<max(vals):continue
    if max(vals)>0:
        N=mul(-1,N);h=-h;vals=[-v for v in vals]
    assert h>0 and max(vals)==0
    face=tuple(i for i,v in enumerate(vals) if v==0)
    F[face]=(N,h)
assert len(F)==29
assert sorted(map(len,F))==[3]*28+[4]
bottom=(13,14,15,16)
assert bottom in F
for i in range(17):
    incident=[set(f) for f in F if i in f]
    assert incident and set.intersection(*incident)=={i}
E=set()
for f,g in combinations(F,2):
    e=tuple(sorted(set(f)&set(g)))
    assert len(e)<=2
    if len(e)==2:E.add(e)
assert len(E)==44
assert all(sum(set(e)<=set(f) for f in F)==2 for e in E)
assert len(P)-len(E)+len(F)==2
# Vertices: positive violation excludes equilibrium; strict negative signs
# characterize a nondegenerate unstable vertex.
unstable=[]
for i,a in enumerate(P):
    d=[dot(a,sub(b,a)) for j,b in enumerate(P) if j!=i]
    if max(d)<0:unstable.append(i)
    else:assert max(d)>0
assert unstable==[0]
# Facets: triangle projection barycentric numerators.
# At bottom, the foot is the equal average of its 4 square vertices.
assert all(P[i][2]==-175743 for i in bottom)
assert tuple(map(sum,zip(*(P[i] for i in bottom))))==(0,0,-702972)
facetmin=[];stable=[bottom]
for f in F:
    if f==bottom:continue
    a,b,c=[P[i] for i in f]
    N=cross(sub(b,a),sub(c,a))
    w=[dot(cross(b,c),N),dot(cross(c,a),N),dot(cross(a,b),N)]
    assert sum(w)==dot(N,N)>0
    assert min(w)<0
    facetmin.append(min(w))
assert max(facetmin)==-8551805976307902500
# Edge: if the perpendicular foot is in the relative interior, at least
# one vertex must strictly violate its putative supporting plane.
edgeviol=[];endpoints=0
for i,j in sorted(E):
    a,b=P[i],P[j];v=sub(b,a)
    D=dot(v,v);T=-dot(a,v)
    if T==0 or T==D:endpoints+=1
    if not 0<T<D:continue
    Q=add(mul(D,a),mul(T,v))  # Q/D = foot
    viol=max(dot(Q,sub(mul(D,p),Q)) for p in P)
    assert viol>0
    edgeviol.append(viol)
assert endpoints==0
assert len(edgeviol)==28
assert min(edgeviol)==154582960074051718141125625000
print("PASS sum zero; V=17, E=44, F=29, all listed points extreme")
print("PASS S=1 bottom, U=1 root, no edge equilibria or degeneracy")
print("side facet largest minimum barycentric numerator",max(facetmin))
print("edge interior feet",len(edgeviol),"minimum strict support violation",min(edgeviol))
print("edge endpoint feet",endpoints)

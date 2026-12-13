"""Fresh finite geometry check using barycentric shifts (not a linear solve).
All multiply-scaled coordinates integer in the oblique triangular basis.
"""
from collections import defaultdict
from itertools import combinations
def add(a,b): return (a[0]+b[0],a[1]+b[1])
def sub(a,b): return (a[0]-b[0],a[1]-b[1])
def scale(k,a): return (k*a[0],k*a[1])
def q(z):
    x,y=z
    return max(abs(x),abs(y),abs(x+y))
def sq(z):
    x,y=z
    return x*x+x*y+y*y
def det(a,b,c):
    x,y=sub(b,a)
    X,Y=sub(c,a)
    return x*Y-y*X
def cross(A,B,C,D):
    if max(A[0],B[0])<min(C[0],D[0]) or max(C[0],D[0])<min(A[0],B[0]):return False
    if max(A[1],B[1])<min(C[1],D[1]) or max(C[1],D[1])<min(A[1],B[1]):return False
    return det(A,B,C)*det(A,B,D)<=0 and det(C,D,A)*det(C,D,B)<=0
V=[(1,0),(0,1),(-1,1),(-1,0),(0,-1),(1,-1)]
S=[(0,0),V[0],V[1]]
def run(m,peak):
    T=64*m*m
    v={(a,b) for a in range(-m,m+1) for b in range(-m,m+1) if abs(a+b)<=m}
    if peak:
        D={z:T+m*m*sum(max(m-1-q(sub(z,u)),0)**2 for u in S) for z in v}
    else:
        D={z:T-max(m*m-4*sq(z),0)**2 for z in v}
    triangles={tuple(sorted((a,add(a,e),add(a,V[i-1]))))
               for a in v for i,e in enumerate(V)
               if add(a,e) in v and add(a,V[i-1]) in v}
    contacts=defaultdict(list)
    points=set()
    for tri in triangles:
        a,b,c=tri
        H=add(add(a,b),c)
        X=scale(T,H)
        for z in tri:
            X=add(X,scale(D[z],sub(H,scale(3,z))))
        assert len({sq(sub(X,scale(3*T,z)))-9*T*D[z] for z in tri})==1
        assert X not in points
        points.add(X)
        for z,w in combinations(tri,2):
            contacts[z,w].append((X,next(p for p in tri if p not in (z,w))))
    faces=defaultdict(list)
    coseen=set()
    edges=[]
    nstrict=0
    for (a,b),data in contacts.items():
        if len(data)==1:
            X,c=data[0]
            d=sub(add(a,b),c)
            assert d not in v and q(d)==m+1
            Y=scale(3*T,d)
            assert Y not in points
            points.add(Y)
            data.append((Y,d))
            coseen.add(Y)
        (X,c),(Y,d)=sorted(data,key=lambda z:det(a,b,z[1]))
        assert det(a,b,c)<0<det(a,b,d)
        assert det((0,0),sub(b,a),sub(Y,X))>0
        if peak and a in S and b in S:
            # scaled squared length exceeds (m/(32 sqrt(3)))^2
            assert sq(sub(Y,X))*3*32**2>9*T*T*m*m
        edges.append((X,Y))
        faces[a].append((X,Y)); faces[b].append((Y,X))
    for a,rows in faces.items():
        firsts={p for p,r in rows}
        seconds={r for p,r in rows}
        if q(a)==m:
            p,=seconds-firsts
            r,=firsts-seconds
            assert p in coseen and r in coseen
            rows.append((p,r)); edges.append((p,r))
        assert {p for p,r in rows}=={r for p,r in rows}
        assert len(rows)==len({r for p,r in rows})
        for P,R in rows:
            for Z,_ in rows:
                if Z not in (P,R):
                    assert det(P,R,Z)>0
                    nstrict+=1
    pairs=0
    for (A,B),(C,E) in combinations(edges,2):
        if A!=C and A!=E and B!=C and B!=E:
            assert not cross(A,B,C,E)
            pairs+=1
    return len(triangles),nstrict,pairs
if __name__=="__main__":
    print("patches, junctions, convex side tests, nonincident segment pairs")
    trials=[run(m,p) for m in (4,5,6,9,12) for p in [True,False]]
    print(len(trials),*(sum(q) for q in zip(*trials)))

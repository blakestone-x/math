"""Integer geometric diagnostics for the weighted patch examples.

Coordinates are in the oblique unit lattice basis and scaled by 3*T.
Each junction is solved from its potential equalities. We check all
oriented interface lengths, polygonal areas and the dual distances in
both patches. No floating point or external package is used.
"""
from collections import deque

V=((1,0),(0,1),(-1,1),(-1,0),(0,-1),(1,-1))
S=((0,0),V[0],V[1])

def add(a,b): return a[0]+b[0],a[1]+b[1]
def sub(a,b): return a[0]-b[0],a[1]-b[1]
def mul(n,a): return n*a[0],n*a[1]
def dot2(a,b):
    x,y=a
    return (2*x+y)*b[0]+(x+2*y)*b[1]
def norm(a): return dot2(a,a)//2
def det(a,b): return a[0]*b[1]-a[1]*b[0]
def q(a):
    x,y=a
    return max(abs(x),abs(y),abs(x+y))

def run(m,peak):
    T=64*m*m
    p=3*T
    sites={(i,j) for i in range(-m,m+1) for j in range(-m,m+1)
           if abs(i+j)<=m}
    assert len(sites)==3*m*(m+1)+1
    if peak:
        D={a:T+m*m*sum(max(m-1-q(sub(a,s)),0)**2 for s in S)
           for a in sites}
    else:
        D={a:T-max(m*m-4*norm(a),0)**2 for a in sites}
    assert all(D[a]==T for a in sites if q(a)==m)
    adj={a:set() for a in sites}
    area={a:0 for a in sites}
    junction={}
    def row(a,b):
        d=sub(b,a)
        return (dot2(d,V[0]),dot2(d,V[1])),(norm(b)-norm(a))*T+D[a]-D[b]
    def point(a,b,c):
        key=tuple(sorted((a,b,c)))
        if key in junction: return junction[key]
        u,A=row(a,b)
        v,B=row(a,c)
        s=det(u,v)
        assert abs(s)==3
        x=3*(A*v[1]-B*u[1])//s
        y=3*(B*u[0]-A*v[0])//s
        X=(x,y)
        assert x*u[0]+y*u[1]==3*A and x*v[0]+y*v[1]==3*B
        junction[key]=X
        return X
    total=0
    count=0
    shortest=None
    for a in sorted(sites):
        for i,u in enumerate(V):
            b=add(a,u)
            if b not in sites or b<a: continue
            adj[a].add(b)
            adj[b].add(a)
            c,d=add(a,V[i-1]),add(a,V[(i+1)%6])
            assert det(u,sub(c,a))<0<det(u,sub(d,a))
            if c not in sites or d not in sites:
                assert q(a)==q(b)==m
                count+=1
                inside=c if c in sites else d
                X=mul(p,sub(add(a,b),inside))
                assert norm(sub(X,mul(p,a)))==p*p
                assert norm(sub(X,mul(p,b)))==p*p
                Y=point(a,b,inside)
                lo,hi=(Y,X) if c in sites else (X,Y)
                expected=3*T-D[inside]
            else:
                lo,hi=point(a,b,c),point(a,b,d)
                expected=T+D[a]+D[b]-D[c]-D[d]
            diff=sub(hi,lo)
            assert dot2(diff,u)==0
            z=det(u,diff)
            assert z>0 and z==2*expected
            if shortest is None or z<shortest: shortest=z
            area[a]+=det(lo,hi)
            area[b]+=det(hi,lo)
            total+=expected
            if peak and a in S and b in S:
                # True length >= m/(32 sqrt(3)); d=R/sqrt(3)
                # for R=m/256 is strictly below half that length.
                assert expected*32>=m*T
                assert 2*m*T<256*expected
            if not peak and ((0,0) in (a,b)):
                other=b if a==(0,0) else a
                assert 0<=8*(D[other]-D[0,0])<T
    assert count==6*m and len(junction)==6*m*m
    assert total==9*m*(m+1)*T
    # Add the six m exterior chords, oriented round the patch.
    ext=[]
    for i,u in enumerate(V):
        start=mul(m,u)
        side=V[(i+2)%6]
        for j in range(m):
            a=add(start,mul(j,side))
            b=add(a,side)
            c=add(a,V[(i+3)%6])
            assert c in sites and norm(sub(b,c))==1
            ext.append((a,b,mul(p,sub(add(a,b),c))))
    for i,(a,b,X) in enumerate(ext):
        j,k,Y=ext[i-1]
        assert k==a
        x=sub(Y,mul(p,a))
        y=sub(X,mul(p,a))
        assert det(x,y)==p*p
        assert dot2(x,y)==(p*p if len(adj[a])==4 else -p*p)
        area[a]+=det(Y,X)
    assert min(area.values())>0 and sum(area.values())==6*m*(m+2)*p*p
    exposed=[a for a in sites if q(a)==m]
    def depths():
        q0=deque(exposed)
        levels={a:0 for a in exposed}
        while q0:
            a=q0.popleft()
            for b in adj[a]:
                if b not in levels:
                    levels[b]=levels[a]+1
                    q0.append(b)
        return levels
    base=depths()
    assert all(base[a]==m-q(a) for a in sites)
    if peak:
        assert len({D[a] for a in S})==1
        adj["inserted"]=set(S)
        for a in S:
            adj[a].add("inserted")
            assert len(adj[a])==7
        assert depths()==dict(base,inserted=m)
    print("peak" if peak else "bump","depth",m,"sites",len(sites),
          "inner triples",len(junction),"outer chords",count,
          "min sqrt(3)*straight length times",2*T,"=",shortest)

for m in (4,7,11,24,42,80):
    run(m,True)
    run(m,False)

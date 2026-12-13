"""Independent exact tests: homogeneous conic elimination and cyclic cuts."""
from itertools import combinations,permutations
from math import isqrt

def sub(p,q): return p[0]-q[0],p[1]-q[1]
def det(p,q): return p[0]*q[1]-q[0]*p[1]
def norm(p): return p[0]**2+p[1]**2
def distance(p,q): return norm(sub(p,q))
def square(a,b,c):
    return a*a,2*a*b,b*b+2*a*c,2*b*c,c*c

def thin(R,C):
    # Points on the upper semicircle, all integral.
    out=[]
    for x in range(-R,R+1):
        y=isqrt(R*R-x*x)
        if x*x+y*y!=R*R or (x,y)==(C,0): continue
        z=x-C,y
        if all(det(z,sub(p,(C,0))) for p in out): out.append((x,y))
    assert len({distance(p,(C,0)) for p in out})==len(out)
    return out

def quartics(A,r):
    n=rank1=0
    for (i,j),(k,l) in combinations(permutations(A,2),2):
        # Solve in v unless its two rows coincide, then exchange u,v.
        if j==l: i,j,k,l=j,i,l,k
        delta=det(j,l)
        assert delta
        b=norm(i)-norm(j)
        B=norm(k)-norm(l)
        assert b and B
        w=2*r*i[0]-b,4*r*i[1],-2*r*i[0]-b
        W=2*r*k[0]-B,4*r*k[1],-2*r*k[0]-B
        X=square(*(l[1]*x-j[1]*y for x,y in zip(w,W)))
        Y=square(*(j[0]*y-l[0]*x for x,y in zip(w,W)))
        # Must be a nonzero binary quartic, even if rank(M)=1.
        d2=(2*r*delta)**2
        Q=tuple(x+y-z for x,y,z in zip(X,Y,(d2,0,2*d2,0,d2)))
        assert any(Q)
        rank1+=det(i,k)==0
        n+=1
    return n,rank1

n=rank1=inc=pairs=0
for R,r,C in [(65,65,17),(65,65,65),(85,85,39),(65,85,103),(25,17,25)]:
    X,Y=thin(R,C),[(C-x,y) for x,y in thin(r,C)]
    assert not set(X)&set(Y)
    # Distinct curve pairs in both the original and dual systems.
    for A,s in (([sub(p,(C,0)) for p in X],r),(Y,R)):
        a,b=quartics(A,s); n+=a; rank1+=b
    # Literal equal-distance incidence codegrees.
    lhs={p:set() for p in permutations(X,2)}
    rhs={q:set() for q in permutations(Y,2)}
    for (a,b),L in lhs.items():
        for (u,v),T in rhs.items():
            if distance(a,u)==distance(b,v):
                L.add((u,v)); T.add((a,b)); inc+=1
    for G in lhs,rhs:
        for U,V in combinations(G.values(),2):
            assert len(U&V)<=4
            pairs+=1
assert n==pairs
print("nonzero projective quartics / rank-one maps / literal off-diagonal incidences:",n,rank1,inc)

def chains(s,t,path):
    x,y=path[-1]
    if (x,y)==(s,t):
        yield path; return
    for a,b in [(x+1,y),(x,y+1),(x+1,y+1)]:
        if a<=s and b<=t:
            yield from chains(s,t,path+[(a,b)])

n=0
for s in range(1,8):
    for t in range(1,8):
        # Cyclic order P=0, U, Q=s+1, V.
        for path in chains(s,t,[(1,1)]):
            edges=[(a,s+1+b) for a,b in path]
            assert len(edges)<=s+t-1
            sizes=[]
            for j in (0,-1):
                x,y=edges[j]
                C={v for e in edges for v in e if x<v<y}
                assert s+1 not in C
                for a,b in edges: assert not(a in C and b in C)
                sizes.append(len(C))
            assert sizes==[s-1,t-1] and 2*max(sizes)>=s+t-2
            n+=1
print("two-sided extremal cut selections:",n)
# Exact power and linear margins without floating arithmetic.
assert 32**4*256**3>3**4*(45*129)**3
assert 6**3>2*8**2
a=57*(32768-278)*256-2*32768*56*129
b=2*32768*256
assert a*32768**4>207*b
print("linear denominator-cleared excess:",a,"/",b)

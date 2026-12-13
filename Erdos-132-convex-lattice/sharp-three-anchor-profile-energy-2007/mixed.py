"""Exact non-author test of per-profile alternatives on a mixed pin set.
The component predicate uses anchor projections, not the author's conic code.
"""
from collections import Counter, defaultdict
from itertools import combinations, product
from math import isqrt

def dot(x,y):
    return x[0]*y[0]+x[1]*y[1]
def sub(a,b):
    return a[0]-b[0],a[1]-b[1]
def n(x):
    return dot(x,x)
def det(x,y):
    return x[0]*y[1]-y[0]*x[1]
def profile(A,x):
    return tuple(n(sub(a,x)) for a in A)
def sig(A):
    return tuple(n(sub(a,b)) for a,b in combinations(A,2))
def similar(I,J):
    return all(i*J[0]==j*I[0] for i,j in zip(I,J))

def along(A,B,x,y,d):
    # At matched pins x,y the entire line x+rd is matched to
    # a parametrized line y+rv iff d.(a_i-x)=v.(b_i-y) and
    # |v|^2=|d|^2. Solve for v with denominator D.
    b,c=sub(B[1],B[0]),sub(B[2],B[0])
    D=det(b,c)
    s,t=dot(sub(A[1],A[0]),d),dot(sub(A[2],A[0]),d)
    w=(s*c[1]-t*b[1],t*b[0]-s*c[0])
    return n(w)==D*D*n(d) and all(D*dot(sub(a,x),d)==dot(sub(b,y),w)
                                for a,b in zip(A,B))

def main():
    line=[((0,0),(1,0)),((0,0),(0,1)),((0,0),(1,1)),((0,1),(1,0))]
    X={(a+i*c,b+i*d) for (a,b),(c,d) in line for i in range(-40,41)}
    T=set()
    for k,b,c in product(range(-3,4),(-2,2),(-7,7)):
        p=((k,1),(k+1,b),(k+3,c))
        for U in (p,tuple((v,u) for u,v in p),tuple(reversed(p)),
                  tuple((u,1+v) for u,v in p)):
            T.add(U)
    for r in (2,3,5,7):
        sq=[(10+r,5),(10,5+r),(10-r,5),(10,5-r)]
        X.update(sq)
        for i in range(4):
            tri=tuple((sq*2)[i:i+3])
            T.add(tri)
            T.add(tuple(reversed(tri)))
    v=len(X);u=len(T)
    # Any other line can meet axes in at most four and circles in
    # at most eight pins. Thus the listed heavy arrangement is complete.
    assert 81**2>=4*v>12**2
    for A in T:
        assert det(sub(A[1],A[0]),sub(A[2],A[0]))
    heavy={x:[d for p,d in line if det(sub(x,p),d)==0] for x in X}
    hits=defaultdict(list)
    for A,x in product(T,X):
        hits[profile(A,x)].append((A,x,sig(A)))
    kinds=Counter();maximum=Counter();Ec=0
    for g in hits.values():
        labels=Counter(item[2] for item in g)
        Ec+=sum(r*r for r in labels.values())
        for A,x,I in g:
            seen=set()
            for B,y,J in g:
                if I==J:
                    continue
                if similar(I,J):
                    if not heavy[x] and not heavy[y]:
                        seen.add(J)
                        kinds['circle']+=1
                    else:kinds['rejected circle']+=1
                elif len(heavy[x])==len(heavy[y])==1 and along(A,B,x,y,heavy[x][0]) and along(B,A,y,x,heavy[y][0]):
                    seen.add(J)
                    kinds['line']+=1
                    if heavy[x][0]!=heavy[y][0]:kinds['different line directions']+=1
                else:
                    kinds['other']+=1
            allowed=1 if not heavy[x] else 3 if len(heavy[x])==1 else 0
            maximum[allowed]=max(maximum[allowed],len(seen))
            assert len(seen)<=allowed
    assert maximum=={0:0,1:1,3:3}
    assert kinds['circle'] and kinds['line'] and kinds['different line directions'] and kinds['rejected circle']
    assert kinds['circle']+kinds['line']<=3*Ec
    print('u v profile buckets Ec:',u,v,len(hits),Ec)
    print('neighbor maxima:',sorted(maximum.items()))
    print('alternative counts:',sorted(kinds.items()))
if __name__=='__main__':
    main()

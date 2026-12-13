"""Finite exact diagnostics for the two-pass cap argument (standard library).

No finite check proves the existence or optimal size of the asymptotic
constants. This is not a test of the cited asymptotic incidence theorems.
"""
from collections import Counter, defaultdict
from fractions import Fraction as F
from itertools import combinations, product
from math import comb

def sub(a, b): return (a[0]-b[0], a[1]-b[1])
def dot(a, b): return a[0]*b[0]+a[1]*b[1]
def norm(a): return dot(a, a)
def dist(a, b): return norm(sub(a, b))
def cross(a, b): return a[0]*b[1]-a[1]*b[0]

def grid_tests():
    # All strict 3-by-3 rank patterns using contiguous positive labels.
    # In each step an arbitrary nonempty subset of the current minima
    # receives the next rank. Earlier rows here are distance-larger.
    G = [[0]*3 for _ in range(3)]
    grids = block_tests = 0
    all_indices = tuple(range(3))
    def blocks(count):
        nonempty = [s for k in range(1, 4) for s in combinations(all_indices, k)]
        return [seq for seq in product(nonempty, repeat=count)
                if all(a[-1]<b[0] for a, b in zip(seq, seq[1:]))]
    choices = [(a,b) for k in (1,2,3) for a in blocks(k) for b in blocks(k)]
    def step(label, remaining):
        nonlocal grids, block_tests
        if remaining:
            ready = [(i,j) for i,j in product(all_indices, repeat=2)
                     if not G[i][j] and (not j or G[i][j-1]) and (i==2 or G[i+1][j])]
            assert ready
            for s in range(1, len(ready)+1):
                for take in combinations(ready, s):
                    for i,j in take: G[i][j]=label
                    step(label+1, remaining-s)
                    for i,j in take: G[i][j]=0
            return
        grids += 1
        for a,b in choices:
            block_tests += 1
            span = 0
            for I,J in product(a,b):
                values = [G[i][j] for i,j in product(I,J)]
                r=max(values)-min(values)+1
                assert r==1+G[I[0]][J[-1]]-G[I[-1]][J[0]]
                span += r
                eq = sum(comb(k,2) for k in Counter(values).values())
                assert eq == sum(G[i][j]==G[l][h] for i,l in combinations(I,2)
                                  for j,h in combinations(J,2))
                assert (2*eq+len(values))*r >= len(values)**2
            B=len(a)
            assert span <= B*B+2*B*(label-1)
    step(1, 9)
    print('strict grids, ordered block decompositions:', grids, block_tests)

def circ(n):
    # Gaussian powers of (u+i)/(u-i), scaled to integer coordinates.
    u=4096
    a,b,D=u*u-1,2*u,u*u+1
    x,y=1,0
    for i in range(n):
        scale = D**(n-1-i)
        yield (y*scale,x*scale)
        x,y = a*x-b*y,b*x+a*y

def cap_tests(n, d, h, offset):
    # One circle, interleaved radii, or two circles with different centers.
    # All comparisons, including strict orientations and exact ties, integral.
    B=10**12
    shift=4096
    S=[]
    for i,(x,y) in enumerate(circ(n)):
        r=B+(i%h)
        S.append((r*x+offset*(i>=n//2)*shift,r*y))
    assert len(set(S))==n
    vectors=[sub(b,a) for a,b in zip(S,S[1:])]
    assert all(x>10*abs(y) for x,y in vectors)
    assert all(cross(v,w)<0 for v,w in zip(vectors,vectors[1:]))
    D=[[dist(x,y) for y in S] for x in S]
    lengths=sorted({v for row in D for v in row if v})
    rank={v:i for i,v in enumerate(lengths,1)}
    def passes(pairs, split):
        # Compute ranks from actual distances, not from expected powers.
        rows,cols=pairs[:split],pairs[split:]
        assert len(rows)==len(cols)
        spans=[]
        buckets=defaultdict(list)
        for I,J in product(rows,cols):
            levels={rank[D[i][j]] for i,j in product(I,J)}
            assert min(levels)==rank[D[I[-1]][J[0]]]
            assert max(levels)==rank[D[I[0]][J[-1]]]
            spans.append(max(levels)-min(levels)+1)
            buckets[min(levels)//d].append((I,J,levels))
        assert sum(spans)<=split**2+2*split*len(lengths)
        for bucket,items in buckets.items():
            width=max(max(z)-min(z)+1 for _,_,z in items)
            assert len(set.union(*(z for _,_,z in items))) <= width+d
            for I in rows:
                js=[j for i0,J,_ in items if i0==I for j in J]
                seen={rank[D[I[0]][j]] for j in js}
                assert len(js)==len(seen)<=width+d
        return len(buckets)
    blocks=[tuple(range(i,i+d)) for i in range(0,n,d)]
    assert n%d==0 and len(blocks)%2==0
    first=passes(blocks,len(blocks)//2)
    # Full induced (not merely same-block) rank coincidences.
    p=n//2
    def pairs(lo,hi):
        return [(i,j) for i in range(lo,hi) for j in range(i+1,min(hi,i+d+1))]
    rows,cols=pairs(0,p),pairs(p,n)
    def lift_row(v):
        a,b=map(S.__getitem__,v)
        return norm(a)-norm(b),1,-2*a[0],-2*a[1],2*b[0],2*b[1]
    def lift_col(v):
        a,b=map(S.__getitem__,v)
        return 1,norm(a)-norm(b),a[0],a[1],b[0],b[1]
    A={x:lift_row(x) for x in rows}
    C={y:lift_col(y) for y in cols}
    edges=set()
    for x,y in product(rows,cols):
        val=D[x[0]][y[0]]-D[x[1]][y[1]]
        assert val==sum(a*b for a,b in zip(A[x],C[y]))
        if not val: edges.add((x,y))
    old=len(edges)
    # Peel only known direct rotations and test each discarded cross degree.
    if not offset:
        for t in range(h,d+1,h):
            X={x for x in rows if x[1]-x[0]==t}
            Y={y for y in cols if y[1]-y[0]==t}
            assert all((x,y) in edges for x,y in product(X,Y))
            for y in set(cols)-Y: assert sum((x,y) in edges for x in X)<=2
            for x in set(rows)-X: assert sum((x,y) in edges for y in Y)<=2
            rows=[x for x in rows if x not in X]
            cols=[y for y in cols if y not in Y]
            edges={(x,y) for x,y in edges if x not in X and y not in Y}
    # Quotient witnesses and fragment angle compression; in offset case
    # motions may use different input and output centers.
    E=tuple(range(h,d+1,h))
    E3={a-b-c for a,b,c in product(E,repeat=3)}
    assert len(E3)==3*len(E)-2
    origins=range(p) if offset else range(n-d)
    # Offset targets live in a later clump; this is a quotient test only,
    # not a local-shift example. The other cases use local shifts.
    skip=p if offset else 0
    matches={t:[(i,i+skip+t) for i in origins if i+skip+t<n] for t in E}
    quotient=set()
    for t,u in product(E,repeat=2):
        a,b=map(dict,(matches[t],matches[u]))
        W=[(b[i],a[i]) for i in sorted(set(a)&set(b))]
        assert all(abs(j-i)<=2*d for i,j in W)
        assert all(D[i][k]==D[j][l] for (i,j),(k,l) in zip(W,W[1:]))
        quotient.add(t-u)
    assert len(quotient)==2*len(E)-1
    kt=(p if offset else n)//d-1
    kt-=kt%2
    anchors=[skip+i*d+(i%h) for i in range(kt)]
    frags=[tuple(i+t for t in E) for i in anchors]
    assert all(I[-1]<J[0] for I,J in zip(frags,frags[1:]))
    second=passes(frags,len(frags)//2)
    for I,J in combinations(frags,2):
        assert len({norm((S[i][0]-offset*shift,S[i][1])) for i in I})==1
        assert len({D[I[0]][j] for j in J})==len(J)
        anchor=(I[0]-J[0])
        for i,j,t in product(I,J,E): assert i-j-t-anchor in E3
    print('cap n,d,radii,offset; L, edges, unpeeled, bucket counts:',
          n,d,h,offset,';',len(lengths),old,len(edges),first,second)

def conic_tests():
    # A genuine complete non-isometric rectangle on two ellipses.
    # This tests the quadratic branch only, not the cap hypotheses.
    def v(t): return (F(3-8*t*t,3+8*t*t), F(6*t,3+8*t*t))
    def K(x): return (2*x[0],3*x[1])
    X=[v(t) for t in range(1,18)]
    Z=[v(t) for t in range(-19,0)]
    for x,z in product(X,Z):
        assert 3*x[0]**2+8*x[1]**2==3
        assert dist(x,K(z))==dist(K(x),z)
    assert dist(X[0],X[1])!=dist(K(X[0]),K(X[1]))
    print('non-isometric complete-rectangle entries:',len(X)*len(Z))

def group_tests():
    # Independent exact semidirect-product test of the commutator witness.
    # Rotation labels are powers of 3/5+4i/5; compute vectors rationally.
    def rot(i,z):
        x,y=z
        for _ in range(abs(i)):
            a,b=F(3,5),F(4 if i>=0 else -4,5)
            x,y=a*x-b*y,b*x+a*y
        return x,y
    def mul(g,h):
        j,z=h
        i,w=g
        return i+j,sub(w,rot(i,(-z[0],-z[1])))
    def inv(g):
        i,z=g
        return -i,rot(-i,(-z[0],-z[1]))
    H=[(i,(i,i*i)) for i in range(-4,5)]
    H=list(set(H+[inv(g) for g in H]))
    reps={g[0]:g for g in H}
    checks=0
    for g,h in product(H,repeat=2):
        if mul(g,h)==mul(h,g): continue
        T=mul(mul(g,h),inv(mul(h,g)))
        assert T[0]==0 and T[1]!=(0,0)
        U={mul(mul(w,T),inv(w)) for w in H}
        assert len({mul(u,r) for u,r in product(U,reps.values())})==len(reps)**2
        checks+=1
    print('noncommuting ordered witness pairs:',checks)

if __name__=='__main__':
    grid_tests()
    for h,offset in ((1,0),(2,0),(3,0),(1,1)):
        cap_tests(72,6,h,offset)
    conic_tests()
    group_tests()


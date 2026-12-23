#!/usr/bin/env python3
"""Small exact sanity check for the height-layer formula; not a proof census.

BFS enumerates each signed-generator gauge ball. Independently enumerate
integer dual potentials in a unimodular basis to compute slopes and verify
the BFS gauges. No floating-point computations or external dependencies.
"""
from fractions import Fraction as F
from itertools import combinations, product
from math import comb

def dot(a,b):
    return sum(x*y for x,y in zip(a,b))

def inverse(cols):
    d=len(cols)
    a=[[F(cols[j][i]) for j in range(d)]+[F(i==j) for j in range(d)] for i in range(d)]
    for j in range(d):
        k=next((k for k in range(j,d) if a[k][j]),None)
        if k is None:return None
        a[j],a[k]=a[k],a[j]
        z=a[j][j]; a[j]=[i/z for i in a[j]]
        for k in range(d):
            if k!=j:
                z=a[k][j]; a[k]=[x-z*y for x,y in zip(a[k],a[j])]
    inv=[row[d:] for row in a]
    assert all(x.denominator==1 for row in inv for x in row)
    return [tuple(int(x) for x in row) for row in inv]

def gauge_ball(cols,K):
    d=len(cols[0]);zero=(0,)*d
    gens=set(cols)|{tuple(-v for v in c) for c in cols}
    dist={zero:0};front={zero}
    for k in range(1,K+1):
        nxt={tuple(a+b for a,b in zip(x,c)) for x in front for c in gens}-dist.keys()
        dist.update((x,k) for x in nxt);front=nxt
    return dist

def numerator(seq,d):
    return [sum((-1)**j*comb(d,j)*seq[k-j] for j in range(min(d,k)+1))
            for k in range(len(seq))]

def check(cols,e):
    d=len(e);K=d+1
    B=next(inv for bs in combinations(cols,d) if (inv:=inverse(bs)) is not None)
    transform=lambda x:tuple(dot(row,x) for row in B)
    cols=[transform(c) for c in cols];e=transform(e)
    assert all(len(c)==d for c in cols)
    # Old columns include every standard coordinate vector, so every
    # integral feasible dual potential has all coordinates in {-1,0,1}.
    # TU gives integral vertices; maximization over this finite set is exact.
    dual=[p for p in product((-1,0,1),repeat=d)
          if all(abs(dot(p,c))<=1 for c in cols)]
    old=gauge_ball(cols,K);new=gauge_ball(cols+[e],K)
    A={};a=[0]*(K+1);b=[0]*(K+1)
    ds=[dot(p,e) for p in dual]
    for x,k in old.items():
        vals=[dot(p,x) for p in dual]
        assert max(vals)==k
        q=max(s for v,s in zip(vals,ds) if v==k)
        assert max(v+s for v,s in zip(vals,ds))==k+q
        a[k]+=1
        if q>=2:A.setdefault(q,[0]*(K+1))[k]+=1
    for k in new.values():b[k]+=1
    h0=numerator(a,d);h1=numerator(b,d)
    rhs=[0]*(K+1);layers={}
    for q,a_q in sorted(A.items(),reverse=True):
        H=numerator(a_q,d)
        assert all(v>=0 for v in H)
        assert all(v==0 for v in H[d-q+1:])
        assert H[:d-q+1]==H[:d-q+1][::-1]
        layers[q]=H[:d-q+1]
        for i,v in enumerate(H):
            for r in range(1,q):
                if i+r<=K:rhs[i+r]+=2*v
    assert [v-u for u,v in zip(h0,h1)]==rhs
    assert h0[-1]==h1[-1]==0
    return len(old),len(new),layers,h0[:-1],h1[:-1]

def graph_cols(n,edges):
    return [tuple((k==i)-(k==j) for k in range(1,n)) for i,j in edges]

def connected(n,edges):
    seen={0}
    while True:
        extra={v for i,j in edges for v,u in ((i,j),(j,i)) if u in seen}
        if extra<=seen:return len(seen)==n
        seen|=extra

def graph(n,edges,e):
    assert connected(n,edges) and e not in edges
    return check(graph_cols(n,edges),graph_cols(n,[e])[0])

def main():
    tests=pts=0
    for n in (3,4):
        edges=list(combinations(range(n),2))
        for mask in range(1<<len(edges)):
            old=[z for i,z in enumerate(edges) if mask>>i&1]
            if not connected(n,old):continue
            for e in edges:
                if e in old:continue
                a,b,*_=graph(n,old,e);tests+=1;pts+=a+b
    print('all connected old graphs and missing edges on n=3,4:',tests,'checks;',pts,'gauge ball points')
    examples=[(5,[(0,1),(1,2),(2,3),(3,4)],(0,4),'C5'),
              (6,[(i,i+1) for i in range(5)],(0,5),'C6'),
              (5,[(0,1),(1,2),(3,4),(0,4),(0,2)],(2,3),'source Example 6.2, edge 34')]
    for n,old,e,name in examples:
        a,b,L,h0,h1=graph(n,old,e)
        print(name,': old/new gauge points',a,b,'q -> layer',L,'h*_old',h0,'h*_new',h1)
        tests+=1;pts+=a+b
    # Rank-three signed-column configuration; ordinary graphic case in a
    # different coordinate presentation, and rank-preserving loop/parallel.
    old=[(1,0,0),(0,1,0),(0,0,1),(1,-1,0)]
    for name,e in [('TU new column',(0,1,-1)),('TU parallel',(1,0,0)),('TU loop',(0,0,0))]:
        a,b,L,h0,h1=check(old,e)
        print(name,': old/new gauge points',a,b,'q -> layer',L,'h*_old',h0,'h*_new',h1)
        tests+=1;pts+=a+b
    # Cographic K_{3,3} representation: rows are oriented fundamental
    # cycles of the spanning tree 03,04,05,13,23, with chords 14,15,24,25.
    # Add the column of tree edge 03; deletion leaves the four chord basis.
    cographic=[tuple(int(i==j) for i in range(4)) for j in range(4)]
    cographic += [(-1,0,-1,0),(0,-1,0,-1),(-1,-1,0,0),(0,0,-1,-1)]
    a,b,L,h0,h1=check(cographic,(1,1,1,1))
    print('cographic K3,3 rank-preserving deletion',': old/new gauge points',a,b,'q -> layer',L,'h*_old',h0,'h*_new',h1)
    tests+=1;pts+=a+b
    print('PASS',tests,'cases;',pts,'gauge ball points')
if __name__=='__main__':main()

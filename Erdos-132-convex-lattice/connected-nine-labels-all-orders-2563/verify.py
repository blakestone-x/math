"""Exact half-period and slot diagnostics for one nontrivial component."""
from itertools import product

def edge(u,v):
    assert u!=v
    return frozenset((u,v))

for a in range(7,19):
    # Read through the path in block order ending at W=v1, R=v2.
    cells=[(j,j+1) if j%2 else (j+1,j) for j in range(a-1,0,-1)]
    # Start the lifted block at x0=0; y0 is one larger than the number
    # of first-coordinate advances in this block, so closure is a jump.
    dx=sum(u!=u2 for (u,v),(u2,v2) in zip(cells,cells[1:]))
    dy=sum(v!=v2 for (u,v),(u2,v2) in zip(cells,cells[1:]))
    assert min(dx,dy)>=2 and dx+dy==a-2
    x0,y0=0,dx+1
    idx={cells[0][0]:x0,cells[0][1]:y0}
    x,y=x0,y0
    S=set()
    for i,((u,v),(u2,v2)) in enumerate(zip(cells,cells[1:])):
        assert (u!=u2)+(v!=v2)==1
        x+=int(u!=u2)
        y+=int(v!=v2)
        for p,q in ((u2,x),(v2,y)):
            assert idx.setdefault(p,q)==q
        if i+2<len(cells):
            u3,v3=cells[i+2]
            assert u!=u3 and v!=v3
            fourth=(u,v3) if u2==u3 else (u3,v)
            S.add(edge(*fourth))
    assert set(S)=={edge(j,j+3) for j in range(1,a-2)}
    W,R,Z=1,2,3
    assert (x,y)==(y0-1,x0+a-1)==(idx[W],idx[R])
    N,Q=cells[0][::-1]
    np,sp=y0,x0+a
    assert (idx[N],idx[Q]+a)==(np,sp)
    assert idx[W]<np<idx[R]<sp<idx[Z]+a
    assert a==len(set(idx.values()))
    diameter={edge(j,j+1) for j in range(1,a)}
    marks=S|{edge(W,Q),edge(N,R)}
    assert len(marks)==a-1
    assert {edge(W,R),edge(N,Q),edge(R,Z)}=={
        e for e in diameter if e<={W,N,R,Q,Z}}
    assert all(edge(u,v) not in diameter|marks for u,v in [(W,N),(R,Q),(W,Z)])
    assert all(edge(Z,v) not in diameter for v in [N,Q])
    print(a,N,Q,*[abs(u-v) for u,v in [(W,N),(R,Q),(W,Z),(Z,N),(Z,Q)]])
assert [(j,i,u,k) for j,i,u,k in product(range(3),range(3),range(3),range(3))
        if j-1-i-u-k>=1]==[(2,0,0,0)]
print("No-cut unit excess: unique saturation j=2 and i=u=k=0")

from math import comb
assert 19//2==9 and (19+1)//2==10 and 19%6!=0
assert (20-1)//2==9 and 21-19==2 and 190==comb(20,2)==9*21+1
assert 11==comb(19,2)-8*20
print("Hull and pair-budget endpoints verified")

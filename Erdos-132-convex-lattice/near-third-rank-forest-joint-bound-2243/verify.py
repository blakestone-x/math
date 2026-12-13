"""Supplementary exact tests for the near-third-rank forest bound.
Run python3 -IB verify.py and compare stdout with replay.txt.
The proof for arbitrary lengths and loads is analytic.
"""
from itertools import product
def splits(word):
    x=y=1
    cells=[(x,y)]
    for step in word:
        if step!='Y': x+=1
        if step!='X': y+=1
        cells.append((x,y))
    got={(i,j) for i in range(x+1) for j in range(y+1)
         if all((a<=i)==(b<=j) for a,b in cells)}
    expected={(0,0),(x,y)}|{cells[t] for t,k in enumerate(word) if k=='B'}
    assert got==expected and len(got)==2+word.count('B')
    return len(got)
W=[w for n in range(10) for w in product('XYB',repeat=n)]
print('occupied staircases, possible gap pairs:',len(W),sum(map(splits,W)))
# Crossing two disjoint edges (0,2),(1,3) in circular order.
# Regions 0 and 2 are paired gaps; every crossing unit partner of a
# point strictly in region 0 belongs to region 2, not region 1 or 3.
for k in range(4):
    x=1
    y=2*k+1
    assert (((0<x<4)!=(0<y<4)) and ((2<x<6)!=(2<y<6)))==(k==2)
# Test the local accounting at two orientations of a singly loaded fan.
def max_add(assigned,unsupported):
    # assigned is the active depth-one event; unsupported means the
    # corresponding core endpoint has no unit neighbor in E or C.
    return assigned + (not unsupported and not assigned) + (not unsupported)
for both in product([0,1],repeat=4):
    a,b,c,d=both
    # Uncharged baseline: one mixed core slot per supported endpoint.
    assert max_add(a,c)+max_add(b,d) <= 2+(1-c)+(1-d)
N=0
for h in range(2,8):
    for b,q in product(range(h+1),repeat=2):
        for k in [(0,),(1,),(2,),(3,),(1,2,3,4)]:
            u=sum(k); L1=k.count(1); L2=sum(v>=2 for v in k)
            t=2*h+len(k)+21
            for l,z,s in product([0,1,5],[0,2,3],[0,12*h,12*h+7]):
                f=min(q,1);c=2*q+2*l;i=11;j=9
                n=t+u+c+s+j+i
                A=3*t+b+2*L1+4*L2-2*z
                B=c+8*q
                C=12*h
                D=2*i+z+min(s,12*h)+2*h+h+q+l
                U=c+3*q-l-f+s+2*j
                value=A+B+C+D+U
                exact=2*n+t+b+15*h+12*q-z-f-max(s-12*h,0)-2*sum(max(v-2,0) for v in k)
                assert value==exact<=2*n+t+28*h
                N+=1
print('ledger substitutions (formal, not necessarily realized):',N)

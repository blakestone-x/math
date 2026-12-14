"""Exact lattice positive controls for the signed-record filter.
Run in the checker directory under Python 3.11; reads ./verify in control mode.
"""
from fractions import Fraction as Q
from math import isqrt
from subprocess import run

# (x,y) denotes (x,sqrt(k)*y), first points U,Y,L,R.
samples=[
 (3, [(0,0),(2,0),(10,2),(10,-2),(2,-2),(2,2),(4,0),
      (6,-2),(6,0),(6,2),(8,0)]),
 (3, [(0,0),(2,0),(10,2),(10,-2),(3,-1),(3,1),(4,0),
      (5,-1),(5,1),(6,0),(7,-1),(7,1),(8,-2),(8,2)]),
 (1, [(0,0),(4,0),(24,7),(24,-7),(25,0)]),
 (3, [(0,0),(0,8),(8,16),(-8,16),(0,9)])
]

def one(k,P):
    def dd(i,j):
        a,b=P[i]; c,d=P[j]
        return (a-c)**2+k*(b-d)**2
    def z(i,j):
        return Q(dd(i,j),dd(0,1))
    n=len(P)
    p=sorted({z(i,j) for i in range(n) for j in range(i)})
    assert len(P)==len(set(P)) and len(p)<=9
    assert p[-1]==z(0,2)==z(0,3) and p[-2]==z(1,2)==z(1,3)
    assert z(2,3)<=p[-2] and z(0,1)<=p[-2]
    if z(2,3)==p[-2]:
        # Complete the nine-slot palette for the x=M stress control.
        while p[1]>4*p[0]:
            p.insert(1,p[1]/4)
    assert all(y<=4*x for x,y in zip(p,p[1:]))
    flags=set()
    if z(2,3)==p[-2]:flags.add("x=M")
    for i in range(4,n):
        if z(i,0)==p[-1]:flags.add("mate")
        if p[-1] in {z(i,2),z(i,3)}:flags.add("shoulder")
        if z(i,2)==z(i,3):flags.add("axial")
        if any(z(i,0)==z(j,0) and z(i,1)==z(j,1) for j in range(4,i)):flags.add("double")
    assert len(p)<=9
    while len(p)<9:p.insert(0,p[0]/4)
    def gap(y,x):  # sqrt(y)-sqrt(x)<=1
        return y-x<=1 or (y-x-1)**2<=4*x
    e=[min(j for j,x in enumerate(p) if gap(y,x)) for y in p]
    assert sum(i-j for i,j in enumerate(e))>=((n-2)+1)//2
    q,x=p.index(1),p.index(z(2,3))
    S=1<<18
    boxes=[]
    for t in p:
        l=isqrt(int(t*S*S))
        r=l+(l*l<t*S*S)
        boxes.extend((l,r))
    return sorted(flags),[n,q,x,*e,*boxes]

for k,P in samples:
    flags,entry=one(k,P)
    result=run(["./verify","check"],input=(" ".join(map(str,entry))+"\n").encode(),capture_output=True,check=True)
    print(result.stdout.decode().strip(),",".join(flags))

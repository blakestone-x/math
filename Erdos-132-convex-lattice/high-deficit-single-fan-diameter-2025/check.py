"""Independent arithmetic stress; synthetic local masks need not embed."""
from itertools import product
from math import isqrt
from fractions import Fraction as F
from collections import Counter

# Guard B: if G>0, rationalization gives G <= b-a/4.
# Full closed [0,1]^2 in equal cells. L1=tangent(first arctan),
# L2=tan(xi/2).  L1<=B/A, L2<=v/d by directed square roots.
m,d=16,10**6
upper=F(0)
for i,j in product(range(m),repeat=2):
    z=abs(i-j)+1
    A=isqrt(d*d*(4*m*m-z*z))
    B=(i+1)*d
    r=isqrt((m*m+i*j)*d*d)//m
    v=isqrt(d*d*(2*d-r)//(2*d+r))+1
    assert A*d>B*v
    ratio=F(max(2*m,4*(j+1)-i),4*m)
    upper=max(upper,ratio*F(B*d+A*v,A*d-B*v))
assert upper < F(911,1000)
print("Guard B: 256 rectangles, upper",upper)

# Cyclic active polygon, all high contacts allowed by local crossing.
# Active labels P=-1, Q=0, U=h. h jump pairs i=0..h-1. Each entry
# gives two cut lists via staircase, or one of four active leg masks.
opts=list(range(4))+[(s,b) for s in ("","01","10","2") for b in (0,3,5,10,12,15)]
def scan(h,word):
    p=list(range(h+1))
    q=list(range(h,2*h))+[-1]
    active=set(p+q)
    D={tuple(sorted(e)) for e in zip(p,q)}
    unit=set()
    top=[]; bottom=[]; internal=set()
    t=2*h
    def pair(x,y): return tuple(sorted((x,y)))
    for i,o in enumerate(word):
        a,b,c,e=p[i],p[i+1],q[i],q[i+1]
        X=[a]; Y=[c]
        if type(o) is int:
            if o&1: unit.add(pair(a,e))
            if o&2: unit.add(pair(b,c))
        else:
            s,f=o
            for u in "2"+s:
                if u!="0": X.append(t);t+=1
                if u!="1": Y.append(t);t+=1
                unit.add(pair(X[-1],Y[-1]))
            for j,E in enumerate(((a,Y[1]),(c,X[1]),(b,Y[-1]),(e,X[-1]))):
                if f>>j&1: unit.add(pair(*E))
        top+=X;bottom+=Y
        for x,y in product(X+[b],Y+[e]):
            v=pair(x,y)
            if v not in D:
                assert v not in internal
                internal.add(v)
    H=top+bottom+[-1]
    nbr={x:(H[i-1],H[(i+1)%len(H)]) for i,x in enumerate(H)}
    high={x:set() for x in H}
    for x,y in unit|D: high[x].add(y); high[y].add(x)
    flanks={}
    for x in H:
        flanks[x]={y:z for z in high[x] for y in nbr[z] if y not in high[x]}
        assert len(flanks[x])==2
    ct=[0,0]
    for x in H:
        for y,z in flanks[x].items():
            if y<=x or x not in flanks[y] or (x,y) in internal:continue
            slots=[]
            for a,b,c in ((x,y,z),(y,x,flanks[y][x])):
                if c in active and pair(a,c) in unit:slots.append((c,b))
            seam=sum(set(K)=={-1,0} for K in slots)
            assert len(slots)==2-seam and seam<=1,(h,word,x,y,slots)
            if seam:
                a,b=slots[0]
                other=x+y-b
                assert other==nbr[h][0 if a==-1 else 1]
            ct[seam]+=1
    return ct
for h in (4,5,6,7):
    cnt=s1=s2=0
    # Complete local seam words for each choice of a uniform far state;
    # test also isolated variation in the remaining gaps.
    for i in range(1,h-1):
        for l,r,other in product(opts,opts,opts):
            w=[r]+[0]*(h-2)+[l]
            w[i]=other
            a,b=scan(h,w)
            s2+=a;s1+=b;cnt+=1
    print("h",h,"masks",cnt,"two-slot",s2,"one-seam",s1)
    assert s1 and s2

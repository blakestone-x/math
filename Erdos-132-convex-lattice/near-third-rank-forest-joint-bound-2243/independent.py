"""Independent 2243 diagnostic: unordered depths, oriented seam ownership, adjacent-pivot radicals."""
from itertools import product,combinations
from fractions import Fraction as F
from math import isqrt
def words():
    # Cut immediately after a jump; two rows are successive intervals.
    for m in range(2,10):
        for w in product('XYB',repeat=m-1):
            if 'B' not in w:continue
            if w.count('B')==1 and not ('XY' in ''.join(w) or 'YX' in ''.join(w)):continue
            yield w
def check(w):
    a=2+w.count('B')+len(w)
    i,j=0,1+sum(x!='Y' for x in w)
    ds=[(i,j)]
    for x in w:
        i+=x!='Y';j+=x!='X'
        ds.append((i,j))
    assert j==a-1
    nb=[set() for _ in range(a)]
    for i,j in ds:nb[i].add(j);nb[j].add(i)
    ni=[sorted(T,key=lambda t:(t-i)%a) for i,T in enumerate(nb)]
    U=set(v for t in ni for v in t[1:-1])
    W=[v for v in range(a) if v not in U]
    h=1+w.count('B'); t=len(W)
    b=sum(len(q)>0 for q in ''.join(w).split('B'))
    seams={tuple(sorted((p[0],p[-1]))):i for i,p in enumerate(ni) if len(p)>=2}
    assert len(seams)==t-2*h
    S={tuple(sorted(e)) for e in zip(W,W[1:]+W[:1])}
    assert set(seams)<=S
    L2=sum(len(q)>=4 for q in ni)
    # Identify the turns by the two directions of every spine edge,
    # retaining only the incident end in each fan on the opposite side.
    slots=set(); depth1=set(); n2=0
    for x,y in ds:
        if min(len(nb[x]),len(nb[y]))<2:continue
        for M,O in [(x,y),(y,x)]:
            far=(ni[O][0] if ni[O][-1]==M else ni[O][-1])
            newer=list(ni[O]); other=list(ni[M])
            if newer[-1]==M:newer.reverse()
            if other[-1]==O:other.reverse()
            assert newer[0]==M and other[0]==O
            if len(newer)<3:continue
            P=other[1]; B=newer[1]; A=newer[2]
            assert nb[B]=={O}
            assert (P,A) not in depth1 and (A,P) not in depth1
            depth1.add((P,A))
            if len(newer)>3:
                n2+=1;continue
            assert A==far and tuple(sorted((A,M))) in S
            assert (A,M) not in slots
            slots.add((A,M))
    assert n2<=2*L2
    # All z sets checked separately for oriented deficits only.
    count=0
    ends=sorted(set(x for x,y in slots))
    for bits in product(range(2),repeat=len(ends)):
        Z={v for bit,v in zip(bits,ends) if bit}
        removed={(x,y) for x,y in slots if x in Z}
        assert len(slots-removed)<=2*(t-len(Z))
        # total single-pivot extra + residual mixed + residual hidden-isolate capacity
        groups=sum(len(p)==3 for p in ni)
        total=len(slots)+2*(t-len(Z))-len(slots-removed)+2*groups-len(removed)
        assert total==2*(t-len(Z))+2*groups
        count+=1
    return 1,len(slots),n2,count
print('half words, marked orientations, deep-load extras, absent-support lists:',tuple(map(sum,zip(*map(check,words())))))
def root(x):
    r=500000000
    return F(isqrt(x.numerator*r*r//x.denominator),r)
def adjacent():
    count=0
    for i in range(1,21):
        D=1+F(i,100);p=D*D-1
        steps={}
        for j in range(1,31):
            u=F(j,60)/D
            c=root(1-u*u);z=root(1-D*D*u*u)
            steps[j]=(u,c+F(1,500000000),p/(D*c+z))
        for u,c,a in steps.values():
            for v,e,b in steps.values():
                if 8*D*D*u*v*(c*e-u*v)<p:continue
                assert 1-p+2*a*b*(c*e-u*v)<(2-D)**2
                count+=1
    return count
print('adjacent-pivot upper intervals:',adjacent())

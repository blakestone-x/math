"""Independent integer checks: masked Minkowski adjacencies and cap inclusion."""
from itertools import product
from math import isqrt

paths=masks=simuls=rear=equal=credits=0
for n in range(9):
    for word in product((1,2,3),repeat=n):
        paths+=1
        s=1+sum(bool(e&1) for e in word)
        t=1+sum(bool(e&2) for e in word)
        pitch=t+4
        def bit(i,j):return 1<<(pitch*i+j)
        allcells=sum(bit(i,j) for i in range(s+2) for j in range(t+2)
                     if 1<=i<=s or 1<=j<=t)
        L=bit(0,0)|bit(1,1)|bit(s+1,t+1)
        i=j=1
        broken=0
        for e in word:
            if e==3:
                broken|=bit(i+1,j)|bit(i,j+1)
            i+=bool(e&1)
            j+=bool(e&2)
            L|=bit(i,j)
        assert (i,j)==(s,t)
        assert L.bit_count()-2==s+t-1-word.count(3)
        first=bit(0,1)|bit(1,0)
        last=bit(s+1,t)|bit(s,t+1)
        corners=first|last
        assert (corners|broken).bit_count()==4+2*word.count(3)
        gaps=[bit(0,1),bit(1,0),bit(s+1,t),bit(s,t+1)]
        for k in range(16):
            selected=sum(a for z,a in enumerate(gaps) if (k>>z)&1)
            long=L|selected
            d=allcells & ~long & ((long<<1)|(long>>1)) & \
                               ((long<<pitch)|(long>>pitch))
            a=4-k.bit_count()
            assert d.bit_count()<=s+t-1+a
            equal+=(d.bit_count()==s+t-1+a)
            assert d&(corners|broken)==(corners|broken)^selected
            masks+=1
            simuls+=word.count(3)
            # Check both start and end reciprocal placements via noncrossing.
            for r,c,forces in [(0,0,first),(s,t,last)]:
                if selected&forces:continue
                rear+=1
                assert d&forces==forces
                for x,y,b in [(r,c+1,bit(r,c+1)),(r+1,c,bit(r+1,c))]:
                    assert ((x>r)!=(y>c)) and (d&b)
            # Removing any joint loss subset removes its entire cardinality.
            credits+=1<<(a+word.count(3))
print('paths, assignments, saturated, internal breaks, end placements, joint loss masks:',
      paths,masks,equal,simuls,rear,credits)

# Integer d-radius cap X inside the W'=0 disk, opposite W' across LN.
# Assert strict containment for every alternative center Y covering L and N.
caps=competitors=claims=0
for d in (13,17,25):
    l=(d,0)
    for h in range(1,d):
        k=isqrt(d*d-h*h)
        if h*h+k*k!=d*d:continue
        n=(h,k)
        inside=[(x,y) for x in range(-d,d+1) for y in range(-d,d+1)
                if x*x+y*y<=d*d and x*(h+d)+y*k>d*d+d*h]
        caps+=len(inside)
        for a in range(0,h+d+1):
            for b in range(k-d,d+1):
                if (a,b)==(0,0) or (a-d)**2+b*b>d*d or (a-h)**2+(b-k)**2>d*d:
                    continue
                competitors+=1
                assert all((a-x)**2+(b-y)**2<d*d for x,y in inside)
                claims+=len(inside)
print('cap samples, competing disk centers, strict inclusions:',caps,competitors,claims)

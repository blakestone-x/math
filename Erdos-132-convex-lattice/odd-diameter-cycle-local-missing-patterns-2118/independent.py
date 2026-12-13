"""2118 independent checks: direct unit-edge tangent operator and upward triangle closure.
Uses integers only.  Not a substitute for the global geometry or inverse function theorem.
"""
from itertools import combinations
from math import comb

def edge_check(h):
    # Formal coefficients in Z[z]/(z^h-1). Suppress i from the direct
    # derivative of each squared triple-step chord. Vary y_i only, dE_i=i*z^i.
    def add(table, i, a):
        table[i % h] += a
    for i in range(h):
        for k in range(h):
            chord = [0]*h
            target = [0]*h
            T = [(k+j)%h for j in (-1,0,1)]
            if i in T:
                for j in T:
                    add(chord, i-j, 1)
                    add(chord, j-i, -1)
            # (1+z+z^-1)(z-z^-1) times (y_{k+1}-y_{k-1})
            sign = int(i==(k+1)%h) - int(i==(k-1)%h)
            for j in (-1,0,1):
                add(target,j+1,sign)
                add(target,j-1,-sign)
            assert chord==target
        # The coefficient of y_i in sum z^k (y_{k+1}-y_{k-1})
        moment=[0]*h
        for k in range(h):
            add(moment,k,int(i==(k+1)%h) - int(i==(k-1)%h))
        add(moment,i-1,-1)
        add(moment,i+1,1)
        assert not any(moment)
    assert len({2*i % h for i in range(h)})==h

def masks(h):
    m=(h-1)//2
    # Orient every unordered triple on the unit circle in one of two ways;
    # its three ordered area weights have signs determined by root steps.
    # A positive relation exists iff all three signs agree.
    pos=bytearray(1<<h)
    for a,b,c in combinations(range(h),3):
        signs={((j-i)*m % h)<=m for i,j in [(a,b),(b,c),(c,a)]}
        if len(signs)==1:
            pos[(1<<a)|(1<<b)|(1<<c)]=1
    # Subset zeta transform over Boolean OR: all supersets of any positive triangle.
    for b in range(h):
        bit=1<<b
        for i in range(1<<h):
            if i & bit:
                pos[i] |= pos[i ^ bit]
    census=[0]*(h+1)
    t2=0
    for i in range(1, (1<<h)-1):
        rest=i
        first=(i&-i).bit_length()-1
        # Unwrap once, counting odd runs by endpoint bits, not by angular sorting.
        rest ^= 1<<first
        changes=0
        last=first
        while rest:
            k=(rest&-rest).bit_length()-1
            changes += (last^k)&1
            last=k
            rest ^= 1<<k
        changes += ((first+h)^last)&1
        assert pos[i]==(changes>1)
        census[i.bit_count()]+=pos[i]
        t2+=pos[i]*max(0,i.bit_count()-3)
    for r in range(1,h):
        assert census[r]==comb(h,r)-h*comb(m,r-1)
    assert not pos[0] and pos[-1]
    return sum(census),t2

print("h tangent_basis_pairs upward_positive_patterns extra_quadratic_slots")
for h in range(5,20,2):
    edge_check(h)
    print(h,h*h,*masks(h))
print("independent checks PASS")

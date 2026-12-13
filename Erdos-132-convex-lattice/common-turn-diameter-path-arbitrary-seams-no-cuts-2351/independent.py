"""Independent finite diagnostics for 2351; Python 3.10+, no dependencies."""
from fractions import Fraction as F
from itertools import product
from math import comb
assert __debug__

def scalar():
    # Check polynomial identities after rational substitution.
    assert F(363,64) > F(28,25)+4 and F(16,3) < F(49,9)
    samples = 0
    for d in range(13, 311):
        D = F(d+1,d)
        R = D**3/(3*D+1)
        c = (1+1/D)/2
        assert 2*R*(1+4*c**3-3*c)==1
        v = (1-c)/2
        threshold = (R*(D+1)**2-D**2)/(4*D*R)
        assert threshold == v*(D+3+1/D)
        low = 1-F(7,3)*(D-1)/D
        assert D*((D+1)*(1+low)-(2/D-1)*(3*D+1))==(D-1)*(8*D-1)/3>0
        samples += 1
    # Enumerate angular gaps on a rational grid of phase units. No need
    # for either endpoint of the scale range to be attained.
    directions=0
    for L in range(6,121):
        for e in [15,16,17,20,31,4*L+1]:
            Q4 = 4*L+e
            phase = sorted((j*(Q4-4))%(2*Q4) for j in range(L))
            edges = list(zip(phase,phase[1:]+[2*Q4]))
            exceptional = [(a,b) for a,b in edges if b-a!=8]
            assert len(exceptional)==2
            x,y = (a+b for a,b in exceptional)
            assert min(y-x,4*Q4+x-y) == 2*Q4-8*(L%2)
            assert min(b-a for a,b in exceptional) > (22 if L%2 else 18)
            if L%2==0:
                assert max(b-a for a,b in exceptional)>26
            directions += 1
    print("rational identities",samples,"terminal midpoint readings",directions)

def bits(b):
    while b:
        mask=b & -b
        yield mask.bit_length()-1
        b-=mask

def masks():
    total=merged=0
    for L in range(6,20):
        lines = []
        active = ((1<<L)-1)^11   # remove 0,1,3
        mixed = ((1<<(L-1))-1)^2
        copies = ((1<<(L-2))-1)^1
        for Q in range(L+4,2*L+3):
            if Q%2==0:
                continue
            # Two partial lookup tables for union of phase keys.
            def chord(j):
                v = (j*((Q-1)//2))%Q
                return 1<<min(v,Q-v)
            T=[[sum(set(chord(j+s) for j in bits(i))) for i in range(1024)]
               for s in [0,10]]
            def count(p):
                return (T[0][p&1023]|T[1][p>>10]).bit_count()
            base = count(active)+count(mixed)+count(copies)
            assert base==sum(min(j,Q//2) for j in [L-1,L-2,L-3])-2
            lines.append((T,base-count(active)))
        for pattern in range(1<<(L-2)):
            a=pattern.bit_count()
            if a<3:
                continue
            r=L-2-a
            # Every nonzero separation among the actual copies.
            cc=0
            ac=0
            shifted=0
            for pos in bits(pattern):
                cc |= pattern>>pos
                j=pos+1
                ac |= (1<<(L-j))-1
                ac |= (1<<(j+1))-1
                shifted += (j>=3)+(j+3<L)
            ac &= mixed
            cc &= copies
            assert shifted==2*a-sum((pattern>>j)&1 for j in [0,1,L-4,L-3])
            assert (mixed^ac).bit_count()+(copies^cc).bit_count() <= (3*r)//2
            assert ac&1 and ac&8
            total+=1
            for (lo,hi),base in lines:
                kept = (lo[ac&1023]|hi[ac>>10]).bit_count()+(lo[cc&1023]|hi[cc>>10]).bit_count()
                assert 0<=base-kept<=(3*r)//2
                merged+=1
    assert total==sum(2**k-1-k-comb(k,2) for k in range(4,18))
    print("all occupied masks",total,"folded slot readings",merged)

def population():
    states=resonances=actual=0
    for L in range(6,69):
        for a in range(3,L-1):
            missing=L-2-a
            for endpoint in product(range(2),repeat=4):
                # The remaining L-6 non-endpoint positions are unrestricted.
                p=sum(endpoint)
                if not 0<=a-p<=L-6:
                    continue
                r0=2-endpoint[0]-endpoint[-1]
                for h in range(2):
                    # Largest feasible i gives the weakest case for forcing
                    # a new radial site, even though no existence is claimed.
                    top=a+h-4
                    if top<0:
                        continue
                    mixed=2*a-p
                    exposed=2*(2-h+r0)+h+2-r0
                    upper=4*L-2-3*missing
                    for i in range(top+1):
                        base=L+a+h+i
                        assert L-3+2*(a+h)>base
                        assert 2*i+2+exposed<=base
                        assert 2*i+2+4-h+L-4<=base-2-h
                        assert mixed+8+2*i+2+exposed-1<=upper
                        states+=1
                    if L<=10:
                        low=[10,11,13,16,17][L-6]
                    else:
                        low=3*L-14
                    loss=(3*missing)//2
                    assert 2*(low-loss)+4>=upper
                    if L<11:
                        continue
                    for Q in range(L+4,2*L):
                        if Q%2==0:
                            continue
                        low=sum(min(Q//2,j) for j in [L-1,L-2,L-3])-2
                        threshold=2*(low-loss)+4
                        resonances+=1
                        if threshold>=upper:
                            continue
                        # At one site above the old threshold, the number
                        # of seam pins required by F<=i+k+4+exposed.
                        required=(threshold+2)-(mixed+8+top+4+exposed)
                        assert required>=1
                        assert threshold+2*(L//2-3)>upper
                        actual+=1
    print("original populations",states,"resonant states",resonances,
          "states requiring a radial-site check",actual)

if __name__=="__main__":
    scalar()
    masks()
    population()

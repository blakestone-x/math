"""Exact diagnostics, not a proof of the external geometric inputs."""
from collections import Counter
from fractions import Fraction as Q
from itertools import product
from math import comb, isqrt


if not __debug__:
    raise RuntimeError("Run without -O")


def add(a,b):
    return a[0]+b[0], a[1]+b[1]


def sub(a,b):
    return a[0]-b[0], a[1]-b[1]


def mul(t,a):
    return t*a[0], t*a[1]


def R(a):
    return -a[1],a[0]


def dot(a,b):
    return a[0]*b[0]+a[1]*b[1]


def det(a,b):
    return dot(R(a),b)


def norm(a):
    return dot(a,a)


def H(M,a):
    h,u,v=M
    x,y=a
    return (h+u)*x+v*y, v*x+(h-u)*y


def coeffs(M,A,B,C,p,q):
    z,w=add(p,q),R(sub(q,p))
    c,e,f=C
    return (dot(z,H(M,z))+dot(A,z)+c,
            2*dot(z,H(M,w))+dot(A,w)+dot(B,z)+e,
            dot(w,H(M,w))+dot(B,w)+f)


def quadratic_tests():
    W=list(product(range(-1,2),repeat=2))
    T=list(product(range(-2,3),repeat=2))
    counts=Counter()
    for M in product(range(-1,2),repeat=3):
        h,u,v=M
        for q in T:
            x,y=q
            j,k,l=coeffs(M,(0,0),(0,0),(0,0,0),(0,0),q)
            assert j-l == 2*u*(x*x-y*y)+4*v*x*y
            assert k == 2*v*(x*x-y*y)-4*u*x*y
            if u or v:
                assert det((2*u,4*v),(2*v,-4*u)) == -8*(u*u+v*v)
        for A,B in product(W,repeat=2):
            rows=A,sub(B,R(A)),mul(-1,R(B))
            rank=2 if any(det(t,s) for t,s in product(rows,repeat=2)) else int(
                any(norm(t) for t in rows))
            if rank==1:
                assert norm(A) and B==R(A)
            for C in [(0,0,0),(-1,0,-1),(0,-2,1),(1,0,0)]:
                if not any(M+A+B+C):
                    continue
                exceptional=[]
                for p in W:
                    roots=[]
                    for q in T:
                        j,k,l=coeffs(M,A,B,C,p,q)
                        if not (j or k or l):
                            roots.append(q)
                        if not (u or v):
                            # F0-F2 has linear term (4hp+A-R^T B).q
                            expected=(4*h*dot(p,q)+dot(add(A,R(B)),q)
                                      +dot(sub(A,R(B)),p)+C[0]-C[2])
                            assert j-l==expected
                        if not any(M) and rank==1:
                            assert k==2*dot(R(A),p)+C[1]
                            assert j-l==2*dot(A,p)+C[0]-C[2]
                    if u or v:
                        assert len(roots)<=4
                    elif h:
                        if len(roots)>2:
                            assert add(mul(4*h,p),add(A,R(B)))==(0,0)
                            exceptional.append(p)
                    elif rank==2:
                        assert len(roots)<=1
                    elif rank==1:
                        if roots:
                            exceptional.append(p)
                    else:
                        assert not roots
                assert len(exceptional)<=1
                case=("traceless" if u or v else
                      "scalar" if h else "rank"+str(rank))
                counts[case]+=1
    print("Quadrics on integer pin grids:",dict(sorted(counts.items())))
    # Deliberately exceptional examples: a circle and a line of opposite pins.
    for B,C,M in [((0,0),(-5,0,-5),(1,0,0)),
                  ((0,1),(0,0,0),(0,0,0))]:
        A=(0,0) if any(M) else (1,0)
        roots=[q for q in T if not any(coeffs(M,A,B,C,(0,0),q))]
        assert len(roots)==(8 if any(M) else 5)
    print("Exceptional circle and line fibers: 8, 5")


def motion_tests():
    U=list(product(range(3),repeat=2))
    V=list(product(range(3,8),range(-1,4)))
    pairs=list(product(U,V))
    lines={(add(p,q),R(sub(q,p))) for p,q in pairs+[(q,p) for p,q in pairs]}
    assert len(lines)==2*len(U)*len(V)
    dist=Counter(norm(sub(x,y)) for x,y in pairs)
    energies=sum(m*m for m in dist.values())
    shifts=Counter(sub(y,x) for x,y in pairs)
    translations=sum(m*shifts[mul(-1,v)] for v,m in shifts.items())
    counts=Counter()
    for (x,y),(a,b) in product(pairs,repeat=2):
        u,v=sub(y,x),sub(a,b)
        if norm(u)!=norm(v):
            continue
        if u==v:
            assert sub(b,x)==sub(a,y)
            counts["translation"]+=1
            continue
        t=Q(det(u,v),norm(u)-dot(u,v))
        w=add(add(x,b),mul(t,R(sub(b,x))))
        assert w==add(add(y,a),mul(t,R(sub(a,y))))
        for p,q in ((x,b),(y,a)):
            z=sub(mul(2,p),w)
            rotated=add(mul(t*t-1,z),mul(2*t,R(z)))
            assert rotated==mul(t*t+1,sub(mul(2,q),w))
        counts["rotation"]+=1
    assert counts["translation"]==translations
    assert sum(counts.values())==energies
    assert energies*len(dist)>=len(pairs)**2
    print("Ordered motion comparisons:",dict(counts))
    # Interlacing the parts tests translations as well as rotations.
    U=[(x,y) for x,y in product(range(5),repeat=2) if (x+y)%2]
    V=[(x,y) for x,y in product(range(5),repeat=2) if not (x+y)%2]
    pairs=list(product(U,V))
    shifts=Counter(sub(y,x) for x,y in pairs)
    translations=sum(m*shifts[mul(-1,v)] for v,m in shifts.items())
    assert 0<translations<=len(U)**2*len(V)
    assert translations==sum(sub(b,x)==sub(a,y) for (x,y),(a,b) in product(pairs,repeat=2))
    print("Additional translation comparisons:",translations)


def line_tests():
    # Nonintegral exponents checked by raising to integer powers.
    assert Q(291,10)+Q(4,2) < 32
    assert Q(5,4)**3<2 and 3**3>6
    assert 16**3*13**2 < 128**3
    assert 16*13==208
    assert 32*8+3+1==260 and 260*12+208<2**12
    assert (4*128)**3==2**27 and 4*2**12*2==2**15
    for k in range(2,40):
        assert 32*k*k<2**27*(k-1)
    totals=0
    for u in range(0,21):
        S=2**u
        upper=0
        for j in range(3*u):
            lo,hi=0,3*2**((j+2)//3)
            while lo+1<hi:
                mid=(lo+hi)//2
                if mid**3>=6*2**j:
                    hi=mid
                else:
                    lo=mid
            b=hi
            assert (b-1)**3<6*2**j<=b**3
            assert comb(b+3,3)-1>=2**j
            assert b**3<=27*2**j
            upper+=b
        assert upper<=12*S
        totals+=1
    print("Complete degree/bisection ledgers:",totals)
    total=0
    for L in range(1,2000):
        for k in range(2,2*isqrt(L)+1):
            S=1
            while S*S*k*k<L:
                S*=2
            assert L<=S*S*k*k<=4*L
            d=12*S
            # min(L,4d sqrt(L)+4d^2) <= 8d sqrt(L)
            if d*d<=L:
                assert 4*d*d<=4*d*isqrt(L)
            else:
                assert L<=8*d*isqrt(L)
            total+=1
    print("Rich-line scale and exception samples:",total)


def transfer():
    assert 4*2**27==2**29
    assert 1+2**29*3 < 2**32
    assert 2*(32+1)==66
    assert 15+2*26==67
    assert 1240+20*26==1760
    assert 1760+(20-16)*4==1776==4*444
    for e in range(200):
        K=2**e
        J=16*K
        logJ=e+5
        M=2**26 * J * logJ
        n=2**1776 * K**4 * logJ**20
        assert n*J**16==2**1240*M**20
        assert n>=128*K and n>2*J**2+2
    print("Exact evaluated cutoffs at powers of two:",200)
    print("Result: n >= 2^1776 K^4 log_2(32K)^20")


if __name__=="__main__":
    quadratic_tests()
    motion_tests()
    line_tests()
    transfer()

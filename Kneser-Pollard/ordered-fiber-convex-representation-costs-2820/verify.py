"""Exact block, curvature, equality and counterexample checks."""
from collections import Counter
from itertools import product
from math import lcm


def comps(n, cap):
    if not n:
        yield ()
    else:
        for k in range(1,min(cap,n)+1):
            for tail in comps(n-k,cap):
                yield (k,)+tail


def block(c, scale):
    return [k*(m-k)*(scale//m) for m in c for k in range(1,m+1)][:-1]


def packed(n, cap):
    a,b = divmod(n,cap)
    return ((b,) if b else ())+(cap,)*a


def partial_le(v,w):
    a = b = 0
    for x,y in zip(v,w):
        a += x
        b += y
        if a > b:
            return False
    return True


def blocks():
    tests = 0
    for M in range(1,8):
        scale = lcm(*range(1,M+1))
        for r in range(2,15):
            R = block(packed(r,M),scale)
            for C in comps(r,M):
                d = block(C,scale)
                assert block(C[::-1],scale) == d[::-1]
                # Prefix and suffix sums test all nonnegative
                # nonincreasing and nondecreasing weights respectively.
                assert partial_le(d,R[::-1])
                assert partial_le(d[::-1],R[::-1])
                tests += 1
    print("compositions checked:", tests)


def convolution(A,B,h):
    return list(Counter((i+j,(x+y) % h)
                        for i,x in A for j,y in B).values())


def check_cost(v,r,s,M,w,scale,defect,quad_eq):
    # Build phi with phi(0)=phi(1)=0.  Scale c, alpha, beta by 2.
    phi = [0,0]
    for x in w:
        phi.append(2*phi[-1]-phi[-2]+x)
    cost = sum(phi[x] for x in v)
    c = [x+y for x,y in zip(w,w[::-1])]
    alpha = [0]
    for a,b in zip(c,c[1:]):
        alpha.append(alpha[-1]+max(0,b-a))
    beta = [x-y for x,y in zip(c,alpha)]
    assert min(beta) >= 0
    R = block(packed(r,M),scale)
    base = r*s*(phi[r]-phi[r-1])-sum(w[j-1]*j*(r+s-j) for j in range(1,r))
    bound = 2*scale*base + M*sum(x*a+y*b for x,y,a,b in zip(alpha,beta,R,R[::-1]))
    assert 2*scale*cost <= bound
    if min(w)>0:
        assert (2*scale*cost == bound) == quad_eq
    if r % M == 0:
        exact = (s-r+M)*phi[r]+2*M*sum(phi[M*k] for k in range(1,r//M))
        assert 2*scale*exact == bound
        assert 12*(exact-cost) >= beta[-1]*defect


def grids():
    cases = strict = 0
    for rows,h in [(3,2),(2,3),(3,3)]:
        scale = lcm(*range(1,h+1))
        sites = list(product(range(rows),range(h)))
        subs = []
        for mask in range(1,1 << len(sites)):
            A = [z for i,z in enumerate(sites) if (mask >> i) & 1]
            if len(A) >= 2:
                subs.append((A,tuple(Counter(i for i,x in A).values())))
        subs.sort(key=lambda p:len(p[0]))
        for i,(A,m) in enumerate(subs):
            r = len(A)
            for B,n in subs[i:]:
                s = len(B)
                v = convolution(A,B,h)
                M = max(max(m),max(n))
                defect = sum((M-z)*(M*z+1) for z in m)
                quad_eq = 3*sum(y*y for y in v) == 3*r*r*s-r**3+r*M*M
                # Increasing and decreasing curvatures, and a deliberately
                # asymmetric vector whose symmetrization is constant.
                for w in (list(range(1,r)), list(range(r-1,0,-1)),
                          [0]*(r//2) + [2]*(r-1-r//2) if r%2 else
                          [0]*(r//2-1) + [1] + [2]*(r//2-1)):
                    check_cost(v,r,s,M,w,scale,defect,quad_eq)
                    cases += 1
                strict += quad_eq
    print("cost checks, uniform quadratic equalities:", cases, strict)


def examples():
    costs = []
    for m in (3,2):
        A = list(product(range(6//m),range(0,6,6//m)))
        v = convolution(A,A,6)
        costs.append(sum(x*x+20*max(0,x-3) for x in v))
    assert costs == [342,352]
    print("unrestricted convex-cost obstruction:", costs)
    controls = 0
    for M in range(1,8):
        for q in range(1,9):
            for b in range(q,12):
                r,s = M*q,M*b
                if r == 1:
                    continue
                v = convolution(list(product(range(q),range(M))),
                                list(product(range(b),range(M))),M)
                for j in range(1,r):
                    l = j % M
                    assert j*(r+s-j)-sum(min(x,j) for x in v) == l*(M-l)
                for p in [2,3,4,7]:
                    assert sum(x**p for x in v) == ((s-r+M)*r**p+
                        2*M*sum((k*M)**p for k in range(1,q)))
                    controls += 1
    print("attaining power controls:", controls)


if __name__ == "__main__":
    blocks()
    grids()
    examples()

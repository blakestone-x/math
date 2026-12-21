"""Finite checks for the nested sweep and the local Hessian. Requires mpmath."""
from fractions import Fraction as Q
from math import comb, factorial
from random import Random

import mpmath as mp


def jets():
    # Exact right/left polynomial jets of a scalar smooth function of the path.
    # The low-order jet is arbitrary. The jump comes from x^m / (1+x)^m.
    count = 0
    for m in range(1, 11):
        for j in range(1, 9):
            left = [Q((-1)**i, j+i) for i in range(m+1)]
            step = Q(1, 2**j)
            right = list(left)
            right[m] += step

            def power(u,k):
                v = [Q(1)] + [Q(0)]*m
                for _ in range(k):
                    v = [sum(v[a]*u[b-a] for a in range(b+1)) for b in range(m+1)]
                return v[m]

            for i in range(4):
                # i derivatives of F(x) = x^5, followed by the mth time derivative.
                fac = factorial(i)*comb(5,i)
                jump = factorial(m)*fac*(power(right,5-i)-power(left,5-i))
                predicted = factorial(m)*step*fac*(5-i)*left[0]**(4-i)
                assert jump == predicted
                count += 1
    print("Scalar polynomial jump identities:", count)


def inv(a):
    n = len(a)
    rows = [list(x) + [Q(i == j) for j in range(n)] for i,x in enumerate(a)]
    for k in range(n):
        # Positive definite matrices have positive elimination pivots.
        pivot = rows[k][k]
        assert pivot > 0
        rows[k] = [x/pivot for x in rows[k]]
        for j in range(n):
            if j != k:
                rows[j] = [x-rows[j][k]*y for x,y in zip(rows[j],rows[k])]
    return [x[n:] for x in rows]


def incidence():
    rand = Random(71493)
    bins = [0,0,0]
    for n in range(1,6):
        for _ in range(8):
            L = [[Q(rand.randint(-3,3)) for i in range(n)] for j in range(n)]
            def mat(entry):
                return [[entry(i,j) for j in range(n)] for i in range(n)]
            h = mat(lambda i,j: Q(i==j)+sum(row[i]*row[j] for row in L))
            for scale in (0, Q(1,20), 10):
                w = [scale*Q(rand.choice([-2,-1,1,2])) for i in range(n)]
                def apply(A):
                    return [sum(x*y for x,y in zip(row,w)) for row in A]
                def quad(A):
                    return sum(x*y for x,y in zip(w,apply(A)))
                q = quad(inv(h))
                K = inv(mat(lambda i,j: h[i][j]+w[i]*w[j]))
                z = 1/(1+q)
                M = mat(lambda i,j: z*K[i][j])
                # Differentiate both factors with w changing to (1+epsilon)w.
                v = apply(K)
                dM = mat(lambda i,j: -2*z*z*q*K[i][j] - 2*z*v[i]*v[j])
                recovered = 1+quad(dM)/(4*quad(M)) if q else Q(1)
                A = inv(M)
                assert mat(lambda i,j: recovered*A[i][j]-w[i]*w[j]) == h
                bins[0 if q==0 else 1 if q<1 else 2] += 1
    print("Exact incidence inversions at q = 0, 0 < q < 1, q >= 1:", *bins)


def oscillator():
    # Unit disk, potential r^2, ground eigenvalue 6.
    # Kummer's convergent series supplies a separate exact radial solution.
    mp.mp.dps = 60
    print("Hessian on oscillator disk, normalized by 2*pi*b")
    print("order, constant (target 1), first inverse (target -5), second inverse (target 4)")
    for m in (100, 10000, 10**6):
        a = mp.mpf(m)/2-1
        b = m+1
        M = mp.hyp1f1(a,b,1)
        derivative = a/b*mp.hyp1f1(a+1,b+1,1)
        h = 2*m-1+4*derivative/M
        c0 = h-2*m
        c1 = m*(c0-1)
        c2 = m*(c1+5)
        print(m, *(mp.nstr(x,10) for x in (c0,c1,c2)))
        assert abs(c0-1)<6/m and abs(c1+5)<6/m and abs(c2-4)<20/m
    print("Finite algebraic and numerical checks. No stability claim.")


if __name__ == '__main__':
    jets()
    incidence()
    oscillator()

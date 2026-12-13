"""Analytic many-component strict cut obstruction. Python 3.

All counts are necessary-data assignments, not realizations.
"""
from collections import Counter
from fractions import Fraction as F
from itertools import permutations

assert __debug__


def partitions(n, k, cap=17):
    # k nonincreasing parts, each at least 2.
    if k == 0:
        if n == 0:
            yield ()
        return
    for i in range(min(cap, n-2*k+2), 1, -1):
        for tail in partitions(n-i, k-1, i):
            yield (i,)+tail


def check():
    sizes, units = Counter(), Counter()
    final = []
    for L in range(3, 9):
        for R in range(2*L, 18):
            for row in partitions(R, L):
                if row[0] < 4:
                    continue
                d = sum(z >= 3 for z in row)
                e = row.count(3)
                assert d-e >= 1 and R >= 8
                for u in range(max(0, 9-R), 18-R):
                    sizes[L] += 1
                    for i in range(18-R-u):
                        b = 19-R-u-i
                        for r in range(1, L+1):
                            for c in range(2*r, b+1):
                                for j in range(b-c+1):
                                    unit = R-d-2*r + 4*r + (c-r) + (b-c+j)
                                    if unit < 20:
                                        continue
                                    units[L] += 1
                                    assert j >= 1+u+i+d-r
                                    assert 2*(u+i) <= 18-R-d-c+r <= 17-R-d
                                    assert i <= 3 and 2 <= b <= 10
                                    for v in range(b-c+1):
                                        if j-v > R-2*L:
                                            continue
                                        q = b-c-v
                                        for k in range(1, b+1):
                                            for eps in range(u+e+1):
                                                minimum = eps+q+(b-k)+3*i+(i == 3)
                                                if minimum < 20:
                                                    continue
                                                assert 2*R+u+c+v+k-1 <= 17+i+e+(i == 3)
                                                assert R+2*u+2*L+d-e+c-r+k-1 <= 16+(i == 3)
                                                assert (u,L,R,i,r,c,k) == (0,3,9,3,1,2,1)
                                                final.append((row,b,j,v,q,eps))
    assert final == [((5,2,2),7,4,1,4,0), ((4,3,2),7,5,2,3,1)]
    print("retention_and_excess_by_L", sorted(sizes.items()))
    print("unit_rows_by_L", sorted(units.items()))
    print("joint_rows_retention_b_j_v_q_eps", final)


def angles():
    # A,A are the two terminal edges from the nonstar component.
    orders = set(permutations("AABC"))
    cross = Counter(sum(t[i] != t[(i+1) % 4] for i in range(4)) for t in orders)
    assert set(cross) == {3, 4}
    assert F(4,3) < F(116,100)**2
    # cos(alpha+beta) = (136 - sqrt(595))/162 < 112/162 < 1/sqrt(2)
    assert 24**2 < 595 and 2*112**2 < 162**2
    # 6w < 6p/sqrt(3) < 6(17/64)/sqrt(3) < 1
    assert F(9,8)**2 - 1 == F(17,64) and (6*F(17,64))**2 < 3
    print("orders_by_cross_gaps", sorted(cross.items()))
    print("scale_ok")


if __name__ == "__main__":
    check()
    angles()

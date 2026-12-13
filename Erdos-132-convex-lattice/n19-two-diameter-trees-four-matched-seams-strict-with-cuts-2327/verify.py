"""Strict n=19 cut reduction; diagnostics for the analytic proof.

No realizability is inferred from a passing necessary-count row.
The rational check of the radial comparison also tests polynomial
identities after eliminating m^2+cD^2=1 and z^2=D(D-1).
"""
from collections import Counter
from fractions import Fraction as F
from itertools import combinations, permutations

assert __debug__


def census():
    final = []
    tally = Counter()
    for row in [(7,2), (6,2), (5,2), (5,3)]:
        R = sum(row)
        d = sum(x >= 3 for x in row)
        e = row.count(3)
        for u in range(max(0,9-R), 18-R):
            if row == (7,2) and u:
                continue
            for i in range(18-R-u):
                b = 19-R-u-i
                for r in (1,2):
                    for c in range(2*r, b+1):
                        for j in range(b-c+1):
                            if R-d-2*r + 4*r + c-r + b-c+j < 20:
                                continue
                            assert i <= 3 and 2 <= b <= 10
                            assert 2*(u+i) <= 18-R-d-c+r <= 17-R-d
                            assert j >= 1+u+i+d-r
                            tally[row] += 1
                            for v in range(b-c+1):
                                q = b-c-v
                                if j-v > R-4 or q > R+u:
                                    continue
                                for k in range(1,b+1):
                                    if row[0] >= 6 and k == 1 and b <= 8:
                                        continue
                                    for eps in range(u+e+1):
                                        if eps+q+b-k+3*i+(i == 3) < 20:
                                            continue
                                        assert 2*R+u+c+v+k-1 <= 17+i+e+(i == 3)
                                        assert R+2*u+d-e+c-r+k-1 <= 12+(i == 3)
                                        final.append((row,u,i,b,r,c,j,v,q,k,eps))
    assert final == [
        ((7,2),0,3,7,1,2,4,0,5,2,0),
        ((7,2),0,3,7,1,2,5,0,5,2,0),
        ((6,2),1,3,7,1,2,5,1,4,2,1),
        ((5,3),1,1,9,1,2,4,0,7,1,2),
        ((5,3),1,2,8,1,2,5,1,5,1,2),
    ]
    print("unit_rows_by_shape", sorted(tally.items()))
    print("joint_shape_u_i_b_r_c_j_v_q_k_eps")
    for row in final:
        print(row)


def pivots():
    total = 0
    for n in (6,7):
        P = tuple(range(1,n-1))
        for s in range(4,n-1):
            for T in combinations(P,s):
                assert any(i in T for i in (1,n-2))
                assert any(max(i,n-1-i) >= 4 for i in T)
                diffs = {j-i for i,j in combinations(T,2)}
                assert {1,3} <= diffs
                # A 7-path with one unmatched pivot has all switches marked.
                if len(T) < len(P):
                    assert n == 7
                    missing, = set(P)-set(T)
                    assert any(abs(x-missing) == 1 for x in T)
                total += 1
    print("matched_index_sets", total)


def edge(i,j):
    return min(i,j),max(i,j)


def order_check():
    checks = Counter()
    for n,extra in ((7,None),(6,1),(6,4)):
        # P numbers 0..n-1; disjoint edge n,n+1; leaf 8 when n=6.
        D = {(i,i+1) for i in range(n-1)} | {(n,n+1)}
        if extra is not None:
            D.add((extra,8))
        disjoint = [(a,b,c,d) for (a,b),(c,d) in combinations(D,2)
                    if len({a,b,c,d}) == 4]
        for tail in permutations(range(1,9)):
            order = (0,)+tail
            p = tuple(order.index(i) for i in range(9))
            if any(((p[c]-p[a])%9 < (p[b]-p[a])%9) ==
                   ((p[d]-p[a])%9 < (p[b]-p[a])%9) for a,b,c,d in disjoint):
                continue
            if extra is not None:
                fan = sorted(((p[x]-p[extra])%9,x)
                             for x in (extra-1,extra+1,8))
                if fan[1][1] != 8:
                    continue
            cells = sorted((p[a],p[a]+(p[b]-p[a])%9)
                           for a in range(9) for b in range(9) if edge(a,b) in D)
            assert len(cells) == 14
            cells += [(x+9,y+9) for x,y in cells[:2]]
            switch = set()
            for h in range(14):
                x,y = cells[h]
                k,l = cells[h+2]
                if (k-x,l-y) != (1,1):
                    continue
                corner, = {(x,y),(x,l),(k,y),(k,l)} - set(cells[h:h+3])
                a,b = (order[z%9] for z in corner)
                switch.add(edge(a,b))
            if n == 7:
                assert switch == {(0,3),(1,4),(2,5),(3,6)}
            else:
                assert (1,4) in switch and len(switch) == 3
            checks[n,extra] += 1
    assert all(checks[x] > 0 for x in ((7,None),(6,1),(6,4)))
    print("switch_checks_order_extra", sorted(checks.items()))


def rational_guards():
    # Arithmetic at bounding D, using strictness in the theorem.
    assert F(4,3) < F(116,100)**2
    assert (1325-F(7,10)*1568)**2 < 159*327
    assert F(7,10)**2 < F(1,2)
    D = F(28,25)
    assert (14*(D-1))**2 < 3
    assert 4*D*(D-1) < F(3,4)**2
    assert F(12,7)**2 < 3   # 3/(7 sqrt(3)) < 1/4
    assert 1-(D-1)/(2*D) == F(53,56)
    assert 4*F(3,4)*F(53,56)**2 > 1
    assert 8**2 < 9*3*3     # 1/(3 sqrt(3)) < sqrt(3)/8
    assert 171-7-20-20 < 7*18
    print("rational_guards_ok")


def identities():
    # Exact algebraic spot checks on rational surrogates. Here c=gamma.
    count = 0
    for n in range(1,120):
        D = 1+F(n,1000)
        z2 = D*(D-1)
        C = 1-z2/(2*D*D)
        assert D*(2*C-1) == 1
        rho2 = D*D/(2*(1+C))
        assert 2*rho2*(1-(2*C*C-1)) == z2
        assert 2*rho2*(1-(2*(2*C*C-1)**2-1)) == 4*C*C*z2
        for j in range(1,10):
            c = F(3,4)+F(j,40)
            m2 = 1-c*D*D
            assert (m2+c)-(c*D)**2 == (1+c)*m2
            assert (m2+c*D*D)-(m2+c) == c*(D*D-1)
            count += 1
    print("rational_identity_checks", count)


if __name__ == "__main__":
    census()
    pivots()
    order_check()
    rational_guards()
    identities()

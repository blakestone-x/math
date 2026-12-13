"""Exact certificates for A369303, 13 December 2026. Python 3.10+."""
from fractions import Fraction as Q
from functools import cache
from itertools import product
from collections import Counter

# In these checks d is the required last digit of each request rd.
# A counts words avoiding the forbidden pairs. B restricts to words
# ending in a forbidden first digit. prev records that bit for the prefix.
@cache
def avoid(m, size, has_d, prev=0):
    a, b = 1, int(prev)
    for _ in range(m):
        a, b = 10*a - b, size*a - has_d*b
    return a, b


def bias():
    # Rename the labels so that K = [1,k] and S = [1,s].
    # Since d and the last prefix digit may be arbitrary after renaming,
    # this covers every inclusion K <= S. A compulsory S hit also models
    # a single-d request, and we allow it even if k=s.
    cases = 0
    maximum = Q(0)
    for k in range(10):
        for s in range(k, 10):
            for d, last, forced in product(range(1, 10), range(10), [0, 1]):
                def diff(m):
                    a = avoid(m, k, d <= k, 0 < last <= k)[0]
                    b = avoid(m, s, d <= s, 0 < last <= s)[0]
                    return a if forced else a-b

                total, each_other = diff(18), diff(17)
                own = total - 9*each_other
                assert 0 <= 20*own <= 3*total
                if total:
                    maximum = max(maximum, Q(own, total))
                cases += 1
    print('Suffix-bias cases:', cases)
    print('Largest d-ending proportion:', maximum, '<= 3/20')


def bounds(old, limit):
    # D_i bounds the distance from the maximum to the i-th largest
    # request threshold. Only ranks before the singleton need extension.
    print('Old omissions at most', old)
    bound = 100*(old+1)
    error = 40*10**18 + 4*old + 5
    print('i   j(d absent)   j(d present)   upper bound for D_(i+1)')
    for i in range(1, 10):
        choices = []
        for has_d in (0, 1):
            if i == 9 and not has_d:
                continue
            rho = 1-Q(17*(10-i), 180) if has_d else Q(i, 9)
            possible = []
            for j in range(1, 50):
                p = 1-Q(avoid(j, i, has_d)[0], 10**j)
                if p > rho:
                    x = (p*(bound+10**j)+error)/(p-rho)
                    possible.append((x.numerator//x.denominator, j))
            choices.append(min(possible))
        bound = max(x for x, _ in choices)
        js = (['-'] if i == 9 else []) + [str(j) for _, j in choices]
        print(f'{i} {js[0]:>10} {js[1]:>14}       {bound}')
    assert bound + old < limit


def markers():
    for d in '123456789':
        others = '123456789'.replace(d, '')
        code = others[0]+d+d+''.join(r+d for r in others[1:])
        assert len(code) == 17 and 10**16 <= int(code) < 3*10**16
        assert all(r+d in code for r in '123456789')
    h, a, big = 5*10**30, 5*10**31, 5*10**39
    assert 9*(h+100) < a
    assert 11*(h+1) < 10**32 and 11*(big+1) < 10**41
    n = 10**34
    assert 17*n > 180*(40*10**18 + 5*a + 5)
    assert 100*n < 10**57
    assert 9*10**48 + n < 10**49
    print('All nine marker words, hole, transition and trial inequalities pass')


def short_words():
    # Independent finite check, including the boundary join.
    tests = 0
    for d in (1, 9):
        for rset in (set(), {1}, {9}, {2, 4, 9}, set(range(1, 10))):
            for prev in (0, 1, 9):
                for m in range(5):
                    words = [w for w in product(range(10), repeat=m)
                             if not any(a in rset and b == d
                                        for a,b in zip((prev,)+w, w))]
                    last = sum((w[-1] if w else prev) in rset for w in words)
                    assert avoid(m, len(rset), d in rset, prev in rset) == (len(words), last)
                    tests += 1
    print('Brute force checks of both avoidance coordinates:', tests)


def poly_mul(a, b):
    ans = [0]*(len(a)+len(b)-1)
    for i, x in enumerate(a):
        for j, y in enumerate(b):
            ans[i+j] += x*y
    return ans


def recurrence():
    # Coefficients are in decreasing order in the forward shift.
    poly = [1, -1]
    families = [(s, delta) for delta in (0, 1) for s in range(1, 9+delta)]
    for s, delta in families:
        poly = poly_mul(poly, [1, delta-10, s-10*delta])
    assert len(poly) == 36
    print('Degree 35 annihilator (descending order):')
    print(*poly)
    for s, delta in families:
        for ending_is_d in (0, 1):
            seq = []
            for length in range(1, 90):
                if length == 1:
                    seq.append(ending_is_d)
                else:
                    a, b = avoid(length-2, s, delta, delta)
                    seq.append(a-ending_is_d*b)
            cumulative = [sum(seq[:j+1]) for j in range(len(seq))]
            for values in (seq, cumulative):
                for i in range(1, len(seq)-35):
                    assert sum(c*values[i+35-j] for j,c in enumerate(poly)) == 0
    print('All 17 quadratic factors, final digit cases and partial sums pass')


def pair_features(a, b, d):
    def features(word):
        return word[-1], tuple(r for r in '123456789' if r+d in word)
    return features(a), features(b)


def carries():
    # Count adjacent leading-d prefixes by their last digit and realized
    # pair sets. Regenerate the histogram using inclusion-exclusion on A.
    tests = 0
    for d in '189':
        digit = int(d)
        for length in range(2, 6):
            start = digit*10**(length-1)
            direct = Counter(pair_features(str(x), str(x+1), d)
                             for x in range(start, start+10**(length-1)-1))
            rebuilt = Counter()
            for t in range(length-1):
                m = length-1-t
                for last in '0123456789':
                    avoid_sizes = []
                    for mask in range(512):
                        if m == 1:
                            count = int(last == d)
                        else:
                            delta = (mask >> (digit-1)) & 1
                            a, b = avoid(m-2, mask.bit_count(), delta, delta)
                            count = a - (last == d)*b
                        avoid_sizes.append(count)
                    for i in range(9):
                        for mask in range(512):
                            if not mask & (1 << i):
                                avoid_sizes[mask] -= avoid_sizes[mask | (1 << i)]
                    for missing, count in enumerate(avoid_sizes):
                        assert count >= 0
                        if not count:
                            continue
                        realized = {str(i+1) for i in range(9) if not missing & (1 << i)}
                        for c in range(9):
                            left = last+str(c)+'9'*min(2, t)
                            right = last+str(c+1)+'0'*min(2, t)
                            feat = pair_features(left, right, d)
                            key = tuple((u, tuple(sorted(realized.union(w)))) for u,w in feat)
                            rebuilt[key] += count
            assert direct == rebuilt
            tests += sum(direct.values())
    print('Adjacent-prefix pairs reconstructed from shorter strings:', tests)


def counterexamples():
    # An artificial seed consists of every positive up to 8T+889,
    # except prescribed holes. Choose the order to end in (a,b).
    for k in (5, 20, 52):
        t = 10**k
        x = 8*t + 890
        for a,b,holes,expected in [
                (8*t+870, t-20, [12,10,2,1],
                 [(9,t-12), (9,t-10), (89,x), (8,t-2), (9,t-1)]),
                (t-22, t-11, [2,1], [(89,x), (98,t-2), (9,t-1)])]:
            remaining = [t-j for j in holes]+[x]
            assert a != b and 0 < a < x and 0 < b < x
            assert a not in remaining and b not in remaining
            for req, target in expected:
                r = 10*(a%10) + int(str(b)[0])
                y = min(v for v in remaining if str(r) in str(v))
                assert (r,y) == (req,target)
                remaining.remove(y)
                a,b = b,y
            assert not remaining
    print('Exact seed-dependent clearances using 8 and 98 at k=5,20,52 pass')


if __name__ == '__main__':
    if not __debug__:
        raise RuntimeError('Run with assertions enabled')
    bias()
    bounds(0, 5*10**30)
    bounds(5*10**31, 5*10**39)
    markers()
    short_words()
    recurrence()
    carries()
    counterexamples()

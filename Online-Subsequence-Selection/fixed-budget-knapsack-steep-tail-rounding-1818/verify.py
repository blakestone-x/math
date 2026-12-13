"""Exact finite diagnostics for the rapid-tail rounding argument; no data files.

Finite atomic examples below test the algebra and filtration, not the CDF
hypotheses.  Randomization of a boundary atom makes the reoptimized mean
expenditure exact.  All arithmetic is integer or fractions.Fraction.
"""
from collections import defaultdict
from fractions import Fraction as F
from functools import lru_cache
from itertools import product
from math import factorial, prod

ZERO = F(0)
ONE = F(1)


def check_finite(n, sizes, weights, kappa, stop):
    """Sizes and budgets are in reference-threshold units."""
    ts = tuple(F(x) for x in sizes)
    probs = tuple(F(w, sum(weights)) for w in weights)

    def y0(t):
        return t if t <= 1 else ZERO

    def xi(t):
        return max(ZERO, 1-t)

    a = sum(p*y0(t) for t, p in zip(ts, probs))
    L = n*a
    h = n*sum(p for t, p in zip(ts, probs) if t <= 1)
    b2 = n*(sum(p*xi(t)**2 for t, p in zip(ts, probs))
            - sum(p*xi(t) for t, p in zip(ts, probs))**2)
    assert L > 0

    @lru_cache(None)
    def opt(k, r):
        if not k:
            return ZERO
        return sum(p*max(opt(k-1, r),
                         1+opt(k-1, r-t) if t <= r else ZERO)
                   for t, p in zip(ts, probs))

    @lru_cache(None)
    def decisions(k, r):
        # Interpolate the cumulative first moment. If infeasible, terminate
        # the central prefix before the offer, and use greedy continuation.
        gap = r/k
        result = []
        for t, p in zip(ts, probs):
            if t <= r and gap > 0:
                frac = min(ONE, gap/(p*t))
                result.append(frac)
                gap -= frac*p*t
            else:
                result.append(ZERO)
        if gap > 0:
            return None
        assert sum(p*t*u for p, t, u in zip(probs, ts, result)) == r/k
        return tuple(result)

    @lru_cache(None)
    def dval(k, r, active):
        if not k:
            return ZERO
        acts = decisions(k, r) if (active and k > stop
                and abs(r/(a*k)-1) <= F(1,2)) else None
        use = acts is not None
        if not use:
            acts = tuple(F(t <= r) for t in ts)
        return sum(p*((1-u)*dval(k-1, r, use)
                      + (u*(1+dval(k-1, r-t, use)) if u else 0))
                   for p, t, u in zip(probs, ts, acts))

    totals = defaultdict(F)
    counts = defaultdict(int)

    @lru_cache(None)
    def path_opt(tt):
        # Offline by literal subsets versus sorted prefix.
        feasible = [(mask, mask.bit_count()) for mask in range(1 << n)
                    if sum(t for i,t in enumerate(tt) if mask >> i & 1) <= L]
        count = max(k for _,k in feasible)
        total = ZERO
        prefix = 0
        for t in sorted(tt):
            if total+t > L:
                break
            total += t
            prefix += 1
        assert count == prefix
        return count

    def report(mass, tt, nd, A, C, qd, B, alts):
        counts["realizations"] += 1
        off = path_opt(tt)
        assert nd <= off <= B//1
        assert B-nd == A+C
        for key, val in (("mass",ONE),("B",B),("B2",B*B),("off",off),("D",nd)):
            totals[key] += mass*val
        # Verify arbitrary fixed planned acceptance masks, clipping infeasible
        # decisions. These exhaust every feasible realization pathwise.
        for mask, (r, no, qr, ctr, mart, cross, condvar) in enumerate(alts):
            tail = ctr+r
            delta = qr-qd
            assert B-A-no == tail+delta+mart-cross
            assert no <= off
            counts["plans"] += 1
            if no == off:
                counts["offline_paths"] += 1
            if mart:
                counts["moving"] += 1
            totals[("M",mask)] += mass*mart
            totals[("V",mask)] += mass*(mart**2-condvar)
        # Separate stochastic-stream optimal online count.
        rr = L
        cnt = 0
        for i,t in enumerate(tt):
            if t <= rr and 1+opt(n-1-i, rr-t) >= opt(n-1-i, rr):
                rr -= t
                cnt += 1
        assert cnt <= off
        totals["best"] += mass*cnt

    def walk(k, mass, tt, nd, rd, A, C, qd, B, alts, active):
        if k == 0:
            report(mass, tt, nd, A, C+rd, qd, B, alts)
            return
        d = rd/(a*k)-1
        acts = decisions(k, rd) if (active and k > stop
                and abs(d) <= F(1,2)) else None
        use = acts is not None
        price = kappa*d if use else ZERO
        if use:
            counts["prefix_nodes"] += 1
            var_y = sum(p*t*t*z for p,t,z in zip(probs, ts, acts))-(rd/k)**2
            var_dp = kappa**2*var_y/(a*(k-1))**2
            if any(0 < z < 1 for z in acts):
                counts["split_nodes"] += 1
        else:
            acts = tuple(F(t <= rd) for t in ts)
            var_dp = ZERO
        for t,p,z in zip(ts,probs,acts):
            for take, w in ((1,z),(0,1-z)):
                if not w:
                    continue
                y = t*take
                j = xi(t)-(1-t)*take
                assert y <= rd and j >= 0
                if use:
                    m = rd/k-y
                    dn = (rd-y)/(a*(k-1))-1
                    assert dn == d+m/(a*(k-1))
                    assert (a*(k-1)*dn**2-a*k*d**2 ==
                            -a*d**2 + 2*d*m+m*m/(a*(k-1)))
                    dp = kappa*dn-price
                    rel = 1-(1-price)*t
                    q = max(ZERO,rel)-rel*take
                    assert q >= 0
                    nxtprice = price+dp
                    counts["updates"] += 1
                else:
                    dp = rel = q = nxtprice = ZERO
                # Check the summed-by-parts identity incrementally by
                # absorbing -pi*Delta at the present endpoint.
                nalts = []
                for mask,(r,no,qr,ctr,mart,cross,cv) in enumerate(alts):
                    i = int(t <= r and (mask >> (k-1)) & 1)
                    yi = i*t
                    ji = xi(t)-(1-t)*i
                    if use:
                        qi = max(ZERO,rel)-rel*i
                        assert ji-j == qi-q+price*(yi-y)
                        dd = r-rd
                        newdd = dd-(yi-y)
                        qr1 = qr+qi+price*dd-nxtprice*newdd
                        assert (qi+price*(yi-y) ==
                                qr1-qr + dp*dd - dp*(yi-y))
                        nalts.append((r-yi,no+i,qr1,ctr,mart+dp*dd,
                                      cross+dp*(yi-y),cv+var_dp*dd**2))
                    else:
                        nalts.append((r-yi,no+i,qr,ctr+ji,mart,cross,cv))
                walk(k-1, mass*p*w, tt+(t,), nd+take, rd-y,
                     A+j if use else A, C if use else C+j, qd+q, B+xi(t),
                     nalts, use)
    walk(n, ONE, (), 0, L, ZERO, ZERO, ZERO, L,
         [(L,0,ZERO,ZERO,ZERO,ZERO,ZERO)]*(1 << n), True)
    assert totals['mass'] == 1
    assert totals['B'] == h and totals['B2']-h**2 == b2
    assert totals['best'] == opt(n,L)
    assert totals['D'] == dval(n,L,True)
    assert totals['D'] <= totals['best'] <= totals['off'] <= h
    for mask in range(1 << n):
        assert totals[('M',mask)] == totals[('V',mask)] == 0
    print('n',n,'atom weights',weights,'paths',counts['realizations'],
          'updates',counts['updates'],'splits',counts['split_nodes'])
    print('plans',counts['plans'],'nonzero martingale',counts['moving'],
          'offline paths',counts['offline_paths'],'zero means + brackets',1 << n)
    print('means D V P h',totals['D'],totals['best'],totals['off'],h)
    assert counts['moving'] > 0 and counts['split_nodes'] > 0


def hardy():
    tests = 0
    for word in product((0,1,2,5),repeat=8):
        a = b = partial = 0
        for x in word:
            partial += x
            a = 2*a + partial**2
            b = 2*b + x**2
        assert a <= 12*b
        tests += 1
    print('reverse dyadic energy words',tests)


def predictable_variance():
    # The Pythagorean multipliers keep the square root of the cumulative
    # conditional variance rational under every adaptive sign history.
    pairs = ((3,4,5),(4,3,5),(5,12,13),(12,5,13),(8,15,17),(15,8,17))
    leaves = 0
    for seed in range(18):
        paths = [(ONE,ONE),(-ONE,ONE)]
        for i in range(8):
            nxt = []
            for j,(m,s) in enumerate(paths):
                p,q,r = pairs[(j+j*j+seed*(i+1)+i+int(m > 0))%len(pairs)]
                x = s*p/q
                s1 = s*r/q
                assert s1*s1 == s*s+x*x
                for sign in (-1,1):
                    nxt.append((m+sign*x,s1))
            paths = nxt
        assert sum(m for m,s in paths) == 0
        assert sum(m*m-s*s for m,s in paths) == 0
        assert sum(abs(m) for m,s in paths)**2 <= 2*sum(s for m,s in paths)**2
        leaves += len(paths)
    print('nonconstant predictable-variance leaves',leaves)



def thin_cdf_moments():
    # Real-valued anchors rather than rounding n. Bounds are Taylor
    # inequalities on the whole positive half-line, then exact integration.
    anchors = 0
    for p in (1,2,3,4):
        for z in (512,1024,2048,4096):
            # F(t)=exp(-t^(-1/p)), L=z^p, rho=z/p.
            # Conditionally T=(1+Exp(1)/z)^(-p) on T<=1.
            rho = F(z,p)
            def bounds(j):
                terms = [F((-1)**r*prod(range(p*j,p*j+r)),z**r)
                         for r in range(11)]
                return sum(terms[:-1]), sum(terms)
            tl,tu = bounds(1)
            ul,uu = bounds(2)
            v1,v2 = 1-tu,1-tl
            w1,w2 = 1-2*tu+ul,1-2*tl+uu
            # a=F(s) E[T|T<=1], F(s)<2^(-z).
            fup = F(1,2**z)
            blo = rho**2*(w1-fup*v2**2)/(2*tu)
            bhi = rho**2*w2/(2*tl)
            assert F(9,10) <= blo < bhi <= F(11,10)
            assert F(9,10) <= rho*v1 < rho*v2 <= 1
            assert F(9,10) < ul/tu-fup < uu/tl < 1
            anchors += 1
    print('inverse-power CDF anchor moment brackets',anchors)
    anchors = 0
    for c in (F(1,8),F(1,4),F(1,2),F(1),F(2),F(4)):
        for logL in (512,1024,2048,4096):
            # F(t)=exp(-c log^2(1/t)), P(-log T>z | T<=1)
            # = exp(-rho*z-c*z^2). Integrate the alternating Taylor
            # bounds for exp(-c*z^2) against exp(-(rho+j)*z).
            rho = 2*c*logL
            def moment(j):
                terms = [(-c)**r*factorial(2*r) /
                         (factorial(r)*(rho+j)**(2*r+1)) for r in range(7)]
                return 1-j*sum(terms),1-j*sum(terms[:-1])
            tl,tu = moment(1)
            ul,uu = moment(2)
            fup = F(1,2**logL)  # c*logL^2 >= logL
            assert 0 < tl < tu < 1 and 0 < ul < uu < tl
            # 4c*lambda = E[T^2 | T<=1] - F(s)*E[T | T<=1]^2.
            assert F(98,100) < ul-fup*tu*tu < uu < 1
            assert (ul-fup*tu*tu)/(4*c) > 0
            anchors += 1
    print('log-quadratic CDF regret brackets',anchors)


if __name__ == '__main__':
    check_finite(4,(F(1,2),1,F(5,4),2),(1,5,1,1),F(1,4),1)
    check_finite(5,(F(3,4),1,F(3,2)),(3,5,2),F(2,7),2)
    check_finite(6,(F(1,2),1,F(4,3)),(1,7,2),F(3,8),1)
    hardy()
    predictable_variance()
    thin_cdf_moments()
    print('PASS')

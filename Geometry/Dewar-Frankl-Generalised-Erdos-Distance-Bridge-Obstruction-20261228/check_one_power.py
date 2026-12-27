"""Exact finite checks of the local estimates in one-power.md. Python 3.10+."""
from collections import Counter
from fractions import Fraction as F
from itertools import product
from math import gcd, prod
from random import Random

# The four coordinates are two p-adic split factors and two r-coordinates.
# For inert r only the identity or negation acts there. Each action here
# specifies local units, not necessarily a single global Gaussian rotation.
def local(base, exponent, unit=1):
    a = F(base**exponent*unit)
    return a, 1/a


def dual(u):
    return tuple(1/a for a in u)


def reverse(u):
    return tuple(1-a for a in u)


class Arm:
    """Exact law of x+u(y-x) on a full lift of each allowed pair x,y.

    If a multiplier has reduced local denominator c, the first e digits of
    the output are uniform on a coset modulo P**e / gcd(c,P**e), with mass
    1/c at each output when integral. This also handles changes above e.
    """
    def __init__(self, mod, mask, H, u):
        self.mod, self.u = mod, u
        self.data = []
        self.projection, self.outside = Counter(), Counter()
        for m, a in zip(mod, u):
            d, c = a.denominator, 1
            while (g := gcd(d, m)) > 1:
                c, d = c*g, d//g
            step = m//min(m, c)
            self.data.append((c, step, a.numerator*pow(d, -1, m) % m))
        self.cost = prod(c for c, _, _ in self.data)
        for point in mask:
            key = tuple(z % step for z, (_, step, _) in zip(point, self.data))
            self.projection[key] += 1
            self.outside[key] += point not in H

    def count(self, x, y):
        key = []
        for a,b,m,(c,step,unit) in zip(x,y,self.mod,self.data):
            if (b-a) % min(c,m):
                return 0, 0
            key.append((a+unit*((b-a)//c))%step)
        return self.projection[tuple(key)], self.outside[tuple(key)]


def brute_lifts(x, y, arms, mask):
    """Enumerate extra digits of the same lifted y-x across all outputs."""
    mod = arms[0].mod
    extra = tuple(max(arm.data[i][0] for arm in arms) for i in range(4))
    assert prod(extra) == prod(a.cost for a in arms)  # disjoint expansions
    count = 0
    # Compute local outputs from the rational multipliers afresh.
    columns = []
    for i, (a, b, m, top) in enumerate(zip(x, y, mod, extra)):
        values = []
        for digit in range(top):
            local_outputs = []
            for arm in arms:
                out = a + arm.u[i]*(b-a+digit*m)
                if gcd(out.denominator, m) != 1:
                    break
                local_outputs.append(out.numerator*pow(out.denominator,-1,m)%m)
            else:
                values.append(tuple(local_outputs))
        columns.append(values)
    for coords in product(*columns):
        count += all(z in mask for z in zip(*coords))
    return count


def histogram(mask, H, a, partners, stats, brute=False):
    hist = Counter()
    simultaneous = [0]*len(partners)
    events = Counter()
    for x,y in product(mask, repeat=2):
        total,out = a.count(x,y)
        stats['ordered_residue_pairs'] += 1
        hist[(x not in H,y not in H,False)] += total-out
        hist[(x not in H,y not in H,True)] += out
        if total:
            events[(x,y)] = total
        for i,b in enumerate(partners):
            assert all(s[0]==1 or t[0]==1 for s,t in zip(a.data,b.data))
            matches = total*b.count(x,y)[0]
            simultaneous[i] += matches
            if brute:
                assert matches == brute_lifts(x,y,(a,b),mask)
                stats['explicit_simultaneous_lifts'] += a.cost*b.cost
        if brute:
            assert total == brute_lifts(x,y,(a,),mask)
            stats['explicit_single_lifts'] += a.cost
    return hist, simultaneous, events


def single_check(mask, H, q, base_power, T, hist, stats):
    s, out, inside = len(mask), len(mask-H), len(H)
    upper = min(base_power,q)
    raw = sum(hist.values())
    assert raw <= s*s*min(T, upper)
    assert hist[False,False,False] <= inside**2
    for i in range(3):
        assert hist[tuple(i==j for j in range(3))] <= inside*out
    for i in (1,2):
        joint = sum(v for pattern,v in hist.items() if pattern[0] and pattern[i])
        assert joint <= min(out*out*upper, out*s*T)
    endpoints = sum(v for pattern,v in hist.items() if pattern[1] and pattern[2])
    assert endpoints <= min(s*out*upper, out*out*T)
    assert raw-hist[False,False,False] <= 3*s*out*upper
    stats['one_change_histograms'] += 1
    stats['nonempty_outlier_patterns'] += sum(bool(v) for v in hist.values())


def masks(p,k,r,rand):
    m = p**k
    zero = (0,0,0,0)
    # One-dimensional subgroups and a cross exposing reverse losses.
    H = {(i*m//p, i*m//p, 0,0) for i in range(p)}
    extras = {(0,0,1,0), (1,0,0,1), (0,0,0,1)}
    yield H | extras, H
    H = {(0,0,i,0) for i in range(r)}
    yield (H-{zero}) | {(m//p,0,0,0), (0,m//p,0,0)}, H
    H = {(0,0,i,i) for i in range(r)}
    yield H | {(m//p,0,i,i) for i in range(min(3,r))}, H
    axes = {tuple(j if i==t else 0 for i in range(4))
            for t in range(4) for j in (range(r) if t>=2 else range(0,m,m//p))}
    yield axes, {zero}
    yield {(rand.randrange(m), rand.randrange(m), rand.randrange(r), rand.randrange(r))
           for _ in range(19)} | {zero}, {zero}
    # Correlated masks with nontrivial high-digit coincidences.
    bundle = {tuple(rand.randrange(3)*(m//p) if j<2 else rand.randrange(3)
                    for j in range(4)) for _ in range(42)}
    yield bundle, {zero}


def determinant_factor(u,v,p,k,r):
    """Right side of (9), keeping contraction losses at finite precision."""
    total = F(1)
    for c,d,b,e in zip(u,v,(p,p,r,r),(k,k,1,1)):
        delta = c-d
        numerator, denominator = delta.numerator, delta.denominator
        while denominator % b == 0:
            denominator //= b
            total /= b
        total *= gcd(numerator,b**e)
    return total


def discrepancy(mask, actions, p,k,r, stats):
    """Check the mass outside each discrepancy in (8) and AP (5)."""
    s2 = len(mask)**2
    l = min(p,r)
    dsets = {}
    generic = set()
    mod = (p**k,p**k,r,r)
    pairs = list(product(mask, repeat=2))
    for x,y in pairs:
        z = tuple((2*a-b)%m for a,b,m in zip(x,y,mod))
        if z in mask:
            generic.add((x,y))
    for a in actions:
        partner = {x: (x[2:] if a==p else x[:2]) for x in mask}
        fibers = Counter(partner.values())
        cond = {(x,y) for x,y in pairs
                if fibers[partner[y]]**2 >= l*fibers[partner[x]]**2}
        rev = {(y,x) for x,y in cond}
        assert not (rev & cond)
        for event in (cond,rev):
            assert len(event & generic)**4*l <= (2*s2)**4
            stats['generic_discrepancy_checks'] += 1
        dsets[a] = cond
        arms = actions[a]
        assert sum(arms[0][1].values()) == sum(arms[1][1].values())
        for arm,weights in arms:
            missed = sum(v for xy,v in weights.items() if xy not in cond)
            assert missed**2*l <= (s2*arm.cost)**2
            stats['nonzero_retained_discrepancy'] += bool(cond & weights.keys())
    if len(actions)!=2:
        return
    a = actions[p][0][0].cost
    b = actions[r][0][0].cost
    if not (b == r and a**8*l>=r**16 and a**8<=l*r**16):
        return
    h = gcd(actions[r][0][0].u[0].numerator-1,p**k)
    if not (r**8*l>=h**16 and r**8<=l*h**16):
        return
    assert a==h**4
    # For each active prime the discrepancy selects the input order.
    # Opposite rotations use disjoint expanding coordinates conditional
    # on the two base residues. Thus we can count the union exactly.
    scale = a*a*b*b
    union = first = second = 0
    for x,y in pairs:
        selected = []
        for prime,arms in actions.items():
            cond = dsets[prime]
            xy = (x,y) if (x,y) in cond else (y,x)
            if xy in cond:
                selected.extend((weights[xy],arm.cost) for arm,weights in arms)
        union += scale-prod((q-c) for c,q in selected)*(scale//prod(q for _,q in selected))
        first += sum(c*(scale//q) for c,q in selected)
        second += sum(c*d*(scale//(q*t))
                      for idx,(c,q) in enumerate(selected)
                      for d,t in selected[idx+1:])
    assert 0 <= union <= scale*len(set.union(*dsets.values()) |
                                  {(y,x) for grp in dsets.values() for x,y in grp})
    assert first-second <= union <= first
    full = sum(sum(weights.values())*(scale//arm.cost)
               for arms in actions.values() for arm,weights in arms)
    assert 0 <= 2*full-first and (2*full-first)**2*l <= (8*s2*scale)**2
    assert second**8*l**7 <= (28*s2*scale)**8
    stats['double_window_cases'] += 1
    stats['nonempty_double_window_union'] += union > 0


def run_case(p,k,r,j,h,i,mask,H,stats,brute=False):
    m = p**k
    mod = (m,m,r,r)
    s2 = len(mask)**2
    units = (F(1),F(1))
    u = local(p,j,2) + units
    v = (F(1+p**h), F(1,1+p**h)) + local(r,i,2)
    at_p = Arm(mod,mask,H,u)
    at_r = Arm(mod,mask,H,v)
    p_inv = Arm(mod,mask,H,dual(u))
    r_inv = Arm(mod,mask,H,dual(v))
    tp, tr = r*r, p**(2*h)
    assert at_p.cost == p**j and at_r.cost == r**i
    assert sum((a*p**h)%m==0 for a in range(m))**2 == tr
    actions = {p:[]}
    for sign,arm in enumerate((at_p,p_inv)):
        partners = [(at_p,p_inv)[1-sign]]
        if r % 4 == 1:
            for w in (v,dual(v)):
                partners.extend([Arm(mod,mask,H,w),Arm(mod,mask,H,reverse(w))])
        hist,hits,events = histogram(mask,H,arm,partners,stats,brute)
        single_check(mask,H,p**j,m,tp,hist,stats)
        actions[p].append((arm,events))
        for b,hits_ab in zip(partners,hits):
            factor = determinant_factor(arm.u,b.u,p,k,r)
            assert hits_ab <= factor*s2*arm.cost*b.cost
            stats['truncated_determinants'] += 1
        assert hits[0] <= s2*tp
        stats['opposite_changes_at_p'] += 1
        if r%4 != 1:
            continue
        for forward,back in zip(hits[1::2],hits[2::2]):
            assert forward <= s2
            stats['distinct_changes_same_pin'] += 1
            if j>h:
                assert back <= s2*p**h*r
                stats['reversed_segment_j_gt_h'] += 1
                stats['nonzero_reversed_j_gt_h'] += back > 0
                if j==4*h:
                    stats['j_equals_4h'] += 1
            if back>s2:
                stats['examples_excluding_the_unit_contraction_shortcut'] += 1
    if r%4 == 1:
        actions[r] = []
        for a,b in ((at_r,r_inv),(r_inv,at_r)):
            hist,hits,events = histogram(mask,H,a,[b],stats,brute)
            single_check(mask,H,r**i,r,tr,hist,stats)
            actions[r].append((a,events))
            factor = determinant_factor(a.u,b.u,p,k,r)
            assert hits[0] <= factor*s2*a.cost*b.cost
            stats['truncated_determinants'] += 1
            assert hits[0] <= s2*tr
            stats['opposite_changes_at_r'] += 1
            stats['partial_partner_singularity'] += 0<h<k
    discrepancy(mask,actions,p,k,r,stats)
    stats['masks'] += 1


def main():
    rand = Random(65383)
    stats = Counter()
    for p,k,r,j,h,i in [(5,1,3,1,1,1), (5,2,7,1,1,1), (5,2,3,3,2,1),
                        (5,1,13,1,1,1),(5,2,13,2,1,1),(13,2,5,1,2,1),
                        (5,3,13,4,1,1),(5,4,13,4,1,1),(5,4,13,3,2,2),
                        (5,7,13,8,2,1),(13,4,5,4,1,1),(5,5,29,4,1,1)]:
        for idx,(mask,H) in enumerate(masks(p,k,r,rand)):
            brute = idx==0 and p**j<=125 and r**i<=29
            run_case(p,k,r,j,h,i,mask,H,stats,brute)
    # Simultaneous windows with j=4h, including k=h and partial h<k.
    for p,r,h in [(13,173,1),(5,617,2)]:
        for k in (h,4*h,4*h+1):
            m = p**k
            H = {(i*m//p,0,0,0) for i in range(p)}
            S = H | {(0,0,j,0) for j in range(1,33)}
            S |= {(0,i*m//p,0,0) for i in range(p)}
            S |= {(0,0,0,j) for j in range(1,18)}
            run_case(p,k,r,4*h,h,1,S,H,stats)
            if (p,k,r)==(13,1,173):
                # This is a finite local example, with the two outputs
                # formed from opposite orders of the same base segment.
                mod = (m,m,r,r)
                u = local(p,4,2)+(F(1),F(1))
                v = (F(14),F(1,14))+local(r,1,2)
                a = Arm(mod,S,H,u)
                b = Arm(mod,S,H,reverse(v))
                hits = sum(a.count(x,y)[0]*b.count(x,y)[0] for x,y in product(S,repeat=2))
                raw = F(hits,len(S)**2*a.cost*b.cost)
                naive = F(1,a.cost*b.cost)
                corrected = determinant_factor(u,reverse(v),p,k,r)
                assert naive < raw <= corrected == F(1,p**3)
                print('Reversed example at 13 and 173, old bound < actual <= (9)')
                print(naive, '<', raw, '<=', corrected)
    assert stats['examples_excluding_the_unit_contraction_shortcut'] > 0
    assert stats['nonempty_double_window_union'] > 0
    for key, value in sorted(stats.items()):
        print(key,value)
    print('Exact finite checks passed.')


if __name__=='__main__':
    assert __debug__
    main()

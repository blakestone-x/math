"""Exact small-game checks of exact.md, using only the standard library.

The optimization is over the full four-label game.  A dual test score is
maximized, not a numerical approximation to total variation.  An explicit
primal policy then attains the matching total variation for b >= 2.
"""
from collections import Counter, defaultdict
from fractions import Fraction as F
from functools import lru_cache
from itertools import combinations, product

G = range(4)
A = range(3)


def words(n):
    return product(G, repeat=n)


def target(k, b):
    """One point for each choice of the first k symbols and entire tail."""
    V = set()
    rare = set()
    for prefix in words(k):
        for t in words(b):
            s = int(3 in t)
            z = prefix + ((s - sum(prefix)) % 4,) + t
            V.add(z)
            if not s:
                rare.add(z)
    assert len(V) == 4**(k+b) and len(rare) == 4**k * 3**b
    return V, rare


def check_projections(k, b, V, rare):
    m = k+b+1
    for positions in combinations(range(m), k):
        c = Counter(tuple(z[i] for i in positions) for z in V)
        assert len(c) == 4**k and set(c.values()) == {4**b}
    # Check actual prefix projections of the entire support, not just F.
    for h in range(k+1, m+1):
        prefixes = {z[:h] for z in V}
        restricted = {z[:h] for z in rare}
        for i in range(h):
            choices = Counter(z[:i]+z[i+1:] for z in prefixes)
            assert max(choices[z[:i]+z[i+1:]] for z in restricted) <= 3


def game_score(n, budget, V, rare):
    """Exact optimal expected score with payoff (4 on F, 3 on V-F, 0 outside V).

    Values are integers scaled by 4**number_of_unassigned_edges. At a
    decision, choosing f free labels and sampling c random labels changes
    the scale by 4**(f+c), of which 4**c cancels the chance denominator.
    """
    full = (1 << n)-1
    m = n-1

    @lru_cache(None)
    def actions(S, last):
        remaining = full ^ S
        a = remaining
        out = []
        while a:
            T = S | a
            free = tuple(i for i in range(m) if S >> i & 1 and a >> (i+1) & 1)
            cuts = tuple(i for i in range(m) if a >> i & 1 and T >> (i+1) & 1)
            out.append((T,free,cuts))
            a = 0 if last else ((a-1) & remaining)
        return out

    @lru_cache(None)
    def best(S, z, left):
        if S == full:
            assert -1 not in z
            return 4 if z in rare else 3 if z in V else 0
        assert left > 0
        value = 0
        y = list(z)
        for T,free,cuts in actions(S,left==1):
            # Choose the whole batch and all its free values before any draws.
            for decision in words(len(free)):
                for i,c in zip(free,decision):
                    y[i] = c
                subtotal = 0
                for draw in words(len(cuts)):
                    for i,c in zip(cuts,draw):
                        y[i] = c
                    subtotal += best(T,tuple(y),left-1)
                value = max(value, subtotal * 4**len(free))
            for i in free+cuts:
                y[i] = -1
        return value

    score = F(best(0,(-1,)*m,budget),4**m)
    count = best.cache_info().currsize
    best.cache_clear()
    actions.cache_clear()
    return score,count


def cut_pair():
    """Assign pairs by the two prescriptions for the seven allowed outcomes."""
    law = defaultdict(F)
    for draw in G:
        if draw == 3:
            for nxt in G:
                law[draw,nxt] += F(4,7) / 16
        else:
            law[draw,3] += F(4,7) / 4
        law[3,draw] += F(3,7) / 4
    assert len(law) == 7 and set(law.values()) == {F(1,7)}
    return law


def suffix_laws(b):
    """First tail link is a cut in the S=0 branch. S=1 uses either cut."""
    assert b >= 2
    zero = {(x,)+t:F(1,4*3**(b-1)) for x in G for t in product(A,repeat=b-1)}
    one = defaultdict(F)
    restricted = cut_pair()
    for t in words(b-2):
        # Exact marginal of positions 3 through b under conditioning on S=1.
        count = 16 if 3 in t else 7
        w = F(count,4**b-3**b)
        if 3 in t:
            for pair in words(2):
                one[pair+t] += w/16
        else:
            for pair,p in restricted.items():
                one[pair+t] += w*p
    assert sum(one.values()) == sum(zero.values()) == 1
    assert all((3 in t and one[t]==F(1,4**b-3**b)) or
               (3 not in t and t not in one) for t in words(b))
    assert sum(abs(zero.get(t,0) - (0 if 3 in t else F(1,3**b)))
               for t in words(b))/2 == F(1,4)
    return zero,one


def primal(k,b,V,rare):
    # Each first-k prefix is obtained from k simultaneous uniform cuts.
    law = defaultdict(F)
    a = F(3,4)**b
    zero,one = suffix_laws(b)
    for prefix in words(k):
        for s,w,tail in ((0,a,zero),(1,1-a,one)):
            start = prefix + ((s-sum(prefix))%4,)
            for t,p in tail.items():
                law[start+t] += w*p/4**k
    assert sum(law.values()) == 1
    out = sum(p for z,p in law.items() if z not in V)
    assert sum(p for z,p in law.items() if z in rare) == 3*out
    tv = sum(abs(law.get(z,0) - (F(1,len(V)) if z in V else 0))
             for z in V.union(law))/2
    assert tv == out == a/4
    return tv


def main():
    cut_pair()
    for b in range(2,7):
        suffix_laws(b)
    print('Seven-pair mixture and conditional tail laws checked through b=6.')
    games = states = projections = 0
    for n in range(3,9):
        for k in range(1,n-1):
            b = n-k-2
            V,rare = target(k,b)
            check_projections(k,b,V,rare)
            projections += 1
            if b >= 2:
                tv = primal(k,b,V,rare)
            if n > 7:
                continue
            r = n-k-1
            score,size = game_score(n,r,V,rare)
            games += 1
            states += size
            assert score <= 3
            ideal = 3+F(len(rare),len(V))
            cert = (ideal-score)/4
            assert cert >= F(3,4)**b/4
            if b >= 2:
                assert tv == cert
                print('Full adaptive game and attaining policy:', 'n',n,'k',k,'r',r,'TV',tv)
            if b == 0:
                # All wires are uniform cuts and F=V in this case.
                assert cert == 1 - F(len(V),4**(n-1)) == F(3,4)
    print('Marginals and all single-omission prefixes:',projections,'cases.')
    print('Exact four-label adaptive games:',games,'cases,',states,'DP states.')


if __name__ == '__main__':
    main()

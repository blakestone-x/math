"""Exhaustive classification of small budgets and exact piecewise powers."""
from fractions import Fraction as Q
from itertools import combinations_with_replacement as sorted_lists, combinations, product
from collections import Counter

if not __debug__:
    raise RuntimeError("Enable assertions")


def classify(m,n,a,b,c):
    modes = [m,n,a,b,c]
    def weight(x):
        return sum(min(modes[i],modes[j]) for i,j in combinations(range(5),2)
                   if x[i]!=x[j])
    scores = {(0,1)+p:weight((0,1)+p) for p in product((0,1),repeat=3)}
    cap = max(scores.values())
    assert cap==sum(sum(z>=k for z in modes)**2//4 for k in range(1,n+c+1))
    opt = [p for p in scores if scores[p]==cap]
    alternate = any(sum(x!=y for x,y in zip(u,v))==1
                    for u,v in combinations(opt,2))
    assert alternate==(m==n or a<=m)
    spare = False
    for p in opt:
        singleton = 1 if sum(p)==2 else 0
        i, = (i for i in range(2,5) if p[i]==singleton)
        if modes[1-singleton] >= modes[singleton]+modes[i]:
            spare = True
    assert spare==(a<=m and n>=m+(b if c<=m else c))
    assert not spare or alternate
    return "spare" if spare else "crowded" if alternate else "forced"

def lines(spare):
    base = (Q(6,13),Q(0))
    split = (Q(1,5),Q(1,5))
    cap = (Q(1,2),Q(0))
    extra = [(Q(13,28),Q(0)),(Q(29,85),Q(9,85)),(Q(59,135),Q(1,45))]
    breaks = {Q(0)}
    for (a,b),(c,d) in combinations([base,split,cap]+extra,2):
        if b!=d and (c-a)/(b-d)>0:
            breaks.add((c-a)/(b-d))
    grid = sorted(breaks)+[max(breaks)+1]
    segments = []
    for l,h in zip(grid,grid[1:]):
        mid = (l+h)/2
        def val(row):
            return row[0]+mid*row[1]
        # Exponents reverse the min/max operations because delta < 1.
        candidates = [base,split]
        if spare:
            candidates.append(min(extra,key=val))
        piece = min(cap,max(candidates,key=val),key=val)
        if not segments or segments[-1][1]!=piece:
            segments.append((l,piece))
    assert segments[-1][1]==cap
    return segments


if __name__=="__main__":
    entries = range(1,13)
    data = Counter(classify(*leads,*probes) for leads in sorted_lists(entries,2)
                   for probes in sorted_lists(entries,3))
    print("sorted budgets",sum(data.values()),sorted(data.items()))
    for spare in (False,True):
        s = lines(spare)
        assert [x for x,p in s]==([0,Q(133,117),Q(55,48),Q(103,84),Q(37,28),Q(3,2)]
                              if spare else [0,Q(17,13),Q(3,2)])
        print("spare:",spare," / gamma start, intercept, slope")
        for x,p in s:
            print(x,*p)

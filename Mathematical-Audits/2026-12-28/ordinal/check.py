"""Exact regressions for ordinal prediction. Standard Python 3."""
from bisect import bisect_right
from fractions import Fraction as Q
from itertools import product
from math import comb


def lower():
    N = 400
    for e, a, wanted in [(Q(1, 100), Q(504, 1000), 495),
                          (Q(0), Q(499, 1000), 500)]:
        m = N*(a-e)//(1-e)
        R = e + (1-e)*Q(sum(comb(N, k)*min(m, k) for k in range(N+1)),
                         N*2**N)
        assert m == 199 and R < a-Q(3, N)
        assert 1 - 2*(a-e)/(1-e) == Q(1, wanted)
        print("supplement", e, "risk", float(R), "floor", a-Q(3, N))


def greedy(s, target):
    i = j = s.index(max(s))
    total = s[i]
    while total < target:
        if j+1 == len(s) or (i and s[i-1] > s[j+1]):
            i -= 1
            total += s[i]
        else:
            j += 1
            total += s[j]
    return i, j


def bottleneck(s, anchor):
    sums = [0]
    for x in s:
        sums.append(sums[-1]+x)
    mass = {(i,j): sums[j+1]-sums[i] for i in range(anchor+1)
            for j in range(anchor,len(s))}
    A = [0]*len(s)
    for (i,j), w in mass.items():
        A[j-i] = max(A[j-i], w)
    D = {(anchor, anchor): Q(1)}
    for i,j in sorted(mass, key=lambda p:p[1]-p[0]):
        if i == j:
            continue
        values = []
        for prev in [(i+1,j), (i,j-1)]:
            if prev in D:
                w = mass[prev]
                cost = Q(1) if w == mass[i,j] else Q(j-i, bisect_right(A,w))
                values.append(max(D[prev], cost))
        D[i,j] = min(values)
    return D[0,len(s)-1]


def exhaustive(s, anchor):
    # Integer masses reduce the entire continuum to integer targets.
    targets = range(s[anchor]+1, sum(s)+1)
    opt = [min(j-i for i in range(anchor+1)
               for j in range(anchor,len(s)) if sum(s[i:j+1])>=t)
           for t in targets]

    def chains(i,j,totals):
        totals = totals+[sum(s[i:j+1])]
        if i==0 and j==len(s)-1:
            yield max((Q(next(k for k,v in enumerate(totals) if v>=t), w)
                       for t,w in zip(targets,opt)),default=Q(1))
        if i:
            yield from chains(i-1,j,totals)
        if j+1<len(s):
            yield from chains(i,j+1,totals)
    return min(chains(anchor,anchor,[]))


def widths():
    count = 0
    for k in range(1,7):
        for s in product(range(3),repeat=k):
            for anchor in range(k):
                if s[anchor] != max(s) or not s[anchor]:
                    continue
                assert bottleneck(s, anchor) == exhaustive(s,anchor) <= 2
                count += 1
    for m in range(1,101):
        s = [2]*m+[4*m+4,1,2*m+2]
        assert sum(s)==8*m+7
        assert greedy(s,6*m+7)==(0,m+2)
        assert sum(s[m:])==6*m+7 and sum(s[:-1])<6*m+7
        assert 1<bottleneck(s,m)<=2
    print("width cases",count,"and 100 greedy witnesses")


def slide(s,t):
    # One-based endpoints, in raw mass units.
    mode = 1+s.index(max(s))
    p = [0]
    for w in s:
        p.append(p[-1]+w)
    left = 1
    width = len(s)
    result = None
    for right in range(mode,len(s)+1):
        while left<=mode and p[right]-p[left-1]>=t:
            if right-left < width:
                width = right-left
                result = left,right
            left += 1
    return result


def hits(interval,y):
    return interval[0]<=y<=interval[1]


def coverage():
    s = [5,20,50,20,5]
    grid = [50,70,74,80,95,100]
    chain = [slide(s,t) for t in grid]
    assert chain == [(3,3),(2,3),(1,3),(2,4),(1,4),(1,5)]
    assert set(chain)=={slide(s,t) for t in range(1,101)}
    for N,h in [(10,1),(100,10),(1000,100),(2,1),(20,10)]:
        labels = [1]*h+[4]*h+[3]*(N-2*h)
        counts = [sum(hits(C,y) for y in labels) for C in chain]
        good = 0
        for y in labels:
            pred = next(C for C,k in zip(chain,counts)
                        if k-hits(C,y)>=N-h)
            good += hits(pred,y)
        assert good==N-2*h
        print("N",N,"target",Q(N-h,N),"coverage",Q(good,N))
    for m in (2,10,100):
        # Scale by 200m, so a=2 raw mass units.
        scores = [[2, b, 200*m-4-2*b, b, 2]
                  for b in (25*m+4*j for j in range(1,m+1))]
        grid = sorted([200*m-2-row[1] for row in scores]+[200*m])
        total = 0
        for row in scores:
            threshold = next(t for t in grid if hits(slide(row,t),1))
            total += sum(hits(slide(other,threshold),1) for other in scores)
        assert total == m
        print("iid m",m,"target 1/2 coverage",Q(total,m*m))
    a,b = Q(0), Q(1)
    for _ in range(100):
        t = (a+b)/2
        if hits(slide([6,4],10*t), 2):
            a=t
        else:
            b=t
        assert b<=Q(1,2)
    assert Q(10,12)+4*Q(1,2**7)<Q(9,10)
    assert Q(9,11)<Q(9,10)<Q(10,11) and 10<12*Q(9,10)<11


if __name__ == "__main__":
    if not __debug__:
        raise RuntimeError("Run without -O")
    lower()
    widths()
    coverage()
    print("PASS")

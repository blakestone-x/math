from collections import Counter
from itertools import combinations
from math import comb

FIXTURES = [[0,5,10,15,2,7,12,17,4,9,14,1,6,11,16,3,8,13],[0,19,11,4,23,15,8,1,18,12,5,22,16,9,3,20,14,6,24,10,17,2,21,13,7],[0,7,14,3,10,17,6,13,2,9,16,5,12,1,8,15,4,11],[0,8,16,3,11,19,6,14,1,9,17,4,12,20,7,15,2,10,18,5,13],[0,5,10,15,2,7,12,17,4,9,14,1,6,11,16,3,8,13],[0,9,18,4,13,22,8,17,3,12,21,7,16,2,11,20,6,15,1,10,19,5,14]]

def formula(m, d1, d2, d3):
    n = m + 1
    a = 2*(n-6)*(d1==5) + 2*(n-5)*(d2==4) + (n-4)*(d3==3)
    b = (n-7)*(d1==6) + (n-6)*(d2==5) + (n-4)*(d3==3) + (n-5)*(d3==4)
    bins = {comb(m-1,3): 2*n-2, comb(m-2,2): 4*n-6,
            m-2: a, m-3: 6*n-12-a, 2: b,
            1: 8*n-20-a-2*b, 0: m*n-20*n+40+a+b}
    gaps = m-20+2*(d1==5)+(d1==6)+2*(d2==4)+(d2==5)+2*(d3==3)+(d3==4)
    assert all(v>=0 for v in bins.values()) and sum(bins.values()) == m*n
    return +Counter(bins), gaps

def check(pos, k):
    m = len(pos)
    n = m+1
    # pos is indexed by decreasing old value, m-i.
    assert sorted(pos) == list(range(m))
    def cyc(a, b):
        d = abs(a-b)
        return min(d,m-d)
    if any(cyc(pos[i],pos[j])+j-i < k+2 for i,j in combinations(range(m),2)):
        return
    old = [0]*m
    for i,p in enumerate(pos):
        old[p] = m-i
    diag = 2*sum((n-h)*comb(m-i-h,k-i-h)**2
                 for i in range(k) for h in range(1,k-i+1))
    hist, pair, free = Counter(), 0, 0
    for g in range(m):
        child = old[:g+1]+[n]+old[g+1:]
        p = g+1
        arcs = []
        for i in range(k):
            s = child.index(m-i)
            forward = (s-p)%n
            h = min(forward,n-forward)
            if h <= k-i:
                start = p if forward == h else s
                arc = {(start+j)%n for j in range(h)}
                arcs.append((comb(m-i-h,k-i-h),arc))
        pair += sum(2*x*y*(n-len(a|b)) for (x,a),(y,b) in combinations(arcs,2))
        ok = True
        for e in range(n):
            start = (e+1)%n
            word = child[start:]+child[:start]
            loss = 0
            for i in range(k):
                h = abs(word.index(n)-word.index(m-i))
                if h+i <= k:
                    loss += comb(m-i-h,k-i-h)
            ok &= loss == 0
            hist[loss] += 1
        free += ok
    assert sum(a*a*b for a,b in hist.items()) == diag+pair
    if k==4:
        assert (hist,free)==formula(m,*[cyc(pos[0],pos[j]) for j in (1,2,3)])
    return sorted(hist.items()),free,diag+pair

def literal(pos):
    m = len(pos)
    n = m+1
    old = [0]*m
    out = Counter()
    for i,p in enumerate(pos):
        old[p] = m-i
    deletions = list(combinations(range(1,n+1),4))
    for g in range(m):
        child = old[:g+1]+[n]+old[g+1:]
        for cut in range(n):
            word = child[cut:]+child[:cut]
            p = [0]*(n+1)
            for i,v in enumerate(word):
                p[v]=i
            patterns=set()
            for gone in deletions:
                g0,g1,g2,g3=gone
                u0,u1,u2,u3 = p[g0],p[g1],p[g2],p[g3]
                inverse = tuple(u-(u0<u)-(u1<u)-(u2<u)-(u3<u)
                                for v,u in enumerate(p) if v and v not in gone)
                patterns.add(inverse)
            out[len(deletions)-len(patterns)] += 1
    return sorted(out.items())

for j,p in enumerate(FIXTURES):
    hist, free, squares = check(p,4)
    print(j,len(p),hist,free,squares)
for j in (0,2):
    assert literal(FIXTURES[j]) == check(FIXTURES[j],4)[0]
print("literal deletion subsets", 2*18*19*comb(19,4))
p5 = [(7*i)%25 for i in range(25)]
assert check(p5,5)
print("order five second-moment control: PASS")

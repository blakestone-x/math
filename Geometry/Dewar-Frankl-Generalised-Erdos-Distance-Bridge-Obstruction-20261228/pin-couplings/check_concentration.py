"""Finite checks for concentration.md. Python 3.10+ with no dependencies.

All class masses and order identities use integer counts or rational arithmetic.
The log-weighted totals are diagnostics. None of these tests certify the
asymptotic moment estimate or the sparse pin theorem.
"""
from collections import Counter
from fractions import Fraction
from itertools import product
from math import exp, log, prod

XI = Fraction(1, 8)
B = Fraction(3, 4)   # A = 2
LAM = (1-B)/2


def order(z,p):
    assert z
    j = 0
    while z%p == 0:
        z //= p
        j += 1
    return j


def digit(z,p):
    return z//p**order(z,p) % p


def cylinder_predictions():
    events = successes = 0
    for p in (5,13,17):
        points = list(range(3*p)) + [p**2*b for b in range(1,5)]
        assert len(points) == len(set(points))
        n = len(points)
        for i in (1,2,3):
            labels = {x%p**i for x in points}
            for a in labels:
                C = [x for x in points if x%p**i == a]
                r = Fraction(len(C),n)
                count = 0
                for x in points:
                    if x in C:
                        continue
                    lam = digit(C[0]-x,p)
                    assert 0 < lam < p
                    for y in C:
                        assert order(y-x,p)<i and digit(y-x,p)==lam
                        count += 1
                assert Fraction(count,n*n) == r*(1-r)
                if XI <= r <= 1-XI:
                    assert r*(1-r) >= XI/2
                events += 1
                successes += count
    print("pin-dependent singleton predictions",events,"cylinders,",successes,"ordered witnesses")


def chain_without_concentration():
    # tau = 1/4, xi = 2 tau^2. One heavy branch at level 1 and none
    # at level 2 satisfies the path criterion, but the level-1 mass 1/2
    # yields a cylinder prediction. This is only a logical comparison.
    p = 13
    points = list(range(1,p)) + [p*b for b in range(p-1)]
    tau = Fraction(1,4)
    assert 2*tau*tau == XI
    counts = [Counter(x%(p**i) for x in points) for i in range(3)]
    large = [sum(c >= tau*len(points) for c in row.values()) for row in counts]
    assert large == [1,1,0]
    r = Fraction(counts[1][0],len(points))
    assert XI < r == Fraction(1,2) < 1-XI
    print("path without a mass gap",large,"intermediate cylinder mass",r)


def level_tables(P,p,H):
    n = len(P)
    counts = [Counter(x % p**i for x in P) for i in range(H+1)]
    rich = [set()]
    for i in range(1,H+1):
        rich.append({r for r,c in counts[i].items() if
                     c**B.denominator * p**(B.numerator*i) >= n**B.denominator})
    return counts,rich


def aggregate():
    # Realize correlated labels by CRT on a single integer. Prime 13
    # has a deep common class, with both upward and downward jumps.
    levels = {13:5,17:4,29:4,37:4}
    moduli = {p:p**k for p,k in levels.items()}
    Q = prod(moduli.values())
    units = {p:(Q//q)*pow(Q//q,-1,q) for p,q in moduli.items()}
    P = []
    for a,b in product(range(14),range(10)):
        i = 10*a+b
        residues = {
            13:(a*13**2 if a<13 else 1) + 13**4*b,
            17:a+17**3*b,
            29:(a+2*b)%10+29**2*i,
            37:(a+3*b)%21+37**2*i,
        }
        x = sum(units[p]*r for p,r in residues.items()) % Q
        assert all(x%moduli[p]==r for p,r in residues.items())
        P.append(x)
    n = len(P)
    assert n==len(set(P))
    low = high = mismatch = total_bound = 0
    depths = {}
    for p,H in levels.items():
        counts,rich = level_tables(P,p,H)
        assert max(counts[-1].values())==1
        assert all(not XI*n <= c <= (1-XI)*n for row in counts for c in row.values())
        d = max(i for i,row in enumerate(counts) if max(row.values())>(1-XI)*n)
        depths[p] = d
        assert max(counts[d+1].values()) < XI*n
        distinct = n*(n-1)
        D = [Fraction(sum(c*(c-1) for c in row.values()),distinct) for row in counts]
        jumps = Counter(order(y-x,p) for x,y in product(P,repeat=2) if x!=y)
        assert max(jumps)<H
        fail = Fraction(distinct-jumps[d],distinct)
        assert fail == 1-D[d]+D[d+1] <= 3*XI*n/(n-1)
        down = sum(1-D[i] for i in range(1,d+1))
        up = sum(D[d+1:])
        assert down <= 2*XI*d*n/(n-1)
        assert down+up == Fraction(sum(c*abs(j-d) for j,c in jumps.items()),distinct)
        if p==13:
            assert up>0 and down>0
        bound = 2*XI*d*n/(n-1)
        for i in range(d+1,H+1):
            row = counts[i]
            mass = Fraction(sum(row[r] for r in rich[i]),n)
            a = Fraction(sum(c*c for r,c in row.items() if r in rich[i]),n*n)
            b = Fraction(sum(c*c for r,c in row.items() if r not in rich[i]),n*n)
            assert a<=XI*mass
            assert b**B.denominator * p**(i*B.numerator) <= 1
            assert D[i] <= a+b
            bound += XI*mass+float(b)
        low += log(p)*float(down)
        high += log(p)*float(up)
        mismatch += log(p)*float(fail)
        total_bound += log(p)*float(bound)
    assert depths=={13:2,17:0,29:0,37:0}
    assert mismatch < low+high < total_bound
    print("depths",depths,"points",n)
    print("weighted mismatch %.6f, downward %.6f, upward %.6f, absolute %.6f" %
          (mismatch,low,high,low+high))


def positive_moments():
    # Exact complete modulus. The allowed residues have cross-prime dependence.
    levels = {5:2,13:2,17:1}
    Q = prod(p**k for p,k in levels.items())
    P = [x for x in range(Q) if x%25 in {0,1,2,3,4,5,10,15}
         and x%169 in {0,1,2,13,14,15,27,28} and x%17<(8 if x%5==0 else 5)]
    assert len(P)==416
    n = len(P)
    ind = Counter({0:1})
    tables = {}
    W = log_bound = 0
    prod_mgf = 1
    skipped = False
    for p,H in levels.items():
        counts,rich = level_tables(P,p,H)
        q = p**H
        summands = []
        mgf = 0
        for x in range(q):
            hits = [i for i in range(1,H+1) if x%p**i in rich[i]]
            if hits and hits[0]>1:
                skipped = True
            assert len(hits)<=max(hits,default=0)
            summands.append(round(100*log(p))*len(hits))
            mgf += p**float(LAM*len(hits))
        tables[p] = summands
        prod_mgf *= mgf/q
        for i in range(1,H+1):
            mass = Fraction(sum(counts[i][r] for r in rich[i]),n)
            uniform = Fraction(len(rich[i]),p**i)
            assert uniform**B.denominator * p**((B.denominator-B.numerator)*i) <= mass**B.denominator
            W += log(p)*float(mass)
            log_bound += p**float(-LAM*i)*float(mass)
        nxt = Counter()
        for a,c in ind.items():
            for t,f in Counter(summands).items():
                nxt[a+t] += c*f
        ind = nxt
    assert skipped and prod_mgf<exp(log_bound)
    def score(x):
        return sum(table[x%len(table)] for table in tables.values())
    actual = Counter(score(x) for x in range(Q))
    assert actual==ind
    m = Fraction(sum(score(x) for x in P),n)
    for h in range(1,7):
        observed = Fraction(sum(score(x)**h for x in P),n)
        full = Fraction(sum(c*x**h for x,c in ind.items()),Q)
        assert m**h<=observed<=full*Q/n
    print("CRT comparison, full modulus",Q,"sample",n,"integer moments 1 through 6")
    print("weighted populous mass %.6f, log independent moment %.6f, upper bound %.6f" %
          (W,log(prod_mgf),log_bound))


def gaussian_anchor():
    # Construct a genuine Gaussian set with prescribed large cylinders
    # simultaneously on both split projections, with unequal depths.
    depths = {13:(2,1), 17:(0,2)}
    roots = {p:next(r for r in range(p**3) if (r*r+1)%(p**3)==0)
             for p in depths}
    Q = prod(p**3 for p in depths)
    crt = {p:(Q//p**3)*pow(Q//p**3,-1,p**3) for p in depths}
    P = []
    for x,y in product(range(14),repeat=2):
        targets = {13:(13**2*x if x<13 else 1,13*y if y<13 else 2),
                   17:(x,17**2*y if y<13 else 5)}
        a = sum(crt[p]*(u+v)*pow(2,-1,p**3) for p,(u,v) in targets.items())%Q
        b = sum(crt[p]*(u-v)*pow(2*roots[p],-1,p**3) for p,(u,v) in targets.items())%Q
        for p,(u,v) in targets.items():
            assert (a+b*roots[p]-u)%p**3 == (a-b*roots[p]-v)%p**3 == 0
        P.append((a,b))
    assert len(P)==len(set(P))
    for p,(d,e) in depths.items():
        for r,h in [(roots[p],d),(-roots[p],e)]:
            projected = [a+b*r for a,b in P]
            assert max(Counter(z%p**h for z in projected).values())>(1-XI)*len(P)
            assert max(Counter(z%p**(h+1) for z in projected).values())<XI*len(P)
    def belongs(a,b,q):
        return all((q*(a+b*roots[p]))%p**d==0 and (q*(a-b*roots[p]))%p**e==0
                   for p,(d,e) in depths.items())
    row_products = []
    for x,y in P:
        denoms = []
        for u,v in P:
            a,b = u-x,v-y
            q = 1
            for p,(d,e) in depths.items():
                z,w = a+b*roots[p],a-b*roots[p]
                q *= p**max(0,d-(order(z,p) if z else d),e-(order(w,p) if w else e))
            assert belongs(a,b,q)
            assert all(not belongs(a,b,q//p) for p in depths if q%p==0)
            denoms.append(q)
        row_products.append(prod(denoms))
    best = min(row_products)
    assert 1<best and best**len(P)<prod(row_products)
    print("Gaussian anchor",len(P),"points,",
          len(P)*(len(P)-1),"minimal denominator checks on distinct pairs")



if __name__=="__main__":
    cylinder_predictions()
    chain_without_concentration()
    aggregate()
    positive_moments()
    gaussian_anchor()
    print("PASS")


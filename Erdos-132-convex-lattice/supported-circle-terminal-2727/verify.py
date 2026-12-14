"""2727. Exact rational margins and small consistency checks (Python >=3.10)."""
from fractions import Fraction as F
from itertools import pairwise, product, combinations
from collections import Counter
from math import comb

N = 10**7
c = F('.645')
seed = F('.0113')
p = F('.006')    # fraction, not site count
rho = F('.016')

assert (rho-2/F(N))**3*N > F(162, 4)
assert F(2,3)-4*rho/3-F(8+1+4,N)-F(4,3*N) > c
assert 4*rho+F(5,N) < F('.065')
assert p*p*N >= 352 and p*N > 18
assert (1+p+F(1,N))/2 < F('.504')
assert F('1.99')*(F(1,2)+F(1,N)) < 1
print("center cap, trim allowance, torsion cap and label budget: OK")


def test(s, a, b, slope, intercept, lags):
    """The displayed lower bound is concave. Check all prerequisites and ends."""
    assert 1 <= s <= 5 and seed <= a < b
    assert slope >= -1 and c > intercept
    t, u, v = lags
    assert t >= u >= v >= 2 and (s > 1 or t == v)
    assert F(1,t) - F(2,u) + F(1,v) >= 0
    def d(i):
        return (i-1)*(i-2)
    R = F(2,3*N)*(d(t) + 2*(s-1)*d(u) + (s-1)**2*d(v))
    assert R < a*a
    results = []
    for z in a,b:
        y = slope*z + intercept
        X = c-z-y
        assert y >= 0 and X > 0
        J = seed**2/t+2*seed*(z-seed)/u+(z-seed)**2/v
        lower = (z-R/z)*X-y-F(2*(18*s+8),N)-40*z/(N*X)-4*J/z
        assert lower > F('.0000055')
        results.append(lower)
    return results


def growth(h, starts, rows):
    global seed
    old = seed
    seed = h
    start = [None]+[F(i,10000) for i in starts]
    assert seed == start[1] and start[5] == F('.30')
    tails = start[:]
    margins = []
    for s, stop, mode, lags in rows:
        a = tails[s]
        b = F(stop,10000) if isinstance(stop,int) else stop
        assert a < b <= start[s+1]
        if mode == 'sum':
            slope, offset = -1, start[s+1]
        elif mode == 'order':
            slope, offset = F(1,s), F(0)
        else:
            assert mode == 'rest' and s >= 2
            slope, offset = F(1,s-1), -h/(s-1)
        if isinstance(lags, int):
            lags = (lags,)*3
        margins += test(s,a,b,slope,offset,lags)
        tails[s] = b
    for s in range(1,5):
        assert tails[s] == start[s+1]
    seed = old
    print("growth",h,"endpoint tests",len(margins),
          "minimum margin floored at 1e-9:", int(min(margins)*10**9))


growth(seed, [113,148,187,228,3000], [
 (1,148,'sum',19),
 (2,150,'rest',(19,13,9)),
 (2,187,'sum',(19,13,9)),
 (3,F(569,30000),'rest',(19,13,9)),
 (3,228,'sum',(19,13,9)),
 (4,284,'rest',(19,15,10)),
 (4,340,'rest',(19,15,12)),
 (4,452,'rest',(19,17,15)),
 (4,1426,'order',21),
 (4,2400,'order',68),
 (4,3000,'sum',68),
])
# Alternative numerical route with the stronger starting hypothesis for the proof
# method (a larger required first shell); not needed for the .0113 result.
growth(F('.012'), [120,158,195,240,3000], [
 (1,158,'sum',20),
 (2,195,'sum',(20,14,9)),
 (3,200,'rest',(20,14,10)),
 (3,240,'sum',(20,14,10)),
 (4,360,'rest',(20,16,11)),
 (4,480,'rest',(19,17,15)),
 (4,1440,'order',21),
 (4,2400,'order',68),
 (4,3000,'sum',68),
])

cap = F('.020')
ends = [F(v,100) for v in (57,57,56,55,55)]
margins = []
for s, (cuts,lags) in enumerate([
 ([60,315,570],[58,562]),
 ([120,345,570],[60,354]),
 ([180,370,560],[63,253]),
 ([240,550],[195]),
 ([300,550],[170]),
],1):
    xs = [F(x,1000) for x in cuts]
    assert xs[0] == F('.30')*s/5 and xs[-1] == ends[s-1]
    assert len(xs) == len(lags)+1
    for (a,b),t in zip(pairwise(xs),lags):
        margins += test(s,a,b,F(0),cap,(t,t,t))
print("small next shell: endpoint tests",len(margins),
      "minimum margin floored at 1e-9:",int(min(margins)*10**9))

bad = 26/(N*cap)
assert bad == F('.00013')
extra = F('.065')
d = (c+extra-4*cap)/6
assert c-bad-d > F(1,2)
assert F(72,N)/cap**2 < F('.263')**3
assert F('.558')**3 > c**4
assert F(5,3)*(c-bad-d)-F(7,36)-F(4,3)*F('.263') > 0
margin6 = (c-bad-d)**2+d-c/6-7*(c+extra)/36-F('.263')*F('.558')-F(40,N)
assert margin6 > F('.004')
print("six-shell aggregate: margin > .004")

assert 20/(cap**2*N) == F('.005') and F('.0244')**3*N > 144
assert ends[1] - F('.504') > F('.060')
for k in range(2,6):
    M = ends[k-1]
    tau = F('.060') if k == 2 else cap
    assert k*tau < M
    S0 = (k+1)*M/2
    diag = 4/(3*S0)+2*p*comb(k+1,2)/S0**2
    top = F(0)
    for j in range(1,k+1):
        X = [(M-(k-j)*tau)/j]*j + [tau]*(k-j)
        S = sum((k-i)*z for i,z in enumerate(X))
        Z = sum((i+1)/z for i,z in enumerate(X))
        top = max(top,Z/S)
    gap = F('1.97') - diag - F('.005')
    assert gap > 0 and gap**3 > F('.0244')**3 * top**2
    print("ordinary mixture",k,"diagonal",diag,"worst Z/S",top,"norm^2 < 1.97")

# Diagnostics only. Independently compare direct mixed-difference counts with
# ordered-quotient energy bounds in small torsion-by-integer product groups.
def differences(A,B,h):
    return Counter(((u-v)%h, i-j) for u,i in A for v,j in B)
def stress(h,m):
    points = list(product(range(h),range(m)))
    sets = []
    for k in range(1,len(points)+1):
        for A in combinations(points,k):
            d = differences(A,A,h)
            desc = sorted((v for (_,i),v in d.items() if i>0),reverse=True)
            for r in range(1,len(desc)+1):
                j = min(k,r)
                assert 2*sum(desc[:r]) <= 2*k*j-j*j
            sets.append((A,d,max(Counter(i for _,i in A).values())))
    count = 0
    for A,ra,_ in sets:
        for B,rb,pb in sets:
            a,b = len(A),len(B)
            if a < b:
                continue
            E = sum(v**2 for v in differences(A,B,h).values())
            assert E == sum(ra[t]*r for t,r in rb.items())
            assert 3*E <= 3*a*b*b-b**3+3*pb*b*b
            count += 1
    return count


for T in range(2,85):
    assert sum(max(T-i-j,0) for i,j in product(range(1,T),repeat=2)) == comb(T,3)
print("tent checks and ordered mixed energies:",
      sum(stress(h,m) for h,m in [(1,7),(2,4),(3,2)]))

"""Exact predecessor budgets and forced counts. Python 3.10+, no dependencies."""
from functools import cache
from fractions import Fraction as Q
from itertools import combinations, combinations_with_replacement, product

B = 8 * 10**29
L = 95_045_658_763_195_997_638_984
A = 10_866_939_237_259_914_118_047
X = 762_499_536_049_318_910_019
H = 19 * 10**23 + 100
# A penalty on all active holes, expressed as numerator and denominator.
PENALTY = [(87, 10**14), (880, 10**12), (1587, 10**10),
           (1261, 10**8), (395, 10**6)]
# Bounds on the ratio of all completions to those beginning in a fixed low pair.
RATIO = {3: 207, 4: 157, 5: 131}
DEPTH = {3: 17, 4: 19, 5: 21}
LOW = '123456'
BAN = tuple(str(10*r+7) for r in range(1,10))


@cache
def avoid(m, size, self_pair, marked):
    a, b = 1, int(marked)
    for _ in range(m):
        a, b = 10*a-b, size*a-self_pair*b
    return a


def strip(q, group, length=27):
    """Total and maximum prefix, suffix and interval of the scaled score."""
    n, D = PENALTY[q-1]
    d = q-1 if q>1 else 9

    @cache
    def visit(m, marked):
        if m == 0:
            return (D-n,)*4
        a = p = s = w = 0
        for t in range(10):
            if marked and t == d:
                continue  # identically zero
            if q <= t <= 7:
                b = -n * avoid(m-1, len(group), d in group, t in group)
                u = v = y = 0
            else:
                b, u, v, y = visit(m-1, t in group)
            a, p, s, w = a+b, max(p,a+u), max(v,s+b), max(w,y,s+u)
        return a, p, s, w

    result = visit(length, 9 in group)
    visit.cache_clear()
    return result


def budgets():
    total = 0
    costs = {}
    for q,(n,D) in enumerate(PENALTY,1):
        extra = [max(strip(q, g)[3] for g in combinations(range(1,10), s))
                 for s in range(10)]
        part = (n*H+sum(extra))//D
        total += part
        costs[q] = total
        print("q",q,"penalty",n,D,"scaled maxima by group size")
        print(" ",*extra)
        print("  contribution",part,"cumulative",total)
    return costs


def profiles(p):
    k = p+1
    for a in range(10-k):
        yield from combinations_with_replacement(range(1,k+1),a)


def check_ratio(p):
    """Rational endpoints rounded OUT to multiples of 10^-9 after each step."""
    k, R = p+1, RATIO[p]
    unit = 10**9
    worst = Q()
    n = 0
    for c in profiles(p):
        a = len(c)
        n1 = k+a+1
        extra = 1+sum(i+a+1 for i in c)
        n2 = k*n1+extra
        col = n1+sum(i*n1+extra for i in c)
        lo, hi = unit//k, -(-unit//k)
        for _ in range(DEPTH[p]-2):
            n += 1
            bound = Q(n2*unit+col*hi,unit+c.count(k)*lo)
            worst = max(worst,bound)
            assert bound <= R
            # r7 only occurs in the denominator. The other coordinates
            # range over a box. Holding all but one fixed gives a
            # monotone or constant linear fractional function.
            upper = 0
            for w in product((lo,hi), repeat=a):
                den = k*unit+lo+sum(i*t for i,t in zip(c,w))
                upper = max(upper, -(-(unit+sum(w))*unit//den))
            lo, hi = unit**2//(k*unit+(1+sum(c))*hi), upper
    print("  profiles",sum(1 for _ in profiles(p)),"profile-depth tests",n,
          "largest bound",worst,"<=",R)


def residual(p, budget):
    check_ratio(p)
    m, r = DEPTH[p], RATIO[p]
    alpha = [Q(),Q()]+[1-Q(90,91)*Q(r-1,r)**(j-2) for j in range(2,m+1)]
    cuts = 10*(8-p)+3
    loss = cuts*sum((alpha[j]-alpha[j-1])*avoid(j,9,1,0)
                    for j in range(2,m+1))
    rem = (budget+loss)//alpha[m]-budget
    print("  depth",m,"cuts",cuts,"minimum fraction",alpha[m])
    print("  loss rounded up",-(-loss//1),"unconsumed outside last hundred <=",rem)
    return rem


@cache
def free(words, end=100):
    """Avoid given words in A,X outside the last 'end' values."""
    lower, upper = str(10**23-L).zfill(23), str(10**23-1-end)
    banned = set(BAN+words)
    assert not any(w in str(B-L)[:-23] for w in banned)

    @cache
    def visit(i, prev, lo, hi):
        if i == 23:
            return 1,1
        a = x = 0
        for t in '0123456789':
            if t in banned or prev+t in banned:
                continue
            if (lo and t<lower[i]) or (hi and t>upper[i]):
                continue
            count, miss = visit(i+1, t, lo and t==lower[i], hi and t==upper[i])
            a += count
            if t!='8':
                x += miss
        return a,x
    ans = visit(0,'9',True,True)
    visit.cache_clear()
    return ans


def word_lists(p, tight):
    for ds in combinations(LOW[:p-1],2*p-9-int(tight)):
        pairs = tuple('9'+s for s in ds)
        if not tight:
            yield pairs
        else:
            for r in LOW:
                if r not in ds:
                    yield pairs+(r,)


def word_minima(p,tight):
    full = free(())
    choices = list(word_lists(p,tight))
    ans = []
    for i in (0,1):
        count, words = min((full[i]-free(w)[i],w) for w in choices)
        print(" ",len(choices),"lists","tight" if tight else "direct","AX"[i],
              "minimum",count,"at",*words)
        ans.append(count)
    return ans


def main():
    assert free((),0) == (A,X)
    assert free(()) == (A-82,X-65)
    print("Whole band",A,X,"outside last hundred",*free(()))
    C = budgets()
    # Branch without the singleton r cutoff. 0r9 imposes no blocked join.
    delta = 999*C[1]+73*1000
    print("Early row loss",delta)
    T = {}
    for p in (3,4,5):
        print("Transfer below",p,"T")
        rem = residual(p,C[p])
        T[p] = tuple(max(0,u-rem) for u in free(()))
        print("  consumed at least",*T[p])
    for p in (5,6,7):
        print("Before tau",p)
        direct = word_minima(p,False)
        tight = word_minima(p,True)
        # Extra direct digits force a pair with both digits low.
        regular = tuple(max(a,b) for a,b in zip(direct,T[10-p]))
        # If r=8 the entire outside band less delta is forced.
        # For p=7, all other tight lists also force a low pair.
        row = tuple(v-delta for v in tight)
        if p==7:
            row = tuple(min(u-delta,max(v,b)) for u,v,b in zip(free(()),row,T[3]))
        answer = tuple(min(a,b) for a,b in zip(regular,row))
        bp = tuple(10000*x//y for x,y in zip(answer,(A,X)))
        print("  direct",*regular,"row",*row)
        print("  unconditional",*answer,"basis points (floors)",*bp)
        assert all(x>=y for x,y in zip(bp,{5:(4990,3841),6:(9740,8014),7:(9995,9930)}[p]))
        if p==5:
            early = row[0]
    print("Forced order if a1 <",early,"and a5 <",T[4][0])


if __name__ == '__main__':
    if not __debug__:
        raise RuntimeError("enable assertions")
    main()

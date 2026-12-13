"""Exact numerical certificate for the late markers and first crossings."""
from fractions import Fraction as Q
from itertools import combinations
from digits import ALL, score, barrier
from ranks import avoid, check_bias, check_row, ranks

DIGITS = (9, 1, 2, 3, 4, 5, 6, 7)
W = 10**27
H = 19*10**23
T = 10**29
POST = 55*10**24
# b, beta times 10^4, suffix length for counting holes, cap, minimum run
ROWS = [(8, 9700, 20, 72*10**21, 63*10**24),
        (8, 9900, 20, 10**22,     8*10**24),
        (8, 9980, 19, 50*10**20, 10*10**24),
        (7, 9450, 19, 50*10**20, 10**23),
        (6, 9180, 16, 62*10**17, 61*10**21),
        (5, 9600, 14, 30*10**15, 21*10**19)]
# b -> (slope times 10^4, minimum run, distance cap, zero bound, hole cap)
LOW = {4: (60, 11*10**17, 10**14, 102*10**12, 103*10**13),
       3: (60, 25*10**15, 18*10**12, 8*10**12, 81*10**12),
       2: (100, 345*10**12, 26*10**11, 53*10**10, 54*10**11),
       1: (55, 41*10**11, 22*10**10, 79*10**9, 791*10**9)}


MORE = {3: [(12, 6*10**15, 25*10**11, 26*10**12)],
        2: [(55, 84*10**12, 16*10**10, 17*10**11), (16, 81*10**12, 53*10**9, 54*10**10)]}

def global_checks():
    print('Global maximum')
    C, E = 45*10**20, 14*10**22
    check_row(8, 10000, 19, C)
    for d in DIGITS:
        z, p, s, h = score(30, d, ALL, 0)
        print('  d', d, 'bare', z, p, s, h)
        assert z < 0 and max(p+s, h) < 10*E
    err = 4*10**20
    for dd, gamma in [(0, Q(859, 1000)), (1, Q(3, 4))]:
        cost = 18
        for m in range(1, 25):
            a = max(Q(), *(avoid(m, 9, 1, p)-avoid(m-1, 8, dd, q)
                            - gamma*avoid(m, 8, dd, q)
                            for p, q in [(0,0), (1,0), (1,1)]))
            cost += 18*a
        assert a == 0 and cost < err
        print('  dd in eight pairs', dd, 'factor', gamma, 'error <', int(cost)+1)
    lower = Q(8, 9)*H-C-E-1000
    assert lower > Q(3, 4)*H + err
    # In the exceptional case a singleton has just taken dd.
    delta = 103*10**21
    assert lower > Q(859, 1000)*(H-delta)+err
    D = ranks(8, 10000, 9, delta)
    print('  slack', delta, 'distances', *D)
    assert D == sorted(D)
    upper = Q(avoid(23, 9, 1), 10**23)*D[-1]+10**23
    assert upper < lower + Q(H-delta, 10)-200
    print('  bare <', int(upper)+1, 'required >', int(lower+Q(H-delta,10)-200))
    print('  hole cap', H)


def high_checks():
    P = H
    print('Entry and intermediate caps')
    for b, pct, m, cap, L in ROWS:
        check_row(b, pct, m, cap)
        delta = Q(10000-pct, 10000)
        assert 0 < delta <= Q(1, 12)
        assert delta*(L-100+P-cap) > P+40*10**8+102
        P = cap
    return P


def contact_checks(P, groups):
    print('Contacts')
    for k in range(4):
        for p, q in ((0,0), (0,1), (1,1)):
            if p <= k:
                assert 40*avoid(9,k+1,0,q) <= 37*avoid(9,k,0,p)
    # Two partial 9-digit blocks per strip for at most five strips.
    assert Q(3,40)*2*10**9*5 <= 75*10**7
    for b, (k,L,D,N,cap) in LOW.items():
        check_row(b, 11000, 0, D)
        l = (9*P)//(8-b)+10**5
        assert Q(8-b, 9)*l-402 > P+99
        rise = Q(11,10)*l+D+100
        assert rise < L-100
        upper = (P+rise-l)*Q(1000,10000-108*b)+10**6
        budget = N+Q(k,10000)*(L-100-rise)
        gap = budget-upper
        for row in [None]+MORE.get(b,[]):
            if row:
                upper = N
                k,L,N,cap = row
                l = 0
                budget = N+Q(k,10000)*(L-100)
                gap = budget-upper
            print("    level",b,k,L,N,cap)
            print('  steps', l, 'zero start <', int(upper)+1, 'budget >=', int(budget))
            assert 10*N+200 <= cap
            loss = Q()
            for i in range(1, b+1):
                values = [score(27, d, I, k)[3]
                          for d in DIGITS for I in combinations(groups[d,b], i)]
                worst = Q(max(values), 10000)
                loss += worst+1000
                print('   i', i, 'score <=', -(-max(values)//10000),
                      'loss <=', -(-loss//1))
                # Initial, ordinary, then exceptional contacts respectively.
                assert loss < i*gap
                assert loss + 10**9 < Q(3, 40)*(9*N-200)
                if b==2 and i==1:
                    loss = loss*(i+1)/i
                elif i < b:
                    loss = 14*(loss+10**9)
                score.cache_clear()
            P = cap
    assert 8*(10**11-2) > P+99+9*402


def marker(d):
    # 8, largest remaining, second, first, third, fifth, fourth.
    a, b, c, e, f, g = [i for i in range(1, 8) if i != d][:6]
    if d == 9:
        order = [7,2,1,3,5,4]
        # Prefix already includes 99. Two pairs before level six.
        return '8969'+''.join(str(r)+'9' for r in order)
    return f'{d}8{d}{d}'+''.join(f'{r}{d}' for r in (g,b,a,c,f,e))


def markers():
    starts = {}
    groups = {}
    minlen = {b: L for b,_,_,_,L in ROWS}
    minlen[8] = sum(L for b,_,_,_,L in ROWS if b==8)
    minlen.update({b:v[1]+sum(z[1] for z in MORE.get(b,[])) for b,v in LOW.items()})
    print('Restarts')
    for d in DIGITS:
        q = d%9+1
        F = marker(d)
        assert len(F)==16
        lengths = {b: 16-2*b if b<=6 or d==9 else (1 if b==8 else 3)
                   for b in range(8,-1,-1)}
        for b,j in lengths.items():
            pref = (str(d) if q>1 else '')+'99'+F[:j]
            missing = tuple(r for r in range(1,10) if f'{r}{d}' not in pref)
            assert len(missing)==b and (b>=7 or d not in missing)
            groups[d,b] = missing
            if b:
                end = lengths[b-1]
                L = int(F[j:end])*10**(27-end)
                assert L >= minlen[b], (d,b,L,minlen[b])
        B = q*T
        Z = B-W+(int(F)+1)*10**11-1
        n = B-1-Z+POST
        assert n < 9*10**26
        print('  q', q, 'marker', F, 'Z', Z, 'to crossing <=', B-Z,
              'through stop <=', n)
        starts[q] = Z
    return groups, starts


def future_checks():
    total = Q()
    print('Frozen carry')
    for h in range(1, 8):
        # s pairs before deletion, y predecessor digits removed.
        bound = max(Q(avoid(20,s-y,dd,p,10-h), avoid(20,s,dd,p))
                    for dd in range(2) for s in range(dd, 10)
                    for p in range(2) if p<=s
                    for y in range(min(h,s-dd)+1) if 9-s >= h-y)
        total += bound*(H+100)+20*10**20
        print('  excluded', h, 'fraction <=', bound)
    A = 225*10**22
    assert H+100+total < A
    print('  all older <', int(total)+1, 'incl. current <', A)
    assert Q(17,180)*(POST-2*A-1)-20*10**18-2 > 2*A
    for dd in (0,1):
        assert 10**27-avoid(27,1,dd) > POST
    print('  window from crossing', POST)


def first_crossings():
    print('Protected bare holes at first crossing')
    for d in range(1, 8):
        z, p, s, h, L, count, no = barrier(d)
        print('  d',d, 'sum prefix suffix interval', z,p,s,h)
        print('    tail', L, 'bare', count, 'also missing', d+1, no)


if __name__=='__main__':
    if not __debug__:
        raise RuntimeError('enable assertions')
    check_bias()
    global_checks()
    p = high_checks()
    g, _ = markers()
    contact_checks(p, g)
    future_checks()
    first_crossings()

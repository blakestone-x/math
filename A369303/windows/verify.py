"""Exact arithmetic for the A369303 clean record window (Python 3.10+)."""
from fractions import Fraction as Q
from functools import cache

BIAS = Q(21672735744559960,145580595285369619)
W = 10**30
N = 10**29
H = 2*10**26
# Number of missing pair types -> (slope beta, proved distance cap).
# The first two levels when d=9 use these conservative caps as well.
levels = {8: (97, 56*10**23), 7: (94, 18*10**23),
          6: (94, 7*10**18), 5: (99, 9*10**16),
          4: (99, 2*10**16), 3: (99, 33*10**14),
          2: (99, 5*10**14), 1: (93, 32*10**13)}


@cache
def avoid(j, s, delta, prev=0):
    a,b = 1, int(prev)
    for _ in range(j):
        a,b = 10*a-b, s*a-delta*b
    return a


def digit_bias(m, bound):
    maximum = Q()
    for k in range(10):
        for s in range(k,10):
            for d in range(1,10):
                for prev in range(10):
                    for subtract in (0,1):
                        def count(j):
                            return (avoid(j,k,d<=k,0<prev<=k)
                                    -subtract*avoid(j,s,d<=s,0<prev<=s))
                        total = count(m)
                        own = total - 9*count(m-1)
                        assert 0 <= own <= bound*total
                        if total:
                            maximum = max(maximum, Q(own,total))
    print('bias', m, maximum, '<=', bound)


@cache
def hit(j, s, delta):
    return 1-Q(avoid(j,s,delta), 10**j)


@cache
def weight(i, r, s, j):
    # r is the rank of dd, or a fictive rank larger than all missing types.
    if j == 0:
        return Q()
    p = hit(j,s,r<=s)
    z = hit(j-1,s,r<=s)
    if r <= i:
        outside = (10-i)*z/10
        rho = 1-(10-i)*(1-BIAS)/9
    else:
        outside = p-i*z/10
        rho = Q(i,9)
    return p+outside/rho


@cache
def error(i, r, s, j):
    if j == 0:
        return Q()
    return (error(i,r,s,j-1)
            +2*10**j*(weight(i,r,s,j)-weight(i,r,s,j-1)))


def ranks(top, pct, r):
    """Prove D_1 through D_(top+1), one fixed rank r of dd."""
    D = [0]
    for i in range(1,top+1):
        rho,eps = ((1-(10-i)*(1-BIAS)/9,40*10**18+2)
                   if r <= i else (Q(i,9),402))
        possibilities = []
        for j in range(1,34):
            a = weight(i,r,i,j)
            if a <= Q(100,pct):
                continue
            cost = error(i,r,i,j)+eps/rho
            b = a
            for h in range(i-1,0,-1):
                term,b = min(((b-c)*D[h]+error(i,r,h,t),c)
                             for t in range(j+1)
                             if (c := weight(i,r,h,t)) <= b)
                cost += term
            possibilities.append(cost/(a-Q(100,pct)))
        D.append(int(min(possibilities)))
    return D


def check_caps():
    print('missing  slope/100   upper bound at each rank (first omitted)')
    for top in range(9,0,-1):
        pct,cap = levels.get(top,(100,162*10**25))
        cases = range(1,min(9,top+1)+1) if top>=7 else [top+1]
        worst = [max(z) for z in zip(*(ranks(top,pct,r) for r in cases))]
        print(top,pct,*worst[1:])
        assert all(x < cap for x in worst)
        if top == 9:
            assert max(worst[:-1])+10**25+Q(avoid(25,9,1),10**25)*cap < H


def marker(d):
    if d == 9:
        return ''.join(str(x)+'9' for x in range(1,9))
    a = 7 if d == 6 else 6
    b = 4 if d == 5 else 5
    rest = [x for x in range(1,9) if x not in (a,b,d)]
    return f'{d}{a}{d}{d}' + ''.join(str(x)+str(d) for x in [b]+rest)


def trial_width(d):
    return W-(int(marker(d))+1)*10**14+1


def check_markers():
    print('d  marker     trial width')
    for d in [9]+list(range(1,8)):
        word = marker(d)
        assert len(word) == 16
        previous = H
        for i in range(8,0,-1):
            m = (16-2*i) if d==9 or i<=6 else (1 if i==8 else 3)
            prefix = str(d)+'999'+word[:m]
            missing = [a for a in range(1,10) if str(a)+str(d) not in prefix]
            assert len(missing)==i and (i>=7 or d not in missing)
            rank_next = (18-2*i) if d==9 or i<=7 else 3
            width = int(word[m:rank_next])*10**(30-rank_next)
            beta,cap = levels[i]
            assert Q(100-beta,100)*(width-100+previous-cap) > previous+40*10**8+102
            previous = cap
        full = str(d)+'999'+word
        assert all(str(a)+str(d) in full for a in range(1,10))
        assert 8*(10**14-2)>previous+99+9*402
        w = trial_width(d)
        assert w+N < W
        print(d,word,w)
    old = 8*(H+100)
    assert Q(17*N,180)>40*10**18+5*old+5
    print('all marker widths and transition bounds pass')


@cache
def suffix(j, d, prev):
    # Sum and maximum suffix sum of 10*[avoids every rd] - 1.
    if j == 0:
        return 9,9
    total,best = 0,0
    for a in reversed(range(10)):
        t,b = ((-10**(j-1),0) if prev and a==d
               else suffix(j-1,d,a!=0))
        best = max(best,total+b)
        total += t
    return total,best


def lower():
    print('d  max score at 15*10^23  max score at 10^25')
    for d in range(1,8):
        total,x = suffix(24,d,True)
        # First the 9-prefix, then 89,88,...,85; d cannot equal 8.
        for a in (9,8,7,6,5):
            t,b = (-10**23,0) if a==d else suffix(23,d,True)
            x = max(x,total+b)
            total += t
        y = suffix(25,d,True)[1]
        print(d,x,y)
        assert y>x+100
    bound = max(max(ranks(9,120,r)) for r in range(1,10))
    print('slope 6/5, distance cap',bound)
    assert bound < 5*10**22
    assert Q(6,5)*10**24+bound+100 < 15*10**23
    print('all clean-start lower bounds pass')


if __name__=='__main__':
    if not __debug__:
        raise RuntimeError('Run with assertions enabled')
    digit_bias(8,Q(1,4))
    digit_bias(18,BIAS)
    check_caps()
    check_markers()
    lower()

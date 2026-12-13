"""A369303: exact arithmetic for the shorter trial windows (Python 3.10+)."""
from fractions import Fraction as Q
from functools import cache
from itertools import product

W = 10**28
H = 6*10**24
ETA = Q(21672735744559960,145580595285369619)


@cache
def avoid(m, s, dd, prev=0):
    a,b = 1, int(prev)
    for _ in range(m):
        a,b = 10*a-b, s*a-dd*b
    return a


def biases():
    # m-digit suffixes that avoid K and hit S, K subset S.
    worst = [Q() for _ in range(19)]
    for k in range(10):
        for s in range(k,10):
            for d,prev,subtract in product(range(1,10),range(10),range(2)):
                old = 1-subtract
                for m in range(1,19):
                    total = (avoid(m,k,d<=k,0<prev<=k)
                             - subtract*avoid(m,s,d<=s,0<prev<=s))
                    own = total-9*old
                    assert 0 <= own <= total
                    if total:
                        worst[m] = max(worst[m],Q(own,total))
                        if m==4 and k<=6 and d>k:
                            assert (10000-108*k)*old <= 1000*total
                    old = total
    assert worst[18] == ETA and worst[8]<=Q(1,4)
    e = sum(360*10**m*max(0,worst[m]-ETA) for m in range(1,18))+400
    print('bias excess ceiling',int(e)+1)
    assert e <= 15*10**16


@cache
def hit(j, s, dd):
    return 1-Q(avoid(j,s,dd), 10**j)


def rho(b,i,r):
    if r<=i:
        return 1-(10-i)*(1-ETA)/9
    # For b<=5 the previous level can have at most b+1 missing pairs.
    if b<=5:
        return Q(1000*i,10000-108*(b+1))
    return Q(i,9)


@cache
def weight(b, i, r, s, j):
    if j == 0:
        return Q()
    p = hit(j,s,r<=s)
    z = hit(j-1,s,r<=s)
    outside = (10-i)*z/10 if r<=i else p-i*z/10
    return p+outside/rho(b,i,r)


@cache
def error(b,i,r,s,j):
    if j == 0:
        return Q()
    return (error(b,i,r,s,j-1)
            +10**j*(weight(b,i,r,s,j)-weight(b,i,r,s,j-1)))


def ranks(b, pct, r):
    D = [0]
    for i in range(1,b+1):
        eps = 15*10**16+3 if r<=i else 40*10**4+3
        options = []
        for j in range(1,31):
            a = weight(b,i,r,i,j)
            if a <= Q(10000,pct):
                continue
            cost = error(b,i,r,i,j)+eps/rho(b,i,r)
            c = a
            for h in range(i-1,0,-1):
                term,c = min(((c-x)*D[h]+error(b,i,r,h,v),x)
                             for v in range(j+1)
                             if (x := weight(b,i,r,h,v)) <= c)
                cost += term
            options.append(cost/(a-Q(10000,pct)))
        D.append(int(min(options)))
    return D


@cache
def caps(b, pct):
    cases = range(1,min(9,b+1)+1) if b>=7 else [b+1]
    return [max(z) for z in zip(*(ranks(b,pct,r) for r in cases))]


def holes(D, m=20):
    # Bound the holes above the last clipped threshold.
    assert D==sorted(D)
    answer = Q()
    for s in range(1,len(D)):
        z = Q(avoid(m,s,1),10**m)
        assert z >= Q(avoid(m,s,0),10**m)
        answer += z*(D[s]-D[s-1])+10**m
    return min(D[-1],int(answer))


def combine(a,b):
    """Concatenate (sum, greatest prefix, greatest suffix, greatest interval)."""
    t,p,s,h = a
    T,P,S,H = b
    return t+T,max(p,t+P),max(S,s+T),max(h,H,s+P)


@cache
def matched(m,I,k):
    # After an internal match the positive drift still applies to every leaf.
    assert m>=1
    tree = (0,0,0,0)
    for a in range(10):
        if m==1:
            t = k-10000*(a not in I)
            z = max(t,0)
            term = (t,z,z,z)
        else:
            term = matched(m-1,I,k)
        tree = combine(tree,term)
    return tree


@cache
def scores(m,d,I,prev,k):
    # k units of drift per position. Full selector score uses 10000 units.
    # When I is all nine pairs use 10*bare-1 instead, without drift.
    v = (0,0,0,0)
    for a in range(10):
        if a==d and prev in I:
            if len(I)==9:
                branch = (-10**(m-1),0,0,0)
            elif m==1:
                assert d not in I and k<10000
                branch = (k-10000,0,0,0)
            else:
                branch = matched(m-1,I,k)
        elif m==1:
            t = 9 if len(I)==9 else k+10000*(a in I)
            branch = (t,t,t,t)
        else:
            branch = scores(m-1,d,I,a,k)
        v = combine(v,branch)
    return v


def global_bound():
    gamma = Q(859,1000)
    err = 18
    for m in range(1,25):
        a = 0
        for dd in (0,1):
            for p,q in ((0,0),(1,0),(1,1)):
                a = max(a,avoid(m,9,1,p)-avoid(m-1,8,dd,q)
                        -gamma*avoid(m,8,dd,q))
        err += 18*a
    assert a == 0 and err < 4*10**20
    top = 0
    for d in range(1,10):
        row = scores(30,d,tuple(range(1,10)),0,0)
        assert row[0]<0
        top = max(top,row[3],row[1]+row[2])
    print('bare score',top,'reset error ceiling',int(err)+1)
    assert top < 14*10**23
    D = caps(9,10000)
    residual = holes(D[:-1],20)
    print('distance before ninth pair',D[-2],'holes above it',residual)
    assert residual < 32*10**21
    assert (Q(8,9)-gamma)*H > Q(top,10)+err+residual+1000
    print('global active-hole cap',H)


# Level b -> (10000*beta, aligned suffix length, rounded hole/distance cap)
LEVELS = {8:(9900,20,42*10**21),7:(9570,20,27*10**21),
          6:(9300,16,29*10**17), 5:(9900,14,11*10**15),
          4:(9900,13,2*10**15),  3:(9920,12,3*10**14),
          2:(11000,0,26*10**11), 1:(11000,0,23*10**10)}


def marker(d):
    if d==9:
        return '1969492939597989'
    digits = {1:'6423578',2:'6413578',3:'6412578',4:'6512378',
              5:'6412378',6:'7412358',7:'6412358'}[d]
    return f'{d}{digits[0]}{d}{d}' + ''.join(r+str(d) for r in digits[1:])


def trial_width(d):
    return W-(int(marker(d))+1)*10**12+1


def level_checks():
    for b,(pct,m,cap) in LEVELS.items():
        D = caps(b,pct)
        value = holes(D,m) if m else D[-1]
        print('level',b,'beta*10000',pct,'bound',value)
        assert value < cap
    for d in [9]+list(range(1,8)):
        word = marker(d)
        assert len(word)==16
        previous = H
        for b in range(8,0,-1):
            j = 16-2*b if d==9 or b<=6 else (1 if b==8 else 3)
            prefix = str(d)+'999'+word[:j]
            missing = tuple(i for i in range(1,10) if str(i)+str(d) not in prefix)
            assert len(missing)==b and (b>=7 or d not in missing)
            end = 18-2*b if d==9 or b<=7 else 3
            L = int(word[j:end])*10**(28-end)
            pct,_,cap = LEVELS[b]
            if b>=3:
                assert Q(10000-pct,10000)*(L-100+previous-cap)>previous+40*10**8+102
                previous = cap
            else:
                assert L >= {2:55*10**14,1:81*10**12}[b]
                for r in missing:
                    assert scores(28,d,(r,),0,100)[3] < 6*10**10*10000
                if b==2:
                    assert scores(28,d,missing,0,160)[3] < 14*10**10*10000
        assert all(str(i)+str(d) in prefix+word[14:] for i in range(1,10))
        gap = (int(word[:(2 if d==9 else 3)])+1)*10**(26 if d==9 else 25)
        gap -= (int(word)+1)*10**12
        print('d',d,'marker',word,'trial width',trial_width(d),'shared prefix gap',gap)
        q = d%9+1
        A = q*(H+100)
        n = q*4*10**26
        assert Q(17*n,180)-40*10**18-3*A-4>2*A+1
        assert trial_width(d)+n < W and 100*n < 10**30
        assert gap > 13*10**23


def final_checks():
    # Density of r-hits among suffixes avoiding optionally a second pair.
    for k in (0,1):
        for p,q in ((0,0),(0,1),(1,1)):
            if p<=k:
                assert 100*avoid(10,k+1,0,q)<=92*avoid(10,k,0,p)
    assert Q(1000,10000-108*2) < Q(103,1000)
    for b,L,P,t,K in [(2,55*10**14,3*10**14,46*10**13,8*10**12),
                      (1,81*10**12,8*10**12,105*10**11,6*10**12)]:
        D = LEVELS[b][-1]
        assert Q(8-b,9)*t - 402 > P+99
        rise = 11*t//10 + D + 100
        assert rise < L-100
        B = K+Q(L-100-rise,10)
        h = P+rise-t
        assert 4*h < 3*B
        if b==2:
            assert h < 349*10**12 and B>5*10**14
            assert Q(206,1000)*h+10**6<Q(145,1000)*B
            assert Q(15,1000)*B>14*10**10+2
        print('initial envelope level',b,'holes at most',h,'budget at least',B)
    a,p = Q(99,1000),Q(160,1000)
    for K in [6*10**12,8*10**12]:
        assert Q(103,1000)*Q(8,10)*K+10**6 < Q(83,1000)*K
        assert Q(126,1000)*(K+Q(1,10))+4*10**9+10**6 < Q(127,1000)*K
        assert Q(23,1000)*(K+Q(1,10))+4*10**9+10**6 < Q(83,1000)*K
        assert Q(83,1000)*K+6*10**10+2 < a*K
        assert Q(127,1000)*K+14*10**10+2 < p*K
        assert Q(1,10)*K-200 > a*K
    assert 8*(10**12-2)>6*10**12+99+9*402
    assert Q(6,5)*10**24+5*10**22+100 < 13*10**23
    assert 2*(Q(10**24,12)-40*10**8-2)>24*(6*10**21+1)
    print('final clearance and cutoff-switch inequalities pass')


if __name__=='__main__':
    if not __debug__:
        raise RuntimeError('Run with assertions enabled')
    biases()
    global_bound()
    level_checks()
    final_checks()

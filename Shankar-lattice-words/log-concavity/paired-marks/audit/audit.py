"""Independent paired-mark graph and endpoint audit. Python standard library."""
from collections import Counter, defaultdict
from fractions import Fraction as F
from itertools import product
from math import comb, prod


def words(k):
    # State = counts, last letter, a 32 subsequence seen, a 31 subsequence seen, descents.
    states = Counter({(0,0,0,0,False,False,0):1})
    for _ in range(3*k):
        nxt = Counter()
        for (a,b,c,L,ban,mixed,j), n in states.items():
            if a < k and not ban:
                nxt[a+1,b,c,1,ban,mixed or c>0,j+(L>1)] += n
            if b < a:
                nxt[a,b+1,c,2,ban or c>0,mixed,j+(L>2)] += n
            if c < b:
                nxt[a,b,c+1,3,ban,mixed,j] += n
        states = nxt
    sep, mix = Counter(), Counter()
    for (*_,mixed,j), n in states.items():
        (mix if mixed else sep)[j] += n
    assert all(j <= k and n <= comb(k,j)*comb(2*k,j) for j,n in sep.items())
    return mix


def shift(e, pair, direction):
    return tuple(value + direction*(index in pair) for index,value in enumerate(e))


def graph():
    nodes = edges = full = missing = clipped = 0
    pairs = ((0,1),(3,4),(2,5))
    for k in range(2,13):
        total = Counter()
        for x in range(1,k):
            y = k-x
            N = (x,)*3+(y,)*3
            # Multiply A_t,B_t by the common denominator 2xy throughout.
            lam = (2*y,2*x,k)
            for ep,de in product((0,1),repeat=2):
                G = {}
                for i in range(x):
                    for g in range(i+1,x+1):
                        for l in range(y):
                            for h in range(l+1,y+1):
                                u,v=g-i,h-l
                                for b in range(1,min(x-v+de,y-u+ep)+1):
                                    e = i,g,b+v-de,l,h,b+u-ep
                                    J = g+h+b-ep-de
                                    assert e not in G and sum(e) == 2*J+ep+de
                                    mass = u*v*prod(comb(t,r) for t,r in zip(N,e))
                                    G[e] = (J,mass)
                                    total[J] += F(mass,x*y)
                                    nodes += 1
                for e,(J,mass) in G.items():
                    for dr in (-1,1):
                        if J-dr < 1 or J-dr >= (3*k)//2-1:
                            continue
                        slots = e if dr == 1 else [t-r for t,r in zip(N,e)]
                        rates = [a*slots[i]*slots[j] for a,(i,j) in zip(lam,pairs)]
                        denom = sum(rates)
                        returned = F(0)
                        complete = True
                        for ((i,j),a,rate) in zip(pairs,lam,rates):
                            parent = shift(e,(i,j),-dr)
                            if parent not in G:
                                complete = False
                                clipped += rate > 0
                                continue
                            level,other = G[parent]
                            assert level == J-dr and denom > 0
                            back = ([t-r for t,r in zip(N,parent)] if dr == 1 else parent)
                            recovery = other*a*back[i]*back[j]
                            assert recovery == mass*rate
                            returned += F(recovery,denom)
                            edges += 1
                        if complete:
                            assert returned == mass
                            full += 1
                        else:
                            assert returned <= mass
                            missing += 1
        assert total == words(k)
    print("Mixed words and separated upper bound agree for k=2..12.")
    print("nodes, oriented edges, complete splits, incomplete splits, missing positive rates")
    print(nodes,edges,full,missing,clipped)
    assert clipped > 0 and full > 0


def constants():
    # At the extremal scale, R^2/sqrt(m), R/sqrt(m) and 1/(R sqrt(m))
    # all decrease on increasing m. Give the final inequalities direct slack.
    m = 360000
    h = 600
    R = F(1001,100)
    Z = F(46*54,10000)
    w = 4*R+F(1,h)
    assert w/(2*h) < F(34,1000) and R/F(46*h,100) < F(37,1000)
    assert (2+(3*R**2+w*R)/(2*Z))/(F(3,2)*m) < F(27,10000)
    lower = R**2+(2*R+F(1,h))**2/8
    upper = F(79,50)*R**2+R/(2*h)
    difference = (2+max(lower,upper,F(3,2)*R**2)/Z)/(F(3,2)*h)
    assert difference < F(713,1000)
    gain = F(128,100)*996*1000/(1004*1005)
    assert gain-F(725,996)**2 > F(72,100)
    assert F(2,3)/(1-F(1,3*m))+F(355,1000)**2/m < F(71,100)
    # Box cardinalities, probabilities, and explicit shell costs.
    assert F(h,2)-1 >= F(2,5)*h and F(h,4)-1 >= F(1,5)*h
    assert F(76,49*h) < F(3,1000)
    assert F(76**2,100**2)/(2*F(49,100)*F(997,1000)**2) < 1
    assert 2*F(22,7)*F(51,100)*F(1003,1000)**2 < 4
    assert F(2,5)*F(1,5)**4/(4*20**6) > F(1,10**12)
    assert F(1)/(F(6,5)+F(2,180)) > F(82,100)
    # Use e>2.7 instead of evaluating the source Taylor sums.
    assert F(12,11)**3/F(27,10)**8 < F(1,2)
    shell = 7200*m*m*11**3/F(27,10)**82
    remote = 28*m**4/F(27,10)**(m//1300)
    assert shell < F(1,10**17) and remote < F(1,10**90)
    assert F(m,20)-F(5,4) >= F(m,25)
    assert 25**2*(2+F(2,75)) < 1300 and 9*(2+F(2,9)) < 30
    K = 41*10**18
    assert 2*m*1000 < K and 3*m*1000 < 1082000*999
    threshold = 32*1082000**3
    assert threshold < K
    print("Independent worst-case bounds pass. Coverage needs at most", threshold)


if __name__ == "__main__":
    if not __debug__:
        raise RuntimeError("Enable assertions")
    graph()
    constants()

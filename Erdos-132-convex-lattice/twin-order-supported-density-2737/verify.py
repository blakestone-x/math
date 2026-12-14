"""Exact arithmetic for the supported-density terminal at 5,000,000.
Run with Python >=3.10 and assertions enabled. No dependencies.
"""
from fractions import Fraction as F
from itertools import combinations, pairwise, product
from math import comb

N = 5_000_000
p, rho, tau = map(F, ('.0084', '.0201', '.029'))
standard = F('.6395')
assert N*(rho-F(2,N))**3 > F(81,2)
assert F(2,3)-4*rho/3-F(13,N)-F(4,3*N) > standard
assert 4*rho+F(5,N) < F('.081')
assert p*p*N >= 352 and p*N > 18
assert (1+p+F(1,N))/2 < F('.505')
assert F('1.99')*(F(1,2)+F(1,N)) < 1


def diag(T, mixed):
    return F((T-1)*(T-2),6) + (F(T-1,T) if mixed else 0)


def off(T, mixed):
    if not mixed:
        return diag(T, False)
    return F((T-1)*(4*T-5),12)+F(T-1,4*T)


# Tensorized tent formulas. A twin contributes half a start at 0 in place
# of half a start at 1, all remaining positive lags unchanged.
for T in range(2,45):
    mass = [F(1,2), F(1,2)]+[1]*(2*T-2)
    assert diag(T, True) == sum(
        mass[i]*mass[j]*F(max(0,T-i-j),T)
        for i,j in product(range(T), repeat=2))
    assert off(T, True) == sum(
        mass[i]*F(max(0,2*T-i-2*j),2*T)
        for i,j in product(range(2*T), range(1,T)))


def tilings(n):
    if n == 0:
        yield ()
    for k in (1,2):
        if n >= k:
            for z in tilings(n-k):
                yield (k,)+z


# Independent finite diagnostic of every block arrangement (choose a cut
# between blocks). Test all integer and half-integer tent breakpoints.
tested = 0
for n in range(3,15):
    for z in tilings(n):
        ranks = []
        for k in z:
            ranks += [2*len(ranks)+(k-1)]*k
        gaps = [min(v-u,2*n+u-v) for u,v in combinations(ranks,2)]
        for m in range(1,n+3):
            direct = sum(max(0,m-d) for d in gaps)
            top = n*(sum(max(0,m-2*i) for i in range(1,m))
                     +F(m-max(0,m-2),2))
            assert direct <= top
            tested += 1
print("tent identities through lag 44; contracted-order tests",tested)


def bernstein(values):
    b0,y1,y2,y3,b4 = values
    u = 256*y1-81*b0-b4
    v = 256*y3-b0-81*b4
    r = 16*y2-b0-b4
    s = (u+v-18*r)/48
    d = (u-v)/96
    b = [b0,(s+d)/2,(r-4*s)/6,(s-d)/2,b4]
    for j,val in enumerate(values):
        assert 256*val == sum(comb(4,i)*q*j**i*(4-j)**(4-i)
                              for i,q in enumerate(b))
    return b


# (w,t,u,r,l); w is given in tenths. A lone lag means w=1,
# t=u=r=l. Widths and breaks below in hundred-thousandths of n.
stats = {}


def check(label, mixed, s, a, b, h, C, slope, intercept, choice):
    assert h <= a < b and s >= 1
    if isinstance(choice, int):
        choice = (10,)+(choice,)*4
    w0,t,u,r,l = choice
    w = F(w0,10)
    assert w >= 1 and min(t,u,r,l) >= 2 and r >= l and t >= u
    if s == 1:
        assert w == 1 and t == u == r == l
    else:
        assert F(1,r)+F(s-2,l) >= F(s-1,u)
    R = F(4,N)*(w*w*diag(t,mixed)+2*w*(s-1)*off(u,mixed)
                +(s-1)*(diag(r,mixed)+(s-2)*off(l,mixed)))
    assert (a+(w-1)*h)**2 > R
    eta = 1 if mixed else 2
    def trial(v):
        Y = slope*v+intercept
        z = C-v-Y
        assert z > 0 and Y >= 0
        m = v+(w-1)*h
        q = v+(w*w-1)*h
        if s == 1:
            J = v*v/t
        else:
            J = ((w*h)**2/t + 2*w*h*(v-h)/u
                 +(v-h)**2*(F(1,r)+F(s-2,l))/(s-1))
        return ((m*m-R)*z-q*Y-2*w*m*(28*s+9)/N-2*eta*J)*z-40*m*m/N
    B = bernstein([trial(a+(b-a)*i/4) for i in range(5)])
    assert min(B) > F(1,10**7), (label,s,a,b,choice,min(B))
    stats.setdefault(label,[]).extend(B)


def f(x):
    return F(x,100_000)


def prefix(mixed, start, choices, final):
    h = f(start[0])
    C = standard
    if mixed:
        U = {900: F('.68'), 1000: F('.70'), 1200: F('.72')}[start[0]]
        C = 2-2*U-F('.0001')
        assert C < 2-2*U-F(17,N)
    assert len(start) == len(choices)+1
    label = 'mixed ' + str(h) if mixed else 'standard'
    for s, (a,b) in enumerate(pairwise(map(f,start)), 1):
        pars = choices[s-1]
        if s == 1:
            check(label,mixed,s,a,b,h,C,-1,b,pars)
        else:
            mid = ((s-1)*b+h)/s
            assert a < mid < b
            check(label,mixed,s,a,mid,h,C,F(1,s-1),-h/(s-1),pars)
            check(label,mixed,s,mid,b,h,C,-1,b,pars)
    s = len(start)
    a = f(start[-1])
    end = s*F('.015') if mixed else F('.30')
    for stop,mode,pars in final:
        b = f(stop)
        if mode == 'R':
            slope,intercept = F(1,s-1),-h/(s-1)
        elif mode == 'A':
            slope,intercept = F(1,s),F(0)
        else:
            assert mode == 'S' and not mixed
            slope,intercept = -1,end
        check(label,mixed,s,a,b,h,C,slope,intercept,pars)
        a = b
    assert a == end


prefix(True, [900,1208,1550,1930,2390],
       [10,(25,10,6,6,6),(25,10,6,6,5),(25,10,6,6,5)],
       [(4500,'R',(18,10,7,8,5)),(7500,'A',(14,11,9,11,8))])
prefix(True, [1000,1322,1670,2040,2420],
       [11,(25,11,6,6,6),(25,11,6,6,5),(25,11,7,6,5)],
       [(3065,'R',(20,11,7,8,6)),(3710,'R',(17,12,7,8,6)),
        (5000,'R',(14,12,8,9,7)),(7500,'A',(12,12,10,12,9))])
prefix(True, [1200,1580,2000,2460,3000],
       [13,(25,13,7,7,7),(25,13,7,7,5),(25,13,8,7,6)],
       [(4500,'R',(16,13,8,9,7)),(6000,'R',(13,13,9,11,8)),
        (7500,'A',(12,14,11,14,10))])
prefix(False, [1500,1940,2420,2960,3560,4700],
       [18,(25,18,12,9,9),(25,18,13,9,9),(25,18,13,9,9),(20,18,14,11,11)],
       [(9000,'R',(20,18,15,12,12)),(F(180000,7),'A',28),(30000,'S',44)])

ends = list(map(F, ('.54','.53','.515','.50','.49')))
for s,(lo,hi) in enumerate([(79,396),(59,236),(51,167),(48,129),(56,107)],1):
    a = F('.30')-(7-s)*tau
    b = ends[s-1]
    mid = (a+b)/2
    for l,r,T in [(a,mid,lo),(mid,b,hi)]:
        check('small next shell',False,s,l,r,F('.015'),standard,0,tau,T)
for label,V in stats.items():
    print(label,len(V)//5,"intervals; min Bernstein (floor at 1e-10):",
          int(min(V)*10**10))

z = standard
bad = F('.00018')
extra = F('.081')
d = (z+extra-4*tau)/6
assert 26/(N*tau) < bad and z-bad-d > F(1,2)
assert F(72,N)/tau**2 < F('.258')**3
assert z**4 < F('.552')**3
assert F(5,3)*(z-bad-d)-F(7,36)-F(4,3)*F('.258') > 0
margin = (z-bad-d)**2+d-z/6-7*(z+extra)/36-F('.258')*F('.552')-F(40,N)
assert margin > F('.0017')
print("six-shell aggregate margin > .0017")

assert 20/(N*tau**2) < F('.0048') and F('.0307')**3*N > 144
for k,(t,g) in enumerate([('1','4'),('.73','4.8'),('.61','5.4'),('.5','6')],2):
    M = ends[k-1]
    J = comb(k+1,2)
    A = F(2,3)*(k+1)*M-2*p*J
    assert M > k*tau and A > 0
    t,g = F(t),F(g)
    top = F(0)
    for i in range(1,k+1):
        X = [(M-(k-i)*tau)/i]*i+[tau]*(k-i)
        S = sum((k-j)*x for j,x in enumerate(X))
        Z = sum((j+1)/x for j,x in enumerate(X))
        q,W = 1/S,Z/S
        upper = (8*q/3-A*(2*t*q-t*t)
                 +(1-F(1,J))*(F('.0048')+F('.0307')*(2*W/g+g*g)/3))
        top = max(top,upper)
    assert top < F('1.99')
    print(k,"shells; tangent majorant (ceil at 1e-6):",
          -((-top*10**6)//1))

# Additional finite diagnostics only. Coordinates (x,y) mean (x,sqrt(m)*y).
def sub(a,b):
    return a[0]-b[0],a[1]-b[1]


def cross(a,b):
    return a[0]*b[1]-a[1]*b[0]


def geometry(P,m,tight=False):
    def dist(a,b):
        u,v = sub(a,b)
        return u*u+m*v*v
    d,D = sorted({dist(a,b) for a,b in combinations(P,2)})[-2:]
    A = {a for a in P if any(dist(a,b) == D for b in P)}
    def neigh(a,r):
        return sorted(b for b in P if dist(a,b) == r)
    U = {a for a in P if neigh(a,d)} | A
    G = {a for a in U if len(neigh(a,d)) >= 2}
    B = G-A
    if len(B) < 2:
        return (0,0,0)
    W = {a:neigh(a,D if a in A else d) for a in U}
    dual = {}
    twin = {}
    for y in B:
        T = W[y]
        def before(a,b):
            return cross(sub(y,a),sub(y,b)) >= 0
        l, = [a for a in T if all(before(a,b) for b in T)]
        r, = [a for a in T if all(before(b,a) for b in T)]
        assert l != r
        dual[y] = [l,r]
        for z in A:
            if dist(l,z) == dist(r,z) == D:
                assert len(T) == 2 and y not in twin and z not in twin.values()
                twin[y] = z
    if tight:
        assert len(A) == len(B) == len(twin) == 3
        assert sum(dist(a,b) == d for a,b in combinations(P,2)) == len(P)

    # Independently check each protected pair under each usable pin and
    # each choice of its witness. Test all diameter witnesses at the A end.
    count = 0
    for x in U:
        for px in W[x]:
            def usable(y,w):
                return (x != y and dist(x,y) < d
                        and (dist(px,w) < D or (x in A and y in A))
                        and (dist(px,y) < D or x in A)
                        and (dist(x,w) < D or y in A))
            def side(y):
                return cross(sub(px,x),sub(y,x))
            for y in B:
                if not all(usable(y,w) for w in dual[y]):
                    continue
                assert side(y)
                for z in A & G:
                    for w in W[z]:
                        if not usable(z,w):
                            continue
                        assert side(z)
                        if twin.get(y) == z:
                            assert side(y)*side(z) > 0 and dist(x,z)>dist(x,y)
                        elif side(y)*side(z)>0:
                            for v in dual[y]:
                                if dist(v,z) <= d:
                                    # If the y normal precedes the z normal
                                    # on the upper side, y has larger length.
                                    sign = cross(sub(y,v),sub(z,w))
                                    assert sign*side(y)*(dist(x,y)-dist(x,z)) > 0
                                    count += 1
    return 1,len(twin),count


outer = [(4,0),(-2,2),(-2,-2)]
inner = [(2,0),(-1,1),(-1,-1)]
assert geometry(outer+inner,3,True)[:2] == (1,3)
print("triangular matched control: three pairs, unit count equals n")
small = [0]*3
for P,m in [(list(product(range(4),range(3))),1),
            (list(product(range(4),range(3))),3)]:
    for r in range(5,len(P)+1):
        for G in combinations(P,r):
            small = [a+b for a,b in zip(small,geometry(G,m))]
print("mixed grid diagnostics: eligible sets, twins, comparisons",*small)

"""Alternative 2284 certificate: reflection of Z2, not a rotation about Z4.
Integer decimal intervals; binary longest-side splitting; all four branches.
"""
from itertools import combinations
from math import isqrt
from collections import Counter
assert __debug__
V = tuple(range(8))
D = {(0, 4), (1, 4), (1, 5), (2, 5), (2, 6), (3, 7)}
M = {(0, 3), (0, 5), (1, 6), (2, 4), (2, 7), (3, 6), (4, 7)}
ordinary = [(2, 3), (3, 4), (6, 7), (7, 0)]
def pair(x,y):
    return tuple(sorted((x,y)))

# Derive all induced readings, not merely the four printed ones.
rules = []
for letters in combinations(V, 6):
    edges = {e for e in D if set(e) <= set(letters)}
    if len(edges) != 3:
        continue
    for order in (letters, letters[::-1]):
        for offset in range(6):
            a, b, k, f, g, z = order[offset:]+order[:offset]
            if {pair(a,f),pair(b,g),pair(k,z)} == edges:
                req = {pair(a,b),pair(b,k),pair(f,g)}
                rules.append((req, {pair(a,g),pair(b,f)} & M))
for j in (3,4):
    for gaps in combinations(ordinary,j):
        occ = {pair(*e) for e in gaps}
        lost = set().union(*(missing for req,missing in rules if req <= occ))
        assert len(lost) >= 2*(j-2)
print('induced readings and ordinary triple tests: pass')

K = 10**16
class Out(Exception):
    pass

class Int:
    def __init__(self,a,b):
        if b < a:
            raise Out
        self.a, self.b = a, b
    def __add__(self,y):
        return Int(self.a+y.a, self.b+y.b)
    def __neg__(self):
        return Int(-self.b,-self.a)
    def __sub__(self,y):
        return self + (-y)
    def __mul__(self,y):
        v = (self.a*y.a,self.a*y.b,self.b*y.a,self.b*y.b)
        lo,hi = min(v),max(v)
        return Int(lo//K,(hi+K-1)//K)
    def reciprocal(self):
        assert self.a>0
        return Int(K*K//self.b,(K*K+self.a-1)//self.a)
    def root(self):
        if self.b < 0:
            raise Out
        return Int(isqrt(max(0,self.a)*K),isqrt(self.b*K)+1)
    def join(self,y):
        return Int(max(self.a,y.a),min(self.b,y.b))
    def sq(self):
        return (self*self).join(Int(0, max(abs(self.a),abs(self.b))**2//K+1))
one,zero,half = Int(K,K), Int(0,0), Int(K//2,K//2)
low = Int(K//16384,K)
def add(z,t):
    return z[0]+t[0],z[1]+t[1]
def scale(z,t):
    return z[0]*t,z[1]*t
def delta(z,t):
    return z[0]-t[0],z[1]-t[1]
def perp(z):
    return -z[1],z[0]
def norm(z):
    return z[0].sq()+z[1].sq()
def left(A,B):
    chord = delta(B,A)
    # J(B-A) times sqrt(1/|B-A|^2-1/4)
    ratio = (norm(chord).join(low).reciprocal()-half.sq()).root()
    return add(scale(add(A,B),half),scale(perp(chord),ratio))
def enough(seq):
    # Count disjoint intervals scanning from the right.
    lim = K+1
    n = 0
    for a in sorted(seq,key=lambda t:-t.a):
        if a.b < lim:
            lim = a.a
            n += 1
    return n <= 7
def inspect(x,u,branches):
    T = one+x*u
    i = half*(x-u)
    t = (one-i.sq()).root()
    H = (T-(half*x).sq()).root()
    R = i,t
    Z = [None]*8
    Z[2] = zero,zero
    Z[4] = one,zero
    Z[7] = half,(one-half.sq()).root()
    Z[6] = add(Z[4],scale(R,u))
    Z[1] = scale(R,x)
    Z[5] = delta(scale(Z[1],half),scale(perp(R),H))
    # V=Z5-Z4=(u/2)(R-q*JR), q=(x+u/2)/(H+t).
    # Reflect the origin in 45's bisector: Z0=(T-1)V/|V|^2.
    q = (x+half*u)*(H+t).reciprocal()
    Z[0] = scale(delta(R,scale(perp(R),q)), (x+x)*(one+q.sq()).reciprocal())
    Z[3] = left(Z[6],Z[0])
    lows = [x.sq(),u.sq()]
    for a,b in combinations(V,2):
        t = norm(delta(Z[a],Z[b]))
        if (a,b) in D:
            t.join(T)
        elif (a,b) in M:
            t.join(one)
        else:
            lows.append(t.join(low))
    if not enough(lows):
        return []
    live = []
    for a,b in branches:
        try:
            J = left(Z[a],Z[b])
            rest = [norm(delta(J,Z[z])).join(low) for z in V if z not in (a,b)]
            if enough(lows+rest):
                live.append((a,b))
        except Out:
            continue
    return live

counts = Counter()
def cover(x,u,branches,d):
    counts['visits'] += 1
    counts['max_depth'] = max(counts['max_depth'],d)
    try:
        todo = inspect(x,u,branches)
    except Out:
        todo = []
    if not todo:
        counts['leaves'] += 1
        return
    assert d < 36
    if x.b-x.a >= u.b-u.a:
        mid=(x.a+x.b)//2
        cover(Int(x.a,mid),u,todo,d+1)
        cover(Int(mid,x.b),u,todo,d+1)
    else:
        mid=(u.a+u.b)//2
        cover(x,Int(u.a,mid),todo,d+1)
        cover(x,Int(mid,u.b),todo,d+1)
domain=Int(K//128,K)
cover(domain,domain,ordinary,0)
assert counts['visits']==2*counts['leaves']-1
print('reflection chart: closed binary cover',sorted(counts.items()))

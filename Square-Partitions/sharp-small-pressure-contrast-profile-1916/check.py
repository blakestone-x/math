"""Exact local checks for the small-contrast spread profile.  No assertions disabled.

A point (X,Y) represents physical (X,sqrt(3)*Y).  All derivatives and
contact integrals below are rational after extracting exterior angle
terms and multiplying areas by sqrt(3).
"""
from fractions import Fraction as Q
from itertools import product

assert __debug__
h = Q(1, 2)
zero = (Q(0), Q(0))


def mul(k, a):
    return k*a[0], k*a[1]


def sub(a, b):
    return a[0]-b[0], a[1]-b[1]


def dot(a, b):
    return a[0]*b[0]+3*a[1]*b[1]


def solve(n, m, a, b):
    # n.v=a and m.v=b
    D = n[0]*m[1]-n[1]*m[0]
    v = ((a*m[1]-b*n[1])/D, (n[0]*b-m[0]*a)/(3*D))
    assert dot(n, v) == a and dot(m, v) == b
    return v


def velocities(O, D, q, triangles):
    # Unit variation of radius q. First two sites i,j fixed in direction.
    w = {k: int(k == q) for k in O}
    def rhs(a, b):
        return h*((1+D[a]-D[b])*w[a]+(1+D[b]-D[a])*w[b])
    V = {'i': zero, 'j': (rhs('j', 'i'), Q(0))}
    for p, l, r in triangles:
        n, m = sub(O[p], O[l]), sub(O[p], O[r])
        assert dot(n, n) == dot(m, m) == 1 and dot(n, m) == h
        V[p] = solve(n, m, dot(n, V[l])+rhs(p,l), dot(m,V[r])+rhs(p,r))
    return V, w


def area(O, D, V, w, u, labels):
    # Scaled derivative except the outer angle times sqrt(3)*w[u].
    result = Q(0)
    for pos,v in enumerate(labels):
        N = sub(O[v], O[u])
        J = -N[1], N[0]/3
        assert dot(N, N) == 1 and dot(J, J) == Q(1, 3) and dot(N, J) == 0
        def height(j):
            if j < 0 or j >= len(labels):
                return 3*h
            return (1+D[u]+D[v]-2*D[labels[j]])*h
        a, b = -height(pos+1), height(pos-1)
        assert a < b
        U = mul(h*(1+D[u]-D[v]), N)
        def speed(z):
            X = sub(U, mul(-z,J))
            Y = sub(X, N)
            # E_u - E_v plus center-speed correction for the exterior arc.
            return (h*(dot(X,X)+D[u])*w[u] + dot(X,V[u])
                    -h*(dot(Y,Y)+D[v])*w[v] - dot(Y,V[v]) - dot(N,V[u]))
        # Simpson is an identity here: speed is quadratic in z.
        result += (b-a)*(speed(a)+4*speed((a+b)*h)+speed(b))/6
    return result


def pair(x):
    O = {'i':zero, 'j':(Q(1),Q(0)), 'a':(h,h),
         'l':(-h,h), 'b':(3*h,h), 'k':(Q(2),Q(0))}
    D = {p: 1+2*x*(p == 'a') for p in O}
    C = {}
    for q in O:
        V,w = velocities(O,D,q,['aij','lia','bja','kjb'])
        A = area(O,D,V,w,'i','laj')
        B = area(O,D,V,w,'j','iabk')
        if q == 'a':
            assert A == B == (2*x+1)**2*(10*x-13)/18
        C[q] = A-B
        assert isinstance(C[q], Q)
    y = 4*x**3-30*x**2-33*x
    assert C == {'i':(y+59)/9, 'j':-(y+70)/9, 'a':0,
                 'l':-2*(x-1)**2*(4*x+5)/9,
                 'b':(2*x-1)*(8*x**2-2*x-13)/18, 'k':Q(10,9)}
    # Constant parts of the dilation sum and positive sum.
    assert sum(C.values()) == -h
    assert sum(C[q] for q in 'ibk') == (24*x**3-72*x**2-90*x+151)/18
    return 6


def rhombus():
    O = {'i':zero, 'j':(Q(1),Q(0)), 'a':(h,h), 'd':(h,-h)}
    D = {p: Q(1) for p in O}
    deriv = {k:{} for k in O}
    # Lists run clockwise round the named site.
    labels = {'i':'ajd', 'j':'dia', 'a':'ji', 'd':'ij'}
    for q in O:
        V,w = velocities(O,D,q,['aij','dij'])
        for k in O:
            deriv[k][q] = area(O,D,V,w,k,labels[k])
    # The angle terms omitted are pi*sqrt(3) for each ear's own
    # derivative and 2*pi*sqrt(3)/3 for each spine's own derivative.
    for k in O:
        assert sum(deriv[k][q] for q in 'ad') == (Q(38,9) if k in 'ad' else -Q(20,9))
    for q in O:
        s = h*(deriv['a'][q]+deriv['d'][q]-deriv['i'][q]-deriv['j'][q])
        assert s == (Q(29,9) if q in 'ad' else -Q(29,9)-Q(1,4))
    return 16


def local_identities(x, y):
    s = x+h
    f = 5*h*h-x-x*x
    j = 3*h-x-y-(x-y)**2
    assert f-j == -h*h+y*(y+1-2*x)
    assert (3*s-y)*(s-y)-j == 9*h*h+(2*x-2*y+3)*(2*x-y-1)
    assert 6*s*s-(Q(3,2)-x-x*x) == 7*x*(1+x)
    return 3


def sector_check():
    # Independently expand the closed profile formula to first order
    # in tau around 0. Scaled derivatives of coordinates use Y=y/sqrt(3),
    # slopes of angle theta in units of 1/sqrt(3).
    # r'= -1, a'=-1/sqrt(3), T'=-1 at r=1.
    r, a, T = Q(1), h, Q(1)
    dr, da, dT = -1, -Q(1,3), -1
    u = ((2-r)-6*a*r)/(4*T)
    v = (2*(2-r)*a+r)/(4*T)
    w = (3-r)/(12*a+6*r)
    du = (-dr-6*(a*dr+da*r))/(4*T)-u*dT/T
    dv = (2*((2-r)*da-dr*a)+dr)/(4*T)-v*dT/T
    dw = (-dr-w*(12*da+6*dr))/(12*a+6*r)
    assert (u,v,w) == (-h,h,Q(1,6))
    assert (du,dv,dw) == (1,Q(1,3),Q(2,9))
    # sqrt(3)*theta' = sqrt(3)*chord length = 2.
    t1 = Q(2)
    assert 3*((h-u)**2+3*(v-w)**2) == t1**2
    # Remove -sqrt(3)*pi from sqrt(3)*Phi'(0); remaining terms:
    # chordal, ear sector, spine sector, short segments.
    chord = -6*(dw*(h-u)-w*du)
    ear = -2*t1
    spine = -3*h*t1
    segments = t1**3/9
    assert chord+ear+spine+segments == -Q(58,9)
    return chord, ear, spine, segments


def margins():
    # For Z=pi*sqrt(3)/6 use just 9/10 < Z < 23/25:
    # 3.14 < pi < 22/7 and 1.73 < sqrt(3) < 1.74.
    lo,hi = Q(9,10), Q(23,25)
    assert Q(173,100)**2 < 3 < Q(174,100)**2
    assert lo < Q(314,100)*173/600 and Q(22,7)*174/600 < hi
    x = Q(1,10)
    seq = []
    for z in (lo,hi):
        omega = z-Q(1,4)
        b2, b3, b7 = 4*z+Q(3,4), 3*z+1, (9+12*z)/7
        K = 6*z+Q(58,9)
        L = 4*z+(24*x**3-72*x*x-90*x+151)/18
        assert b2-b3 == omega
        arr = [z-7*x*(1+x), 2*z-Q(3,4)-omega,
               z+Q(3,2)-Q(9,4), 2*z+Q(1,2)-(3*h+omega),
               Q(9,4)-z-omega, 3*h-2*omega,
               6*z-b2-omega, b3-omega-b7, K-L, K-2*b2,
               6*z+Q(38,9)-2*b3]
        assert min(arr) > 0
        seq.extend(arr)
    return min(seq)


print('single-radius pair tests', sum(pair(Q(i,12)) for i in (2,3,4,5)))
print('single-radius rhombus tests', rhombus())
grid = [Q(i,4) for i in range(-2,5)]
print('polynomial diagnostics', sum(local_identities(x,y) for x,y in product(grid,repeat=2)))
print('non-pi pieces of scaled profile derivative', *(str(t) for t in sector_check()))
print('minimum rational diagnostic margin', margins())

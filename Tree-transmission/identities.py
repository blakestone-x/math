"""Exact polynomial checks for the transmission gap manuscript. Needs SymPy."""
from sympy import expand, symbols


def same(left, right):
    if expand(left - right) != 0:
        raise ArithmeticError(expand(left - right))


def F(s, a, b):
    top = (a*s*(n-s-1) - a*(a-1)*(n-1)/2 + a*(a-1)*(2*a-1)/6)
    bottom = b*(b+1)*(n-2*s)/2 + b*(b+1)*(b-1)/3
    return top - bottom


def C(s, a, b):
    return d*a + c*(s-b) - F(s, a, b)


b, e, p, q, r, t, ell = symbols("b e p q r t ell")
x, y = 2*b+p+r, 2*e+q+t
n = 2*(x+y+1) + ell
merged = F(x+y,b+p+e+q,b+e)-F(x,b+p,b)-F(y,e+q,e)
same(merged, ell*(2*b*e+2*b*q+2*e*p+b*t+e*r+p*q+p*t+q*r)
     + 2*b*e*(b+e+r+t+2)+2*b*q*(b+r+1)+2*e*p*(e+t+1)
     + b*t*(b+t+2)+e*r*(e+r+2)+p*t*(t+1)+q*r*(r+1))
print("Merge identity (3) verified")

a, s, m, u, A, B = symbols("a s m u A B")
v = m-u
for i in (0, 1):
    for j in (0, 1):
        n, k = 2*m+i, 2*u+j
        c, d = u*(u+j), v*(v+i-j)
        same(F(s,a,a), a*(s-a)*(n-s))
        same(C(s,a,a), (s-a)*(c-a*k+a**2)
             + a*(d-(s-a)*(n-k)+(s-a)**2))
        same(C(s,a,b)-C(s+1,a,b+1), (a-b-1)*(n-2*s-2))
        same(C(m,u,u), 0)
        aa, bb = u, u-int(i == 1 and j == 0)
        same(C(m-1,aa,bb)+C(m+i-1,k-aa,k-1-bb), u*int(i == j))
        if i == j:
            aa, bb = u+A, u+B
            tails = C(m-1,aa,bb)+C(m+i-1,k-aa,k-1-bb)-u
            if i == 0:
                same(tails, 2*v*A**2+(2*u+1)*B*(B+1))
                same(C(m-2,aa,bb)+C(m,k-aa,k-1-bb)-u,
                     2*v*A**2+2*A+(B+1)*((2*u+1)*B+4*u))
            else:
                same(tails, 2*v*A*(A-1)+A+(2*u+1)*B*(B+1)+B**2)
print("Equal counts (4), extension, neutral leaf table and examples verified")


# A direct distance calculation for the six trees of order six and
# the path, central tripod and end fork over a wider range of orders.
def spider(arms):
    g = [[]]
    for length in arms:
        v = 0
        for _ in range(length):
            g[v].append(len(g))
            g.append([v])
            v = len(g)-1
    return g


def indices(g):
    tr = []
    for source in range(len(g)):
        queue = [source]
        dist = {source: 0}
        for v in queue:
            for w in g[v]:
                if w not in dist:
                    dist[w] = dist[v]+1
                    queue.append(w)
        tr.append(sum(dist.values()))
    n = len(g)
    tr.sort()
    out = [0]
    for i in range(n//2):
        out.append(out[-1] + tr[-1-i]-tr[i])
    ht = (n-1)*(sum(tr)//2)+sum((2*i-n+1)*x for i,x in enumerate(tr))
    return out, ht


six = [(5,), (1,1,3), (1,2,2), (1,1,1,1,1), (1,1,1,2)]
ties = [indices(spider(arms))[0][3] for arms in six]
ties.append(indices([[1,2,3],[0,4,5],[0],[0],[1],[1]])[0][3])
if ties[:3] != [max(ties)]*3 or max(ties[3:]) >= max(ties):
    raise ValueError(ties)
print("D_3 at order six (path, two tied tripods, other trees):", ties)

for n in range(4, 181):
    path, ht = indices(spider((n-1,)))
    fork, ht_fork = indices(spider((1,1,n-3)))
    same(ht-ht_fork, 2*n*n-13*n+25)
    if n >= 7:
        central, _ = indices(spider((1,n//2-1,n-n//2-1)))
        for k in range(2,n//2+1):
            gap = min(n-6,k*k//4+(k//2 if n%2 == k%2 else 0))
            same(path[k]-max(central[k],fork[k]), gap)
print("Direct distance checks of examples through order 180 passed")

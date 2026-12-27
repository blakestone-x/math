"""Check the 14-room example and the box embedding in the accompanying draft.

Python 3 standard library. Network checks use exact rationals. Box intersections
and conductance checks use floating point with tolerances stated in the code.
No discretization of the continuum heat equation is used.
"""
from fractions import Fraction as Q
from itertools import combinations
from math import sqrt, prod


def check(truth, message):
    if not truth:
        raise RuntimeError(message)


def eye(n):
    return [[Q(i == j) for j in range(n)] for i in range(n)]


def multiply(a, b):
    return [[sum(x*y for x, y in zip(row, col)) for col in zip(*b)] for row in a]


def solve(a, b):
    rows = [list(row)+[v] for row, v in zip(a, b)]
    for i in range(len(a)):
        k = next(k for k in range(i, len(a)) if rows[k][i])
        rows[i], rows[k] = rows[k], rows[i]
        rows[i] = [x/rows[i][i] for x in rows[i]]
        for j in range(len(a)):
            if j != i:
                rows[j] = [x-rows[j][i]*y for x, y in zip(rows[j], rows[i])]
    return [r[-1] for r in rows]


def matrix(hot):
    a, b = Q(23,16), Q(70,47)
    edges = {(6,9):2, (9,10):a, (10,11):a, (11,12):a, (7,13):b}
    for i in range(3):
        edges[i,3+i] = 2
        edges[i,6+i] = 2 if hot else 1
        edges[i,6+(i+1)%3] = 1 if hot else 2
    ground = {8:2,12:a,13:b}
    mat = [[Q() for _ in range(14)] for _ in range(14)]
    for (i,j), c in edges.items():
        mat[i][i] += c
        mat[j][j] += c
        mat[i][j] = mat[j][i] = -Q(c)
    for i, c in ground.items():
        mat[i][i] += c
    for i in range(14):
        check(sum(i in e for e in edges)+int(i in ground)<=3, 'degree')
    return mat, edges, ground


def graph():
    hot, edges, ground = matrix(True)
    cool, edges2, ground2 = matrix(False)
    check(edges.keys()==edges2.keys() and ground==ground2, 'topology')
    q = eye(14)
    # (I+2Z)(2I+Z)^-1 = (2I+2Z-Z^2)/3
    for off in (0,3):
        for i in range(3):
            for j in range(3):
                q[off+i][off+j] = Q([2,2,-1][(j-i)%3],3)
    check(multiply(q,list(zip(*q)))==eye(14), 'orthogonal')
    check(all(sum(row)==1 for row in q), 'constant')
    check(all(q[i]==eye(14)[i] for i in ground), 'individual contacts')
    check(multiply(q,hot)==multiply(cool,q), 'conjugacy')
    xh, xc = [solve(m,[Q(1)]*14) for m in (hot,cool)]
    check(max(xh)==Q(104,15) and max(xc)==Q(32,5), 'peaks')
    print('Exact graph checks passed for 14 rooms and',len(edges),'links.')
    print('Peaks',max(xh),max(xc),'ratio',max(xh)/max(xc))
    return edges, ground


def routing(edges, ground, r):
    boxes = [((4*i,0.,0.),(4*i+1,1.,1.)) for i in range(14)]
    expected = {}
    slots = [0]*14
    for b in ground.values():
        check(sqrt(r*float(b)) < 1, 'floor patch fits')
    widths, residuals = [], []
    for e, ((i,j),c) in enumerate(edges.items(),1):
        slots[i] += 1
        slots[j] += 1
        x, y = [4*k+slots[k]/5 for k in (i,j)]
        z = 2+e
        points = [(x,.5,1.),(x,.5,z),(x,1.5,z),(y,1.5,z),(y,.5,z),(y,.5,1.)]
        length = 2*(z-1)+2+abs(x-y)
        a = sqrt(4*r**4+r*r*length)-2*r*r
        widths.append(a)
        chain = [i]
        runs = 0.
        for m,(p,q) in enumerate(zip(points,points[1:])):
            axis, = [k for k in range(3) if p[k]!=q[k]]
            lo, hi = [v-a/2 for v in p], [v+a/2 for v in p]
            start, end = p[axis], q[axis]
            sign = 1 if end>start else -1
            lo[axis], hi[axis] = sorted((start+sign*(m>0)*a/2,end-sign*(m<4)*a/2))
            runs += hi[axis]-lo[axis]
            chain.append(len(boxes))
            boxes.append((lo,hi))
            if m<4:
                chain.append(len(boxes))
                boxes.append(([v-a/2 for v in q],[v+a/2 for v in q]))
        chain.append(j)
        for s,t in zip(chain,chain[1:]):
            expected[tuple(sorted((s,t)))] = a*a
        # Physical length r*runs, area (r*a)^2 and room capacity r^3.
        ratio = float(c)*(r*a)**2/(r*runs)/r**3
        residuals.append(abs(ratio-float(c)))
    check(max(residuals)<1e-11, 'straight conductance')
    for i,j in combinations(range(len(boxes)),2):
        (l,h),(m,n) = boxes[i],boxes[j]
        overlap = [min(h[k],n[k])-max(l[k],m[k]) for k in range(3)]
        check(min(overlap)<=1e-11, 'disjoint interiors')
        if min(overlap)>=-1e-11:
            lengths = [a for a in overlap if a>1e-11]
            if len(lengths)==2:
                area = expected.pop((i,j),0.)
                check(area>0 and abs(prod(lengths)/area-1)<1e-8,'full intended face')
            else:
                # Along the inside ridge of a bend the two runs share an edge.
                check(i>=14 and j==i+2 and (i-14)//9==(j-14)//9, 'unexpected ridge')
    check(not expected, 'missing face joins')
    print(f'r={r:g}, {len(boxes)} boxes, verified face joins and disjoint interiors')
    print(f'  physical passage widths {min(widths)*r:.8g} to {max(widths)*r:.8g}')
    print(f'  largest straight conductance error {max(residuals):.3g}')



def check_path():
    """Exact endpoints for the dense switches and numerical angular interpolation."""
    from math import atan2, pi, sin, cos
    worst = 0.
    def transp(a):
        return list(zip(*a))
    for d in (Q(1,8), Q(1,16), Q(1,32), Q(1,64)):
        # Each corresponds to H = d^-2.
        grid = []
        for hot in [False, True]:
            p = [[Q(1,2)+Q(3,2)*(
                 (1+hot*d)*(i==j)+(1+(1-hot)*d)*((i+1)%3==j)
                 )/(2+d) for j in range(3)] for i in range(3)]
            check(all(sum(row)==3 for row in p), 'row sums')
            check(all(sum(row)==3 for row in transp(p)), 'column sums')
            grid.append(p)
        gram = multiply(transp(grid[0]),grid[0])
        check(gram==multiply(transp(grid[1]),grid[1]), 'common Gram matrix')
        lam = (1+d+d*d)/(4*(2+d)**2)
        check(gram[0][0]-gram[0][1]==9*lam,'exact scalar')
        b=1/(1+3*(5+Q(1,3))*(1-lam))
        check((1-b)/(5+Q(1,3))==3*b*(1-lam), 'harmonic cancellation')
        def angle(row):
            a,b,c = row
            return atan2(sqrt(3)*(b-c)/2, a-(b+c)/2)
        angles = [angle(p[0]) for p in grid]
        check(abs(angles[1]-angles[0])<2*float(d),'angular speed')
        for step in range(101):
            theta = angles[0]+(angles[1]-angles[0])*step/100
            row = [1+2*sqrt(lam)*cos(theta-2*pi*j/3) for j in range(3)]
            check(min(row)>.25 and max(row)<2, 'interior')
            p = [[row[(j-i)%3] for j in range(3)] for i in range(3)]
            g=multiply(transp(p),p)
            worst=max(worst,max(abs(g[i][j]-float(gram[i][j]))
                                for i in range(3) for j in range(3)))
            if step in (0,100):
                check(max(abs(v-float(q)) for v,q in zip(row,grid[step//100][0]))<1e-12,
                      'endpoint interpolation')
    check(worst < 1e-12, 'arc Gram preservation')
    print('Dense switches passed exact endpoint and harmonic tests at four depths.')
    print(f'Largest Gram error over 404 arc samples {worst:.3g}')


if __name__=='__main__':
    check_path()
    e,g = graph()
    for width in (.001,.0002):
        routing(e,g,width)

"""Independent exact test data for the network pressure formulas. SymPy 1.14."""
from itertools import combinations
from sympy import Matrix, Rational as Q, pi, simplify, sqrt, symbols, cos, sin, together


def zero(x):
    assert simplify(together(x)) == 0, x


def polygon(forces):
    # Successive physical force vectors in counterclockwise order.
    x = Matrix([0, 0])
    area2 = 0
    for w in map(Matrix, forces):
        y = x + w
        area2 += x[0] * y[1] - y[0] * x[1]
        x = y
    for a in x:
        zero(a)
    return simplify(area2 / 2)


def regular(m):
    angles = [2*pi*k/m for k in range(m)]
    shoelace = polygon([(cos(t), sin(t)) for t in angles])
    mass = 0
    for a, b in combinations(angles, 2):
        d = min(b-a, 2*pi-b+a)
        mass += (pi-d)*sin(d)/(2*pi)
    zero(mass - shoelace)
    return shoelace


def check(name, data, outer, vertex, equality):
    # data entries: multiplicity, area, pressure, weighted perimeter.
    M = sum(n*A for n, A, p, P in data)
    total = (outer + sum(n*P for n, A, p, P in data))/2
    zero(2*sum(n*A*p for n, A, p, P in data) - total)
    mass = sum(n*A*p*p for n, A, p, P in data)
    zero(mass + vertex - sum(n*p*P for n, A, p, P in data)/2)
    budget = sum(n*P*P/A for n, A, p, P in data)
    zero(sum(n*A*(4*p-P/A)**2 for n, A, p, P in data) + 16*vertex - budget)
    slack = simplify(together(budget - 16*vertex - outer**2/M))
    if equality:
        zero(slack)
    else:
        # The squared-mean remainder vanishes only for a common value.
        assert len(data) == 2
        _, A, p, P = data[0]
        _, B, q, U = data[1]
        diff = simplify(together(4*p-P/A-4*q+U/B))
        assert diff != 0
        zero(slack - data[0][0]*data[1][0]*A*B*diff**2/M)
    print(name, "vertex area", simplify(vertex), "equality (2a)", equality)


H = sqrt(3)
triple = regular(3)
four = regular(4)
zero(triple-H/4)
zero(four-1)

check("disk", [(1, pi, 1, 2*pi)], 2*pi, 0, True)
for d, h, w, angle in [(Q(1, 2), H/2, 1, 4*pi/3),
                       (Q(3, 5), Q(4, 5), 5, symbols("theta"))]:
    zero(d*d+h*h-1)
    vertex = polygon([(w*h, w*d), (-w*h, w*d), (0, -2*w*d)])
    check("two lobes", [(2, (angle+2*d*h)/2, w, w*angle+(2*w*d)*(2*h))],
          2*w*angle, 2*vertex, True)
check("nested", [(1, 17*pi, Q(1, 3), 14*pi), (1, pi, Q(4, 3), 2*pi)],
      12*pi, 0, False)

R = H-1
angle = 5*pi/6
zero(2*R*sin(angle/2)-sqrt(2))
A = Q(1, 2)+R**2*(angle-sin(angle))/2
check("fourfold", [(4, A, 1/R, 2+R*angle)], 4*R*angle, four+4*triple, True)

R = 2*(H-1)
zero(2*R*sin(pi/4)-8*sin(pi/12))
a = Q(1, 4)+(-pi/6+sin(pi/6))/2
b = 4+R**2*(pi/2-sin(pi/2))/2
q = 1/R
assert (q-1).is_negative
check("negative center", [(1, 12*a, q-1, 2*pi), (12, b-a, q, 6+pi/6+R*pi/2)],
      12*R*pi/2, 24*triple, False)

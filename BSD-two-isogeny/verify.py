"""Exhaust the squareclass fibers, quartics and composed maps over seven small fields."""


def points(p, a, b):
    return {None} | {(x, y) for x in range(p) for y in range(p)
                     if (y*y - x*(x*x + a*x + b)) % p == 0}


def phi(p, b, pt):
    if pt is None or pt[0] == 0:
        return None
    x, y = pt
    inv = pow(x, -1, p)
    z = y*inv % p
    return z*z % p, z*(x-b*inv) % p


def double(p, a, b, pt):
    if pt is None or pt[1] == 0:
        return None
    x, y = pt
    slope = (3*x*x+2*a*x+b) * pow(2*y, -1, p) % p
    xd = (slope*slope-a-2*x) % p
    return xd, (slope*(x-xd)-y) % p


def main():
    curves = point_tests = quartics = 0
    for p in (3, 5, 7, 11, 13, 17, 19):
        squares = {x*x % p for x in range(p)}
        for a in range(p):
            for b in range(1, p):
                dual = (a*a-4*b) % p
                if dual == 0:
                    continue
                curves += 1
                source = points(p, a, b)
                target = points(p, -2*a, dual)
                image = {phi(p, b, pt) for pt in source}
                predicted = {pt for pt in target if pt is None or
                             (pt[0] != 0 and pt[0] in squares) or
                             (pt[0] == 0 and dual in squares)}
                assert image == predicted
                for pt in source:
                    q = phi(p, dual, phi(p, b, pt))
                    scaled = None if q is None else (q[0]*pow(4, -1, p) % p,
                                                     q[1]*pow(8, -1, p) % p)
                    assert scaled == double(p, a, b, pt)
                    point_tests += 1
                xs = {pt[0] for pt in source if pt is not None and pt[0] != 0}
                for d in range(1, p):
                    e = b*pow(d, -1, p) % p
                    # The projective charts are v=0 and v=1.
                    cover = d in squares or any((d*t**4 + a*t*t + e) % p in squares
                                                for t in range(p))
                    classified = (d in squares or e in squares or
                                  any(x*pow(d, -1, p) % p in squares for x in xs))
                    assert cover == classified
                    quartics += 1
    print(f"Exact image sets agree for all {curves} nonsingular models over F_3,F_5,F_7,F_11,F_13,F_17,F_19.")
    print(f"Dual composition agrees with tangent doubling at all {point_tests} rational points, including infinity.")
    print(f"Both quartic charts agree with the squareclass test in {quartics} cases.")


if __name__ == '__main__':
    main()

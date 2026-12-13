"""Exact diagnostics for the two-pin rare-distance argument, Python 3."""
from fractions import Fraction as F


def ledger():
    a = F(69, 158)
    s = F(15, 158)
    h = F(30, 158)
    eps = F(1, 5000)
    assert a-F(317, 734) == F(140, 28993) and a-F(10, 23) == F(7, 3634)
    assert h == 5*(a+s)/14 and (a-s)/2 < h
    assert 0 < s < F(1, 4) < a < F(1, 2)
    assert F(2, 7)+(5-3)*F(5, 14) == 1  # log power of eta
    for z, r, R in [(F(1, 9), F(1, 2), F(3, 5)),
                    (F(1, 5), F(3, 5), F(3, 4))]:
        assert z < F(1, 4) and 2*a-z-1 < 0
        line = (3*(a-z)/2-r, R+a-1-z, -r)
        assert all(x < 0 for x in line)
        assert 2+z-r < 2
        ellipse = []
        for rho in [r, R]:
            W = 2+z-rho
            V = 1+(a+z)/2
            den = 2+z
            ellipse += [(2*V+2*W+rho)/3-den,
                        V/2+7*W/8+rho/8-den+2*eps,
                        V+rho-den, W-den]
        assert all(x < 0 for x in ellipse)
        print("shell", z, "largest exponents: lines", max(line),
              "ellipses", max(ellipse))
    # Full pool, including all terms of the conic incidence inequality.
    assert 2*a-s-1 < 0
    M, V = 1+2*s, 1+a+s
    costs = [a, F(0), 1-M/2, F(2, 3)-M/6, F(10, 21)-M/21+2*eps]
    powers = [V-2+x for x in costs]
    assert powers[3] == 0 and all(x < 0 for i, x in enumerate(powers) if i != 3)
    conic_log = -F(7, 2)+F(10, 3)
    assert conic_log == -F(1, 6)
    print("main conic exponents:", *powers, "critical log:", conic_log)
    # T(z) = (qL)^((3+z)/2) H^z eta^((1+z)/2)
    # with H << X/(ns), t=2sqrt(n), eta << n^h L.
    terms = [(F(1), a), (F(1), F(1,6)+F(1,4)),
             (F(0), (a-1)/2), (F(3,4), 3*a/4),
             (F(1,4), F(0)), (F(2), F(1))]
    motion = [(a-1-s)*z+h*(1+z)/2+extra for z,extra in terms]
    assert motion == [-F(5,158),-F(49,948),-F(59,316),F(0),-F(29,632),-F(5,158)]
    assert motion[3] == 0 and all(x < 0 for i,x in enumerate(motion) if i != 3)
    lg = F(15,8)-3*F(3,2)-5*F(3,4)+F(7,8)
    qpower = F(15,8)-4*F(3,4)
    assert lg == -F(11,2) and qpower == -F(9,8)
    print("motion exponents:", *motion, "critical log:", lg, "q:", qpower)
    print("power improvement over 317/734:", a-F(317,734))
    print("power margin over 10/23:", a-F(10,23))


if __name__ == "__main__":
    if not __debug__:
        raise SystemExit("Run with assertions enabled.")
    ledger()

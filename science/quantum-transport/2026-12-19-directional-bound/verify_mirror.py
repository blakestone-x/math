"""Exact rational checks for the two mirror constructions."""

from fractions import Fraction as Q

if not __debug__:
    raise RuntimeError("Enable assertions")

sl, sh = Q("0.7071067811865475"), Q("0.7071067811865476")
pl, ph = 2*sl-1, 2*sh-1
assert 2*sl**2 < 1 < 2*sh**2


def gain(r, p):
    return -6*r*r+4*r**3 + p**2*(3*r-6*r*r+4*r**3)


def lower(m, first, other, r):
    assert m >= 1 and 0 < first <= Q("0.32") and other > 0
    assert 0 < r < Q("0.05")
    b = first+(m-1)*other
    assert b < sl
    # The integrated outer reward uses the function s^3-(s-b)^3,
    # increasing on s>b. The displayed costs are rational.
    return (2+gain(r, pl)+2*pl**2*(sl**3-(sl-b)**3)
            -(first**3 + (m-1)*other**3)/2
            -3*first**3*r/(2*(first+r)))


def main():
    rows = [
        (1, "0.30582521", "0.1", "0.02914280", "2.09025885"),
        (2, "0.20012296", "0.22970516", "0.03471358", "2.11175353"),
        (5, "0.09156930", "0.11821104", "0.03757365", "2.12596507"),
        (10, "0.04443971", "0.06492213", "0.03799396", "2.12948519"),
        (32, "0.01228584", "0.02157353", "0.03805920", "2.13082159"),
    ]
    for m, first, other, r, target in rows:
        assert lower(m, Q(first), Q(other), Q(r)) > Q(target)
        print(f"probes {2*m+2:2d}  certified > {target}")
    lo, hi = Q("0.0380602337443566"), Q("0.0380602337443567")
    assert (1-2*lo)**2*(1+pl**2) > 1 > (1-2*hi)**2*(1+ph**2)
    low = 2-2*hi+pl/2
    high = 2-2*lo+ph/2
    assert Q("2.13098631369783") < low < high < Q("2.13098631369784")
    print("mirror supremum between 2.13098631369783 and 2.13098631369784")


if __name__ == "__main__":
    main()

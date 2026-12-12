"""Evaluate the seventh greedy B_h term for any positive order, exactly.
python3 evaluate.py 244 245 246 1000000000000
python3 evaluate.py --check   # Compare against the digit expansion
"""
from pathlib import Path
import sys

HERE = Path(__file__).resolve().parent
TABLE = [tuple(map(int, s.split())) for s in
         (HERE / "polynomials.txt").read_text().splitlines()[1:]]
PREFIX = [int(s.split()[-1]) for s in (HERE / "../terms.txt").read_text().splitlines()]


def seventh(h):
    if type(h) is not int or h < 1:
        raise ValueError("order must be a positive integer")
    if h < 92:
        return PREFIX[h - 1]
    r, *coefficients = TABLE[h % 300]
    if r != h % 300 or len(coefficients) != 7:
        raise ValueError("bad row")
    z = 0
    for a in coefficients:
        z = h*z + a
    y, rem = divmod(z, 27000)
    if rem:
        raise ArithmeticError("nonintegral output")
    return y


if __name__ == "__main__":
    if sys.argv[1:] == ["--check"]:
        import arithmetic as a
        for h, x in enumerate(PREFIX, 1):
            a.require(seventh(h) == x, h)
        for H in a.RAYS:
            for n in a.N:
                a.require(seventh(H + 300*n) == a.data(H, n)[2], H, n)
        print("All 246 initial values and all 300 polynomial identities agree.")
    elif len(sys.argv) > 1:
        for argument in sys.argv[1:]:
            h = int(argument)
            print(h, seventh(h))
    else:
        sys.exit(__doc__)

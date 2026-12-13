"""Evaluate the eighth greedy term for h >= 15000 from polynomials.txt."""
from pathlib import Path
import sys

ROWS = [tuple(map(int, line.split())) for line in
        Path(__file__).with_name("polynomials.txt").read_text().splitlines()[1:]]


def eighth(h):
    if type(h) is not int or h < 15000:
        raise ValueError("This formula is certified only for integer h >= 15000")
    r, *p = ROWS[h % 600]
    if r != h % 600 or len(p) != 8:
        raise ValueError("Bad polynomial row")
    x = 0
    for c in p:
        x = h*x+c
    y, rem = divmod(x, 4050000)
    if rem:
        raise ArithmeticError(h)
    return y


if __name__ == "__main__":
    if len(sys.argv) < 2:
        sys.exit(__doc__)
    for arg in sys.argv[1:]:
        print(int(arg), eighth(int(arg)))

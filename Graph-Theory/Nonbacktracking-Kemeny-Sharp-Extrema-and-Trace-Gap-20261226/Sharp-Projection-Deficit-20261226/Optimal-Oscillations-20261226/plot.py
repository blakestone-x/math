"""Produce the TikZ curve of the limiting residual. Display only."""
from math import log2, sqrt
from range_certificate import cells

plans = {s: [(float(a), float(b), float(c)) for a, b, c in cell.values()]
         for s, cell in cells()}


def value(x):
    s = min(int(x), 89)
    r = x-s
    squares = 89-s+(1+r)**2+4*(s-45)
    u = sum((x*2**j-round(x*2**j))**2/4**j for j in range(24))
    scaled = min(c+b*r+a*r*r for a,b,c in plans[s])
    return (log2(1.5)-28/9 + 4*(1-45/x) - 2*log2(x)
            + (scaled-2*(squares+u))/x**2)


if __name__ == "__main__":
    samples = sorted([45+j/32 for j in range(45*32+1)] + [48+16*sqrt(6)])
    print(r"\draw[sea,line width=1.1pt] plot coordinates {")
    for x in samples:
        print(f"({(x-45)*0.28:.6f},{(value(x)+6.92)*28:.6f})")
    print("};")

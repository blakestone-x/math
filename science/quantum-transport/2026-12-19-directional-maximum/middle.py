"""Exact integer verification of the middle region. Requires Python 3.11+, GNU C++17."""
import argparse
from fractions import Fraction as Q
from pathlib import Path
import subprocess
import sys
from tempfile import TemporaryDirectory

if not __debug__:
    raise RuntimeError("Use Python without -O.")

here = Path(__file__).resolve().parent
S = 2**55
D = 2048
T = 2**120

def grid():
    """F, A and B on nonnegative multiples of 1/D, absolute error at most 1/S."""
    term = val = Q(1)
    for j in range(1,14):
        term *= Q(-1,j*D)
        val += term
    q = int(val*T)
    assert val-term < Q(q+1,T)
    yield f"{42*D+1}\n"
    lo = hi = T
    for i in range(42*D+1):
        # Enclose F(z) and the first 80 terms of Li_1(F) and Li_2(F).
        a = lo*T//(T+lo)
        b = -((-hi*T)//(T+hi))
        x,y = a,b
        l,r,u,v = 0,0,0,0
        for j in range(1,81):
            l += x//j
            r += -(-y//j)
            u += x//(j*j)
            v += -(-y//(j*j))
            x = x*a//T
            y = -(-y*b//T)
        r += T>>80
        v += T>>80
        u += l*l//(2*T)
        v += -(-r*r//(2*T))
        def near(m,n):
            h = (m*S+T//2)//T
            assert (h-1)*T <= m*S <= n*S <= (h+1)*T
            return h
        yield f"{near(a,b)} {-near(l,r)} {-near(u,v)}\n"
        if i==42*D:
            assert 2*hi*S<T
        lo = lo*q//T
        hi = -(-hi*(q+1)//T)
    assert 2*hi*S < T  # F, log(1+exp(-z)) and |Li_2(-exp(-z))| on z >= 42.


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--contacts",type=Path,default=here.parent/"2026-12-19-contacts")
    args = parser.parse_args()
    sys.path.insert(0,str(args.contacts.resolve()))
    from heat_intervals import benchmark
    _,heat = benchmark()
    assert 1 < heat.lo <= heat.hi < Q("1.5209250685")
    # Half moments 2 log(2) and pi^2/2 of |F''| on [0,infinity).
    from heat_intervals import positive
    _,log2,li = positive(Q(0))
    assert Q("1.38629") < 2*log2.lo <= 2*log2.hi < Q("1.38630")
    assert 6*li.hi < Q("4.93481") and li.lo>0 and 4*li.hi < Q("3.289869")
    # The two tails beyond |x|=112, with four prices of pairwise spread <= 8+2.5|x|.
    term = val = Q(1)
    for j in range(1,150):
        term *= Q(31,j)
        val += term
    assert S*26*(8+290) < 11000000*val
    print("Checked heat, moments and uniform tails.",flush=True)
    payload = ''.join(grid()) + (here/"choices.txt").read_text()
    print("Checked grid of Fermi integrals.",flush=True)
    with TemporaryDirectory() as folder:
        binary = Path(folder)/"middle"
        subprocess.run(["g++","-std=c++17","-O3","-Wall","-Wextra","-Wconversion",
                        "-fsanitize=undefined","-fno-sanitize-recover=all",
                        str(here/"middle.cpp"),"-o",str(binary)],check=True)
        subprocess.run([str(binary)],input=payload,text=True,check=True)
    print("Passed. All states outside the delegated local cube are excluded in the middle region.")


if __name__=="__main__":
    main()

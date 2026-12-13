#!/usr/bin/env python3
"""Directed continuum certificate for lambda(sqrt(t)) > 1.

Thirteen tangent cells cover 37973/10000 <= t <= 344.  Mesh sizes increase
from 2000 to 5000 near the high-radius end.  Endpoint Schur complements use
directed Decimal intervals; Loewner concavity of the uneliminated lift
propagates endpoint positivity across every parameter cell.
"""
from __future__ import annotations

import argparse
from fractions import Fraction as F
import hashlib
from pathlib import Path
import sys

HERE = Path(__file__).resolve().parent
CORE = HERE
PINNED = {
    "prototype_hermite_complementarity.py":
        "68da8a3981ff349bee08f4ab489ba53ab1055db5e347bbaad32910f27b8a56d0",
    "exact_lower_cell_3p7.py":
        "7aac85935d228ced463bde64203c9b62deb5cb42a471206ee33caf8bbc7c7e3d",
}
TARGET = F(1)
POINTS = (F(37973,10000),F(8),F(15),F(30),F(55),F(90),F(140),F(190),
          F(230),F(260),F(280),F(300),F(320),F(344))
MESHES = (2000,2000,2000,2000,2000,2000,2000,2000,2000,3000,3000,4000,5000)
CELLS = tuple((a,b,(a+b)/2,n) for a,b,n in zip(POINTS[:-1],POINTS[1:],MESHES))

def sha256(path: Path) -> str:
    return hashlib.sha256(path.read_bytes()).hexdigest()

def check_dependencies() -> None:
    for name, expected in PINNED.items():
        got = sha256(CORE/name)
        if got != expected:
            raise RuntimeError(f"dependency hash mismatch for {name}: {got} != {expected}")

def branch_counts(core, n: int, left: F, right: F, tau: F) -> dict[str,int]:
    ra, rb = F(17310783,10**8), F(17310785,10**8)
    sb = F(1874016010,10**10)
    ba, bb = F(155969842,10**8), F(155969843,10**8)
    nodes = core.make_nodes(n, rb, sb)
    counts = {"negative":0,"positive":0,"crossing":0}
    for j,(a,b) in enumerate(zip(nodes[:-1],nodes[1:])):
        if j == 0 or j == len(nodes)-2:
            continue
        xleft = a if b <= F(1,2) else 1-b
        xright = b if b <= F(1,2) else 1-a
        if xright <= ra: phase = "outer"
        elif xright <= rb: phase = "outer_to_free"
        elif xright <= sb: phase = "free_or_central"
        else: phase = "central"
        upper = core.potential_upper(xleft,phase,ra,rb,ba,bb)
        chi = a >= F(1,3) and b <= F(2,3)
        weight = upper + (TARGET if chi else 0)
        coefficient = lambda t: (2*tau-8*weight)*t-tau*tau
        c0,c1 = coefficient(left),coefficient(right)
        if c0 < 0 and c1 < 0: counts["negative"] += 1
        elif c0 >= 0 and c1 >= 0: counts["positive"] += 1
        else: counts["crossing"] += 1
    assert sum(counts.values()) == len(nodes)-3
    mass = lambda t: 2*tau*t-tau*tau
    h = nodes[1]-nodes[0]
    eta = h*h/(F(314159,100000)**2)
    for endpoint in (left,right):
        wall_gamma = (1-F(4,3)*endpoint*h*h
                      +min(mass(endpoint),F(0))*eta*eta)
        assert wall_gamma > 0
    return counts

def main() -> None:
    ap = argparse.ArgumentParser()
    ap.add_argument("--precision",type=int,default=100)
    ap.add_argument("--cell",type=int,choices=range(len(CELLS)))
    args = ap.parse_args()
    if args.precision < 80: raise ValueError("precision below 80 is unsupported")
    check_dependencies()
    sys.path.insert(0,str(CORE))
    import exact_lower_cell_3p7 as directed  # noqa: PLC0415
    import prototype_hermite_complementarity as assembly  # noqa: PLC0415
    directed.PREC = args.precision
    directed.check_pi_lower()
    indices = [args.cell] if args.cell is not None else range(len(CELLS))
    for index in indices:
        left,right,tau,n = CELLS[index]
        for endpoint in (left,right):
            assert endpoint**2-(2*tau*endpoint-tau**2) == (endpoint-tau)**2
        counts = branch_counts(assembly,n,left,right,tau)
        lhs = directed.certify_tangent_endpoint(n,left,tau,TARGET)
        rhs = directed.certify_tangent_endpoint(n,right,tau,TARGET)
        assert lhs[0] == rhs[0]
        print("PASS cell",index,left,right,"tau",tau,"n",n,"branches",counts)
        print(" left min pivot",lhs[1]); print(" left min determinant",lhs[2]); print(" left max width",lhs[3])
        print(" right min pivot",rhs[1]); print(" right min determinant",rhs[2]); print(" right max width",rhs[3])
    print("PASS union: lambda(sqrt(t)) > 1 for 37973/10000 <= t <= 344")

if __name__ == "__main__": main()

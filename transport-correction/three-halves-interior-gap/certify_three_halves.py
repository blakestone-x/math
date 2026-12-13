#!/usr/bin/env python3
"""Directed endpoint certificate candidate for lambda(sqrt(t)) > 3/2."""
from __future__ import annotations

import argparse
from fractions import Fraction as Q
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
TARGET = Q(3, 2)
POINTS = (Q(37973,15000),Q(5),Q(10),Q(20),Q(35),Q(60),Q(100),Q(150),
          Q(200),Q(250),Q(280),Q(320),Q(360),Q(390),Q(450),Q(499))
MESHES = (2000,)*9+(3000,4000,5000,6000,8000,10000)
CELLS = tuple((a,b,(a+b)/2,n) for a,b,n in zip(POINTS[:-1],POINTS[1:],MESHES))


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--cell",type=int,choices=range(len(CELLS)))
    ap.add_argument("--precision",type=int,default=160)
    args = ap.parse_args()
    if args.precision < 160: raise ValueError("precision below 160 is unsupported")
    for name,expected in PINNED.items():
        got=hashlib.sha256((CORE/name).read_bytes()).hexdigest()
        if got != expected: raise RuntimeError((name,got,expected))
    sys.path.insert(0,str(CORE))
    import exact_lower_cell_3p7 as directed
    directed.PREC=args.precision; directed.check_pi_lower()
    indices=[args.cell] if args.cell is not None else range(len(CELLS))
    for i in indices:
        a,b,tau,n=CELLS[i]
        rows=[]
        for t in (a,b):
            assert t*t-(2*tau*t-tau*tau)==(t-tau)**2
            rows.append(directed.certify_tangent_endpoint(n,t,tau,TARGET))
        print("PASS directed cell",i,a,b,"tau",tau,"n",n)
        for t,row in zip((a,b),rows):
            print(" endpoint",t,"min pivot",row[1],"min determinant",row[2],"max width",row[3])
    print("PASS selected alpha=3/2 directed cells")


if __name__ == "__main__": main()

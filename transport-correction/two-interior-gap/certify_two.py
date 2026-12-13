#!/usr/bin/env python3
"""Outward-rounded endpoint certificate for the coefficient-two cover."""

from argparse import ArgumentParser
from fractions import Fraction as Q
from pathlib import Path
import hashlib
import sys

HERE = Path(__file__).resolve().parent
PINNED = {
    "prototype_hermite_complementarity.py":
        "68da8a3981ff349bee08f4ab489ba53ab1055db5e347bbaad32910f27b8a56d0",
    "exact_lower_cell_3p7.py":
        "7aac85935d228ced463bde64203c9b62deb5cb42a471206ee33caf8bbc7c7e3d",
}

ALPHA = Q(2)
POINTS = (
    Q(37973,20000),Q(4),Q(8),Q(15),Q(25),Q(40),Q(60),Q(90),
    Q(130),Q(180),Q(230),Q(280),Q(330),Q(380),Q(430),Q(455),
    Q(480),Q(505),Q(530),Q(555),Q(580),Q(600),Q(620),Q(640),Q(657),
)
MESHES = (2000,)*11 + (4000,5000,6000,8000,9000,10000,12000,
                           14000,16000,18000,20000,22000,24000)
CELLS = tuple((a,b,(a+b)/2,n)
              for a,b,n in zip(POINTS[:-1],POINTS[1:],MESHES))
assert len(CELLS)==24


def main():
    ap=ArgumentParser()
    ap.add_argument("--cell",type=int,choices=range(len(CELLS)))
    ap.add_argument("--precision",type=int,default=300)
    args=ap.parse_args()
    if args.precision<240:
        raise ValueError("precision below 240 is unsupported")
    for name,expected in PINNED.items():
        got=hashlib.sha256((HERE/name).read_bytes()).hexdigest()
        if got!=expected: raise RuntimeError((name,got,expected))
    sys.path.insert(0,str(HERE))
    import exact_lower_cell_3p7 as directed
    directed.PREC=args.precision; directed.check_pi_lower()
    indices=[args.cell] if args.cell is not None else range(len(CELLS))
    for i in indices:
        a,b,tau,n=CELLS[i]
        rows=[]
        for t in (a,b):
            assert t*t-(2*tau*t-tau*tau)==(t-tau)**2
            rows.append(directed.certify_tangent_endpoint(n,t,tau,ALPHA))
        print("PASS directed alpha=2 cell",i,a,b,"tau",tau,"n",n)
        for t,row in zip((a,b),rows):
            print(" endpoint",t,"cells",row[0],"min pivot",row[1],
                  "min determinant",row[2],"max width",row[3])


if __name__=="__main__":
    main()


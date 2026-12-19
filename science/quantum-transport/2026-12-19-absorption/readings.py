"""Optional exact comparison of calibrated pointwise power bounds to the order targets."""
from pathlib import Path
from fractions import Fraction as F
import argparse
import csv
import sys
import io
import contextlib
import order

HEADER=['x','t_HB','t_CA','t_HA','t_CB','abs_error']
def design(index,grid):
    with contextlib.redirect_stdout(io.StringIO()):
        order.test(min(index,2))
    i=min(index,2)
    if grid=="compact":
        coords,_,eps=order.SHORT[i]
        X=[F(z,1000) for z in coords]
    else:
        coords,_,_,eps=order.LONG[i]
        X=[F(z,100) for z in coords]
    return {x:order.target(x,order.DATA[i]) for x in X}, F(eps), 2*len(order.DATA[i]["poles"])

def demo(T,stream):
    out=csv.writer(stream,lineterminator='\n')
    out.writerow(HEADER)
    for x,t in T.items():
        z='%.8f'%float(t)
        out.writerow(['%.3f'%float(x),z,z,0,0,'.0001'])

def check(stream,T,e):
    table=csv.reader(stream)
    if next(table,None)!=HEADER:raise ValueError('Expected '+','.join(HEADER))
    seen=set()
    ok=True
    for row in table:
        if len(row)!=len(HEADER):raise ValueError("Wrong column count")
        x,a,b,c,d,h=map(F,row)
        if x not in T or x in seen:raise ValueError("Unexpected or repeated frequency")
        seen.add(x)
        if h<0 or any(z+h<0 or z-h>1 for z in [a,b,c,d]):
            raise ValueError("Invalid absolute error or impossible power interval")
        if max(abs(a-T[x]),abs(b-T[x]),c,d)+h>e:
            ok=False
    if len(seen)!=len(T):raise ValueError("Incomplete grid")
    return ok

def main():
    ap=argparse.ArgumentParser(description=__doc__)
    ap.add_argument('row',type=int,choices=range(4))
    ap.add_argument('grid',choices=['compact','wide'])
    args=ap.add_mutually_exclusive_group(required=True)
    args.add_argument('--demo',action='store_true',help="print synthetic point estimates with an assumed uncertainty")
    args.add_argument('--csv',type=Path,help="check a complete calibrated CSV")
    a=ap.parse_args()
    T,e,d=design(a.row,a.grid)
    if a.demo:
        demo(T,sys.stdout)
        return
    with a.csv.open(newline='') as s:ok=check(s,T,e)
    if ok:
        print("For a single rational inner network with these valid pointwise bounds, determinant degree at least",d)
    else:
        print("Inconclusive. The readings did not meet the sufficient order test.")
if __name__=='__main__':main()

"""Screen point or symmetric-band power readings against the certified templates."""
import argparse
import csv
from grid import R,X,s,EPS,F
from band import BAND

HEADER="x,HH,AA,BB,HA,HB,AB,error".split(",")
def template(idx):
    z=F(0) if idx==2 else 1-s
    return {x:(z,z,z,F(0),r,s-r) for x,r in zip(X,R)}

def simulate(idx):
    yield HEADER
    for x,row in template(idx).items():
        yield ["%.3f"%float(x),*["%.12f"%float(y) for y in row],".000020"]

def assess(lines,mode):
    if next(lines,None)!=HEADER:raise ValueError("Expected "+",".join(HEADER))
    ranges={i:template(i) for i in (2,3)}
    seen=set()
    maxerr={2:F(0),3:F(0)}
    for line in lines:
        if len(line)!=8:raise ValueError("Expected eight columns")
        x,*power,err=map(F,line)
        if x not in X or x in seen:raise ValueError("Duplicate or unexpected coordinate")
        if err<0 or any(y+err<0 or y-err>1 for y in power):raise ValueError("Invalid power interval")
        seen.add(x)
        for idx,table in ranges.items():
            errors=[abs(a-b)+err for a,b in zip(power,table[x])]
            if mode=="symmetric":
                for j in (4,5):errors[j]+=F(".000009")
            maxerr[idx]=max(maxerr[idx],*errors)
    if seen!=set(X): raise ValueError("Incomplete grid")
    bounds=EPS if mode=="point" else BAND
    return [i for i in (2,3) if maxerr[i]<=bounds[i]]

if __name__=="__main__":
    import sys
    p=argparse.ArgumentParser(description=__doc__)
    p.add_argument("mode",choices=["point","symmetric"])
    g=p.add_mutually_exclusive_group(required=True)
    g.add_argument("--csv",help="Calibrated readings with per-row absolute error")
    g.add_argument("--demo",type=int,choices=[2,3],help="Write synthetic example to standard output")
    a=p.parse_args()
    if a.demo:
        csv.writer(sys.stdout,lineterminator="\n").writerows(simulate(a.demo))
    else:
        with open(a.csv,newline="") as f:labels=assess(csv.reader(f),a.mode)
        if not labels:print("Inconclusive.")
        else:
            assert len(labels)==1
            print("Conditional on all model and calibration assumptions, row",labels[0])
            print("Power below 0.31610, loses at its own heat." if labels==[2] else
                  "Power above 0.33041, beats the direct maximum.")

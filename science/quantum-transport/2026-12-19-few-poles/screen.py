"""Exact pointwise RF falsification test of Model I. Read bench.md before use."""
import csv
import json
from collections import Counter
from fractions import Fraction as F
from math import prod
from pathlib import Path
import sys

ROWS = json.loads(Path(__file__).with_name("inputs.json").read_text(),
                  parse_float=F, parse_int=F)
DESIGNS = {sum(map(len,r["root_centers"])):r for r in ROWS}


def gate(data,x):
    p,z,g=data
    a=g*prod(x-j for j in z)
    b=prod(x-j for j in p)
    return a*a/(a*a+b*b)


def nominal(row,freq):
    x=(F(freq)-5_000_000_000)/100_000_000
    s,w=gate(row["s"],x),gate(row["w"],x)
    return {"HB":s,"HC":1-s,"HA":F(0),"AB":(1-s)*w,"AC":s*w,
            "BC":s*(1-s)*(1-w)}


def assess(n,freq,pair,value,radius):
    if n not in DESIGNS or F(freq)<=0 or F(radius)<0:
        raise ValueError("Unknown pole count, nonpositive frequency or negative uncertainty")
    row=DESIGNS[n]
    targets=nominal(row,freq)
    if pair not in targets:
        pair=pair[::-1]
    if pair not in targets:
        raise ValueError("Need one of the six cross-port pairs")
    t=targets[pair]
    lo=max(F(0),F(".98")*t-row['extra'])
    hi=min(F(1),t+row['extra'])
    left=F(value)-F(radius)
    right=F(value)+F(radius)
    if left>1 or right<0:
        return "invalid calibrated probability"
    if right<lo or left>hi:
        return "outside Model I"
    if lo<=max(F(0),left) and min(F(1),right)<=hi:
        return "inside at this point"
    return "inconclusive"


def replay():
    if not __debug__:
        raise RuntimeError("Keep assertions enabled")
    hits=0
    for n,row in DESIGNS.items():
        for k in range(-64,65):
            f=5_000_000_000+25_000_000*k
            for key,v in nominal(row,f).items():
                assert assess(n,f,key,v,0)=="inside at this point"
                assert assess(n,f,key[::-1],F(".98")*v,0)=="inside at this point"
                hits+=2
        eps=row["extra"]
        assert assess(n,5e9,"HA",eps,eps)=="inconclusive"
        assert assess(n,5e9,"HA",2*eps,eps/2)=="outside Model I"
        assert assess(n,5e9,"HA",2,0)=="invalid calibrated probability"
    print("PASS",hits,"exact endpoint tests, 9 uncertainty and error tests")


if __name__=="__main__":
    if sys.argv[1:]==["--self-test"]:
        replay()
    elif len(sys.argv)==2:
        counts=Counter()
        with open(sys.argv[1],newline="") as file:
            for line,r in enumerate(csv.DictReader(file),2):
                result=assess(int(r["poles"]),r["frequency_Hz"],r["pair"],
                              r["probability"],r["absolute_bound"])
                print(line,result)
                counts[result]+=1
        if not counts:
            raise ValueError("No rows")
        print(dict(counts))
    else:
        raise SystemExit("Usage: python3 screen.py --self-test OR python3 screen.py file.csv")

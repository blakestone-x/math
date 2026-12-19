"""Necessary spectral checks at single frequencies for the two three-pole rows."""
from fractions import Fraction as F
from math import isqrt,prod
from pathlib import Path
import csv
import json
import sys


DATA=json.loads(Path(__file__).with_name("inputs.json").read_text(),parse_float=F,parse_int=F)
PAIRS=("HB","AC","HC","AB","HA","BC")


def gate(row,frequency):
    x=(frequency-5*10**9)/10**8
    p,z,g=row["s"]
    A=g*prod(x-a for a in z)
    B=prod(x-a for a in p)
    s=A*A/(A*A+B*B)
    rho=row["rho"]
    angle=row["phase"]+3*F(3,2)*rho/(1-rho)
    scale=10**15
    slope=2*F(isqrt((s*(1-s)*scale**2).__floor__())+1,scale)
    error=slope*angle+angle**2+row["sigma"]**2
    return max(0,s-error),min(1,s+error)


def classify(idx,frequency,readings):
    if idx not in (0,1):
        raise ValueError("Only three-pole row 0 or 1")
    row=DATA[idx]
    eps=row["extra"]
    low,high=gate(row,frequency)
    bounds={}
    for pair,p,b in readings:
        if pair not in PAIRS:
            pair=pair[::-1]
        if pair not in PAIRS or b<0:
            raise ValueError("Invalid pair or error bound")
        if p+b<0 or p-b>1:
            return "calibration check"
        l,h=bounds.get(pair,(0,1))
        bounds[pair]=max(l,p-b),min(h,p+b)
    for pair,(l,h) in bounds.items():
        if l>h:
            return "excluded by repeated or reciprocal readings"
        if pair in ("HA","BC"):
            if l>eps:
                return "excluded by leakage"
            continue
        if pair in ("HC","AB"):
            l,h=1-h,1-l
        low=max(low,l-eps)
        high=min(high,h+eps)
    if low>high:
        return "excluded by joint routing"
    return "compatible with necessary checks"


def run(path):
    groups={}
    with Path(path).open(newline="") as source:
        for line in csv.DictReader(source):
            key=(line["sweep"],int(line["row"]),F(line["frequency_Hz"]))
            groups.setdefault(key,[]).append((line["pair"],F(line["probability"]),F(line["absolute_bound"])))
    for (test,idx,freq),readings in groups.items():
        print(test,idx,freq,classify(idx,freq,readings))


if __name__=="__main__":
    if not __debug__:
        raise RuntimeError("Assertions required")
    if sys.argv[1]=="--self-test":
        assert classify(0,F(5072000000),[("HB",F(".405"),F(".001"))]).startswith("compatible")
        assert classify(0,F(5072000000),[("HB",F(".405"),0),("AC",F(".405021"),0)]).startswith("excluded")
        assert classify(0,F(5072000000),[("HB",F(".405"),0),("AC",F(".405020"),0)]).startswith("compatible")
        assert classify(1,F(5000000000),[("CB",F(".000012"),F(".000001"))])=="excluded by leakage"
        assert classify(1,F(5000000000),[("HB",F(".7"),0)])=="excluded by joint routing"
        print("5 tests passed")
    else:
        run(sys.argv[1])

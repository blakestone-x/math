"""Replay a two-pole gate in the three-resonance uncertainty model."""
from fractions import Fraction as F
from pathlib import Path
import os
import sys
import json

if not __debug__:
    raise RuntimeError("Enable assertions")
base=Path(os.environ.get("TRANSPORT_ROOT",Path(__file__).resolve().parents[1]))
sys.path.insert(0,str(base/"2026-12-19-three-poles"))
import check

p,q=check.benchmark()
assert p.hi<F(".31634672") and q.lo>F("1.52092505")
row=json.loads(Path(__file__).with_name("pair.json").read_text(),parse_float=F,parse_int=F)
v=row['v']
c=row['center']
row['states']=[(v,F(1,2)),(-c[0],-c[1]),(-c[2],-c[3]),(v,F(1))]
assert v==F("1.467") and len(row['Y'])==6 and len(c)==len(row['radius'])==4
for i in (0,2):
    ra,rb=row['radius'][i:i+2]
    assert abs(c[i])+ra<2 and F(".5")<-c[i+1]-rb<-c[i+1]+rb<1
    assert 0<ra and ra+64*rb<1
assert check.certify(row)>F(".8715")
assert row["net"]==F(".31974") and row["heat"]==F("1.51845")
assert row["gain"]==F(".0107") and row["efficiency"]==F(".2105")
assert row["phase"]==row["rho"]==row["sigma"]==F(".01")
assert row["extra"]==F(1,100000)
assert tuple(map(len,row["root_centers"]))==(2,0)
check.check(row)

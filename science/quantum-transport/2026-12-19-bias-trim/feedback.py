"""Two or three bounded-error heat readings to set a compact probe bank."""
from decimal import Decimal, localcontext
from fractions import Fraction as F
from pathlib import Path
from math import factorial
import json
import sys

if not __debug__:
    raise RuntimeError("Run without -O")

rows = json.loads(Path(__file__).with_name("inputs.json").read_text(), parse_float=F)
assert [r["name"] for r in rows] == list("ABC")
# Shrink the verification box for B. No circuit setting changes.
rows[1]["radius"] = [F(x, 100000) for x in (440, 192, 375, 80, 1170)]
target = F(".000350")
setting = F(".000010")
# readings, sensor error, normalized slope error, initial normalized heat error
params = {"A": (2, F(".00024"), F(".151"), F(".00514")),
          "B": (3, F(".00011"), F(".310"), F(".01104")),
          "C": (2, F(".00026"), F(".131"), F(".00447"))}


def state(name):
    d = rows["ABC".index(name)]
    v = d["v"]
    c = 1 - d["suppression"]/2
    scale = c / d["yc"][4][-1]
    count, sensor, delta, total = params[name]
    end_error = scale*(1+delta)*setting
    radius = d["radius"][-1] - setting
    return (count, v, radius, scale, delta, scale*total,
            sensor + end_error, end_error)


def clamp(x, left, right):
    assert left <= right
    return min(right, max(left, x))


def trim(name, history):
    count,v,r,s,delta,E,eps,_ = state(name)
    assert len(history) <= count and r > 0
    t = v + target/s
    assert abs(t-v) < r
    for reading in history:
        H = F(reading) + target
        if abs(H) > E+eps:
            raise ValueError("Heat reading incompatible with the certified bounds")
        signstep = clamp(H, eps-E, E-eps)
        t = clamp(t + signstep/s, v-r, v+r)
        E = eps + delta*(E-eps)
    return ("run" if len(history)==count else "measure", t)


def verify():
    from unittest.mock import patch
    from copy import deepcopy
    import check as c
    from integrate import N
    # Same integration checks as check.py, including its main-guard tests.
    assert 160*c.E+F(1,10**12)+F(50000,c.S) < c.IE
    exp38 = sum(F(38**i,factorial(i)) for i in range(100))
    assert 2*(2*81**2+8*81+16)/exp38 < F(1,10**12)
    assert F(8,3)*9**6*2*81**2/4**N < F(1,10**15)
    for index,d in enumerate(rows):
        name = d["name"]
        count,v,r,s,delta,E,eps,final = state(name)
        # The input loader is the only replacement. All checks stay enabled.
        with patch.object(c, "load", return_value=deepcopy(d)):
            result = c.run(index, log=False)
        V,B,A = result[4]
        R = r+setting
        assert c.rad(V)+B+A < params[name][3]
        assert A < delta*R and 0 < delta < 1
        margin = s*(R-c.rad(V)-B-A)
        assert margin > target+final and target < r*s
        E0 = E
        for _ in range(count):
            assert E > eps
            E = eps+delta*(E-eps)
        assert E+final < target
        print(name, count, "readings, sensor error", float(params[name][1]))
        print("initial radius", float(E0), "slope error", float(delta),
              "endpoint margin", float(margin))
        print("relative heat", float(-target-E-final), float(-target+E+final))
        assert trim(name,[])[0]=="measure"
        assert trim(name,[-target]*count)[0]=="run"


if __name__=="__main__":
    if sys.argv[1:]==["test"]:
        verify()
    else:
        _,name,*history = sys.argv
        kind,t = trim(name,history)
        with localcontext() as ctx:
            ctx.prec = 30
            print(kind, "at v =", Decimal(t.numerator)/Decimal(t.denominator))

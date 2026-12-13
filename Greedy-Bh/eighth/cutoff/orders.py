"""Prepare the 14904 inputs. Each batch has a common matrix of slopes."""
from pathlib import Path
import sys
sys.path.insert(0, str(Path(__file__).resolve().parent.parent/'tail'))
from derive import MODELS, slope, basis, local_data, END, dot, require
from admissible import candidate
from audit import weights, ROWS, poly


def data(h):
    w = weights(h)
    b = basis(h)
    d = candidate(h)
    y = poly(h, ROWS[h%600][1:],4050000)
    require(dot(d,w)==y and all(dot(t,w)==0 for t in b))
    require(all(0<=d[i]<=h for i in range(7)))
    require(all(dot(w[:i],d[:i])<w[i] for i in range(1,7)))
    require(d[-1]>1 and 3*d[-1]>h)
    return [h,*w,y,*(a for t in b for a in t[:6])]


CUTS = (96, 300, 700, 1500, 3000, 5000, 8500, 15000)


def emit(lo, hi, only=None):
    for A, label in MODELS.items():
        if only is not None and A!=only:
            continue
        hs = [h for h in range(lo, hi) if slope(h)==A]
        if not hs:
            continue
        contacts, _ = local_data(A)
        print(len(hs), label, *END[label])
        for c in A:
            print(*c[:6])
        print(len(contacts))
        for m,z,s,u in contacts:
            print(m, s, *z)
        for h in hs:
            print(*data(h))

if __name__=='__main__':
    # The interval endpoints are arbitrary. They only affect search time.
    for lo,hi in zip(CUTS,CUTS[1:]):
        emit(lo,hi)
    print(0)

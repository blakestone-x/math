"""Finite inputs, an explicit family of witnesses and the one-copy batches."""
from functools import cache
from pathlib import Path
import sys

HERE = Path(__file__).resolve().parent
OLD = HERE.parent
sys.path[:0] = [str(OLD/'finite'), str(OLD/'tail'), str(OLD)]
from complete import tenth, decreases
from inputs import columns, order
from exclusion import other_system
from tenth import model, dot, E, slope, period, START

S = {1, 5, 11, 15, 21}
TRIPLES = {5: 21506, 21: 3048576791}
OUTLIERS = {277,329,349,377,397,449,467,469,517,539,587,589,607,659,727,799}
BANDS = [(2,20,60000), (20,120,18000), (120,275,14000),
         (275,560,10000), (560,1000,5800), (1000,2000,3500),
         (2000,3300,2000), (3300,6600,1050)]


def check(ok, *why):
    if not ok:
        raise ValueError(why)


def table(text,header):
    head,*lines = text.splitlines()
    check(head==header,'header')
    rows = [tuple(map(int,row.split())) for row in lines]
    check(all(len(row)==len(header.split()) for row in rows),'columns')
    keys = [row[0] for row in rows]
    check(keys==sorted(set(keys)) and all(2<=h<START for h in keys),'keys')
    return rows


def offsets(text):
    rows = table(text,'h t')
    check(all(1000<=h and h%30 not in S and 0<=t<=25 for h,t in rows),'offset')
    return dict(rows)


OFFSETS = offsets((HERE/'offsets.txt').read_text())


def inherited(h):
    return 3300<=h<START and h%30 in S


def needs_box(h):
    return 2<=h<START and h not in OFFSETS and not inherited(h)


def groups():
    batches = []
    seen = []
    for j in (0,1,2,3,13):
        for lo,hi,width in BANDS:
            hs = [h for h in range(lo,hi) if model(h)==j and needs_box(h)]
            if hs:
                if j==1 and lo>=1000:
                    width = 3600 if lo==1000 else 1800
                seen.extend(hs)
                if j==3:
                    for h in hs:
                        if h in OUTLIERS:
                            batches.append((j,h,h+1,60000,[h]))
                    hs = [h for h in hs if h not in OUTLIERS]
                    if lo==560:
                        width = 7200
                if hs:
                    batches.append((j,lo,hi,width,hs))
    check(sorted(seen)==[h for h in range(2,START) if needs_box(h)],'partition')
    return batches


def payload(batch):
    j,lo,hi,width,hs = batch
    rows = [(len(hs),j,E[j][-1],period(j))]
    rows[0] += (width,)
    if lo in OUTLIERS and hi==lo+1:
        rows.extend(tuple(x*period(j)//lo for x in v) for v in columns(lo))
    else:
        rows.extend(v[:8] for v in slope(j))
    for h in hs:
        w = order(h)
        rows.append((h,*w,tenth(h),*(a for v in columns(h) for a in v)))
    return ''.join(' '.join(map(str,v))+'\n' for v in rows).encode()


@cache
def anchor(h):
    """Take a point near the secondary contact system in ../tail/exclusion.py.
    A proposal only. Every resulting integer is tested independently.
    """
    w,y = order(h),tenth(h)
    B = tuple(v+(-int(i==7),) for i,v in enumerate(columns(h)))
    c,R = other_system(model(h))
    b = [h+1-(s<0)-sum(k*dot(u,v) for k,v in zip(z,B,strict=True))
         for z,s,u in c]
    b[3] += (-dot(R[8],b)//2)%9
    b[4] += (-dot(R[4],b)//9)%2
    d = [dot(row,b)//18 for row in R]
    check(all(dot(u,d)==a for (_,_,u),a in zip(c,b,strict=True)),h,'integrality')
    t = dot(w[:8],d[:8])
    return t + ((y-1-t)//w[8])*w[8]


def shortcut(h,t):
    return anchor(h)-t*order(h)[7]


if __name__=='__main__':
    for i,(j,lo,hi,width,hs) in enumerate(groups(),1):
        print(i,j,lo,hi,width,hs[0],len(hs))

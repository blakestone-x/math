"""The ninth positive greedy B_h term, direction of its next step, and gap cost."""
from functools import cache
from pathlib import Path
import sys

HERE = Path(__file__).resolve().parent
sys.path.insert(0,str(HERE.parent))
from ninth import ninth as continuation, START, require


def table(name,header):
    head,*lines = (HERE/name).read_text().splitlines()
    require(head==header)
    result = [tuple(map(int,row.split())) for row in lines]
    require(all(len(r)==len(header.split()) for r in result))
    keys = [r[0] for r in result]
    require(keys==sorted(set(keys)) and 1<=keys[0]<=keys[-1]<START)
    return result


VALUES = dict(table('exceptions.txt','h ninth'))
EXTRA = {h for h, in table('additional.txt','h')}
RAYS = (111,131,135,151,155)
S = {a%30 for a in RAYS}
# Symmetric difference from the eventual one-copy set. At order 1 the gap is empty.
REMOVE = {11,21,31,35,41,91}
ADD = {
    2,3,4,6,7,14,17,18,22,23,24,26,27,30,37,42,49,54,55,60,70,
    86,87,88,90,96,99,100,102,108,110,112,113,115,124,129,133,136,
    143,144,146,148,149,150,152,153,156,159,160,163,166,167,175,177,
    178,184,187,189,192,197,202,204,207,208,212,214,217,219,222,223,
    226,232,237,238,243,249,267,270,280,297,327,333,358
}


def positive(h):
    if type(h)!=int or h<1:
        raise ValueError('positive integer order required')


@cache
def ninth(h):
    positive(h)
    return VALUES[h] if h in VALUES else continuation(h)


def decreases(h):
    positive(h)
    return h in EXTRA or any(h>=a and (h-a)%30==0 for a in RAYS)


def copies(h):
    positive(h)
    if h==1:
        return 0
    return 1 if (h%30 in S and h not in REMOVE) or h in ADD else 2


if __name__=='__main__':
    for s in sys.argv[1:]:
        h = int(s)
        print(h,ninth(h),'down' if decreases(h) else 'up',copies(h))

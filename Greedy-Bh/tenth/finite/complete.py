"""Tenth positive greedy B_h term and direction of the next step."""
from pathlib import Path
import sys

HERE = Path(__file__).resolve().parent
sys.path.insert(0,str(HERE.parent/'tail'))
import tenth as tail
from tenth import require, START


def table(filename,header):
    first,*lines = (HERE/filename).read_text().splitlines()
    require(first==header)
    data = [tuple(map(int,line.split())) for line in lines]
    require(all(len(v)==len(header.split()) for v in data))
    keys = [v[0] for v in data]
    require(sorted(set(keys))==keys and 1<=keys[0]<=keys[-1]<START)
    return data


VALUES = dict(table('exceptions.txt','h tenth'))
FLIPS = {h for h, in table('flips.txt','h')}
EXTRA = {2394,2694,2844,5394,5694,8394,11394,24144,
         27144,29844,30144,32694,32844,33144,35694,35844}


def positive(h):
    if type(h)!=int or h<1:
        raise ValueError('positive integer order required')


def tenth(h):
    positive(h)
    return VALUES[h] if h in VALUES else tail.value(h)


def eventual_down(h):
    return h%30 in {0,4,10,14,20} or h%36000 in EXTRA


def decreases(h):
    positive(h)
    return eventual_down(h) != (h in FLIPS)


if __name__=='__main__':
    if len(sys.argv)==1:
        sys.exit('usage: python3 -B complete.py ORDER ...')
    for h in map(int,sys.argv[1:]):
        print(h,tenth(h),'down' if decreases(h) else 'up')

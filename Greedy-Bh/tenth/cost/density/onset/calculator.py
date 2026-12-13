"""The complete count from order 23324, with the finite corrections."""
from functools import cache
from hashlib import sha256
import sys

from bridge import H, HERE, S, check
from count import part
from geometry import targets

DIGEST='10183c5b34159b877cf07fce017ec7802cef991040fe48ad58e911b51c528ec8'

def parse(content):
    check(sha256(content).hexdigest()==DIGEST,'correction table changed')
    header,*rows=content.decode('ascii').splitlines()
    check(header=='h bulk layer')
    entries={}
    last=H-1
    for row in rows:
        h,a,b=map(int,row.split())
        check(last<h<=53323 and h%30 not in S and (a or b))
        entries[h]=(a,b)
        last=h
    check(entries[53323]==(0,1077))
    return entries

@cache
def corrections():
    return parse((HERE/'corrections.txt').read_bytes())

def formal(h):
    if h%30 in S:
        return 0
    b,c=targets(h)
    x=part(9,b)+part(8,c)
    check(x.denominator==1)
    return x.numerator

def population(h):
    if type(h)!=int or h<H:
        raise ValueError(f'order must be at least {H}')
    x=formal(h)+sum(corrections().get(h,(0,0)))
    check(x==0 if h%30 in S else x>0)
    return x

if __name__=='__main__':
    if len(sys.argv)<2:
        raise SystemExit('usage: python3 -B calculator.py ORDER ...')
    print('h N2')
    for h in map(int,sys.argv[1:]):
        print(h,population(h))

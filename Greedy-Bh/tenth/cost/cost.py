"""Maximum collision cost in the tenth greedy gap. The empty gap returns 0."""
from pathlib import Path
import sys

S = {1,5,11,15,21}


def eventual(h):
    return 1 if h%30 in S else 2


def read_changes(text):
    header,*rows = text.splitlines()
    if header!='h cost':
        raise ValueError('bad header')
    changes = {}
    last = 1
    for row in rows:
        h,c = map(int,row.split())
        if not (last<h<6600 and c in (1,2,3) and c!=eventual(h)):
            raise ValueError('bad change')
        changes[h] = c
        last = h
    if [h for h,c in changes.items() if c==3]!=[5,21]:
        raise ValueError('bad triples')
    return changes


CHANGES = read_changes(Path(__file__).with_name('changes.txt').read_text())


def cost(h):
    if type(h)!=int or h<1:
        raise ValueError('positive integer order required')
    if h==1:
        return 0
    return CHANGES.get(h,eventual(h))


def counts(n):
    """Count nonempty gaps of cost one, two, three at orders through n."""
    if type(n)!=int or n<1:
        raise ValueError('positive integer order required')
    q,r = divmod(n,30)
    a = 5*q+sum(s<=r for s in S)-1
    a += sum((c==1)-(eventual(h)==1) for h,c in CHANGES.items() if h<=n)
    c = (n>=5)+(n>=21)
    return a,n-1-a-c,c


if __name__=='__main__':
    if len(sys.argv)==1:
        sys.exit('usage: python3 cost.py ORDER ...')
    for h in map(int,sys.argv[1:]):
        print(h,cost(h) or 'empty',*counts(h))

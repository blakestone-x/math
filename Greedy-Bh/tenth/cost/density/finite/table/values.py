"""N_2(h) for all positive orders. The finite table needs no compiler."""
from functools import cache
from hashlib import sha256
from pathlib import Path
import sys

ROOT=Path(__file__).resolve().parent
STOP=23324
DIGEST='54f3d7d82fb0645de11e82a587fcc20c0d57eb52418df480ddefda3e2364fc7b'

def parse(data):
    if sha256(data).hexdigest()!=DIGEST:
        raise ArithmeticError('N2.txt changed')
    header,*lines=data.decode('ascii').splitlines()
    if header!='h N2' or len(lines)!=STOP-1:
        raise ArithmeticError('table shape')
    result=[None]
    for expected,line in enumerate(lines,1):
        h,n=map(int,line.split())
        if h!=expected or n<0:
            raise ArithmeticError('table order or sign')
        result.append(n)
    return tuple(result)

@cache
def finite():
    return parse((ROOT/'N2.txt').read_bytes())

def population(h):
    if type(h)!=int or h<1:raise ValueError('positive order required')
    if h<STOP:return finite()[h]
    if str(ROOT.parent.parent/'onset') not in sys.path:
        sys.path.insert(0,str(ROOT.parent.parent/'onset'))
    from calculator import population as later
    return later(h)

if __name__=='__main__':
    if len(sys.argv)<2:raise SystemExit('usage: python3 -B values.py ORDER ...')
    print('h N2')
    for h in map(int,sys.argv[1:]):print(h,population(h),flush=True)

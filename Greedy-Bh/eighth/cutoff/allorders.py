"""All positive orders, using 1,735 exceptions to the 600 constituents."""
from pathlib import Path
import sys

HERE = Path(__file__).resolve().parent
EXCEPT = dict(tuple(map(int,row.split())) for row in
              (HERE/'exceptions.txt').read_text().splitlines()[1:])
POLYS = [tuple(map(int,row.split())) for row in
         (HERE.parent/'tail'/'polynomials.txt').read_text().splitlines()[1:]]
RAYS = {30:(94,104,110,120,130),
        300:(2203,2323,2488,2509,2653,2723,2773,2938,3058,3173,3508)}


def eighth(h):
    if type(h)!=int or h<1:
        raise ValueError('positive integer orders only')
    if h in EXCEPT:
        return EXCEPT[h]
    r,*p = POLYS[h%600]
    x = 0
    for a in p:
        x = x*h+a
    y,b = divmod(x,4050000)
    if r!=h%600 or len(p)!=8 or b:
        raise ArithmeticError(h)
    return y


def decreases(h):
    if type(h)!=int or h<1:
        raise ValueError('positive integer orders only')
    return any(h>=a and (h-a)%d==0 for d,starts in RAYS.items() for a in starts)


if __name__=='__main__':
    for arg in sys.argv[1:]:
        h = int(arg)
        print(h,eighth(h),'down' if decreases(h) else 'up')

"""Compare a conjectured height formula with certified algebraic boxes.

Numerical comparison only. Requires mpmath. None of the integer certificates
uses this formula, the elliptic library, or this diagnostic.
"""
import json
from pathlib import Path
from mpmath import mp

def guess(n):
    q=mp.exp(-mp.pi*mp.sqrt(mp.mpf(n)/2))
    m=(mp.jtheta(2,0,q)/mp.jtheta(3,0,q))**4
    return 2*m*mp.sqrt(1-m)/(2-m)**2

if __name__=='__main__':
    if not __debug__:
        raise RuntimeError("Enable assertions")
    folder=Path(__file__).resolve().parent
    data=[]
    for file in ['boxes.json','boxes9-20.json']:
        data+=json.loads((folder/file).read_text())
    assert [row['n'] for row in data]==list(range(2,21))
    mp.dps=125
    for row in data:
        n=row['n']
        center=mp.mpf(abs(row['x'][-1]))/(10**82)
        error=abs(guess(n)-center)
        assert error < mp.mpf('0.501e-82')
        print(n,mp.nstr(center,30),mp.nstr(error,5))

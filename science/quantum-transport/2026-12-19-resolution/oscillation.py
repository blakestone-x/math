"""Compare the oscillatory correction to quadrature. Requires blur_check.py, NumPy and SciPy."""
import math
from pathlib import Path
import sys
source=Path(sys.argv[1]) if len(sys.argv)>1 else Path(__file__).resolve().parent
sys.path.insert(0,str(source))
from blur_check import limit
pi=math.pi
print('j      log(4a)       B(a)        3log(4a)(2/3-B(a))   expected')
for j in [11,12,31,32,101,102,401,402,1001,1002]:
    w=pi*math.sqrt((j-1/3)/2)
    a=math.exp(w)/4
    _,b,_=limit(a,24)
    amp=3*w*(2/3-b)
    print(f'{j:4}     {w:7.3f}     {b:11.9f}          {amp:11.8f}      {(-1)**j:+d}')
    assert abs(amp-(-1)**j)<1/w**2

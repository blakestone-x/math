"""Replay the NEW slope bounds only. See modulation.md for dependencies."""
from pathlib import Path
from fractions import Fraction as F
import sys
if not __debug__:
    raise RuntimeError("Enable assertions")
def check(root):
    for case in ('free','matched'):
        free=(case=='free')
        lam=F(0) if free else F('.06474287333')
        goalH,goalC=(F('.247'),F('.247')) if free else (F('.225'),F('.257'))
        l=F(0)
        hot,cold=[],[]
        lines=(root/(case+'_prices.txt')).read_text().splitlines()
        for line in lines:
            low,high,h,k,s=map(F,line.split())
            assert l==low<high
            l=high
            beta=1+s+h+k
            assert beta>0 and 1+s>0
            # t is rounded UP to the next 1e-13 in high_support.py.
            t_lower=1+2*s-2*lam*beta
            hot.append((1+t_lower)/(4*beta))
            cold.append((1+s)/(2*beta))
        assert l==6 and min(hot)>goalH and min(cold)>goalC
        print(case,len(lines),'panel minima (lower bounds):',min(hot),min(cold))
        # v >= 6 has h=k=0.
        assert F(1,2)-lam/2>goalH and F(1,2)>goalC
        # Inner paths use s in (-.38,-.33), d-e < .55, v>1.8.
        # In the matched proof |s'| < .0075 over distance < .036.
        s_low,s_high=(F('-.375397435963593'),)*2 if free else (F('-.335384575059728'),)*2
        rad=F('.00005')+(0 if free else F('.0075')*F('.036'))
        assert F('-.38')<s_low-rad<=s_high+rad<F('-.33')
        de=F('.208742870407190')+F('.327127784669335') if free else F('.175431844626297')+F('.275621175947252')
        assert F(0)<de-F('.0001')<de+F('.0001')<F('.55')
        ratio=F('.62')/(F('.62')+F('.55')/F('1.8'))
        lm=0 if free else lam+F('.0000005')
        assert ratio/2>goalC and (ratio-lm)/2>goalH
        assert goalH<=F(1,4) and goalC<=F(1,2)
        if not free:
            assert F('.3331507')+lam*F('1.52092508')+F('5.1')*F('5e-7')<F('.431622963')
    print('PASS. Slope bounds on compact prices, high-bias tails and inner paths.')
if __name__=='__main__':
    root=Path(sys.argv[1]) if len(sys.argv)>1 else Path(__file__).resolve().parent.parent/'2026-12-19-support'
    check(root)


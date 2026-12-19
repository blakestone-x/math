"""Floating-point diagnostics for the three-column inverse estimate in alphabet.md.
Run next to spread_check.py using Python 3.10+ and NumPy. Not a proof.
"""
from itertools import product
import numpy as np
from spread_check import constraints, divergence

edges = np.array([(l+3*i,2+3*j) for l in (0,1)
                  for i,j in product(range(3), repeat=2)])

def verify(gap):
    ratios=[]
    for shifts in product((0.,.03,.07,.10),repeat=3):
        heights=(-.5,-.5+gap,.5)
        points=np.array([(s+j,d) for j in range(3) for s,d in zip(shifts,heights)])
        C=constraints(points,3)
        L,_=divergence(points,edges)
        assert abs(C@L).max()<5e-15
        sv=np.linalg.svd(L,compute_uv=False)
        # At coincident heights there is an extra annihilator.
        if not gap:
            assert sv[13]>1.e-2 and sv[14]<5.e-15
            continue
        assert sv[14]>1.e-14 and sv[15]<5.e-15
        ratios.append(sv[14]/gap)
    if ratios:
        print(f'{gap:12.1e} {min(ratios):12.8f} {max(ratios):12.8f}')

if __name__=='__main__':
    verify(0.)
    print('At coincident heights all 64 sampled ranks equal 14.')
    print('Positive gap, rank 15. Smallest positive singular value divided by the gap.')
    print('   row gap       sample min   sample max')
    for gap in (.5,*(10.**(-k) for k in range(1,10))):
        verify(gap)

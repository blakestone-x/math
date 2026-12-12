"""Exact scalar guards for the rotation and aspect window; no numerical search."""
from fractions import Fraction as F

pL, pU = F('3.14159'), F('3.14160')  # standard rational bounds on pi
r3L, r3U = F('1.73205'), F('1.73206')
assert r3L*r3L < 3 < r3U*r3U
assert F('.56')**2 < 1+pL/3-r3U-F('.000002')
assert 1+pU/3-r3L < F('.562')**2
assert 2-r3L < F('.518')**2
assert (2-r3L)/4 < F('.259')**2
assert F('.260')/F('.56') < F('.465')
assert F('.518')/F('.56') == F('.925')
assert 1-F('.263')**2/2 > F('.965')
assert F('.263') < F('.28')*F('.965')
assert F('.465')+(1-F('.965'))/F('.56') < F('.53')
assert 2-F('.925') == F('1.075')
assert F('.708')**2 > F(1,2)
assert F('1.77')**2 < pL and F('1.415')**2 > 2
assert F('.346')**2 < F('.12') and F('.361')**2 > F('.13')
assert 1/(1-F('.0001')) < F('1.000101')
assert 1/(1-F('.0002')) < F('1.000201')
assert F('1.000101')-F('.9999') < F('.000202')
assert (F('.9998')*F('1.77')-F('.562'))*F('.346') > F('.417')
assert F('.709')*F('.518')*F('1.000101') < F('.368')
assert F('.562')/(F('.5')+F('.346')) < F('.70')
assert F('.9998')*F('1.77')/(4*F('.361')) > F('.70')
assert F('1.975593')+F('.000201')*F('1.415')+F('.000101')*F('.562') < F('1.976')  # first term sourced from 1453 check.py
print('All rational guards passed for |log W| <= 1/10000.')

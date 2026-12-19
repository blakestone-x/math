"""Recheck the three-probe network and the strict separation inequality."""
from fractions import Fraction as Q
import json
from pathlib import Path
import sys

if not __debug__:
    raise RuntimeError('Enable assertions')
networks=(Path(sys.argv[1]) if len(sys.argv)>1 else
          Path(__file__).resolve().parent.parent/'2026-12-19-networks')
sys.path.insert(0,str(networks.resolve()))
import circuit

data=json.loads((networks/'circuits.json').read_text())
row=next(case for case in data if case['n']==3)
assert len(row['edges'])==7 and row['links']==2
gain=circuit.check(row)
P0,Q0=circuit.benchmark()
lower=P0.lo*(1+gain.lo/100)
upper=Q('0.37530')
assert lower>Q('0.3753190017')
assert lower-upper>Q('0.000019')
assert 100*(upper/P0.lo-1)<Q('18.63566')
assert gain.lo>Q('18.64166')
print('Three-probe gain above 18.64166 percent.')
print('Two-probe ceiling below 18.63566 percent gain.')
print('Strict power gap above 0.000019.')

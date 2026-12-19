"""Optional high-bias exclusion, independent of the heat constraint."""
from pathlib import Path
import sys

if not __debug__:
    raise RuntimeError("Use Python without -O.")
contacts=(Path(sys.argv[1]) if len(sys.argv)>1 else
          Path(__file__).resolve().parent.parent/'2026-12-19-contacts')
sys.path.insert(0,str(contacts))
from heat_intervals import F, moments
from envelope import upper, S, direct

direct()
assert upper(0,0,(0,1550000,-S,0),40)[0]<F('.404')
m=F(31,20)
for b,l,r in [(F(1,2),'0','5.2'),(F(1,2),'5.2','9.4'),(F(1),'0','2.6')]:
    z=(b+1/m)/2
    _,X=moments([(F(0),b),(F(0),z)],(0,1),F(l),F(r))
    assert (X*(1-m*z)).lo>F('.0354')
    print(l,r,(X*(1-m*z)).brief())

def exp_lower(q):
    t=y=F(1)
    for k in range(1,43):
        t*=F(q)/k
        y+=t
    return y

assert 12/exp_lower(12)<F('.0001')
assert 48/exp_lower('9.9')<F('.003')
print('Passed. Power is below 0.369 at absolute bias at least 12.')

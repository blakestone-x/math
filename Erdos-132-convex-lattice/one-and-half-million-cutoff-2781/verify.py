"""Check the exact interval join, independently of the geometry certificates."""
from fractions import Fraction as Q

seed = [(Q(c), Q(h)) for c,h in [
    ('.54','.0275'), ('.55','.025'), ('.56','.0215'), ('.57','.020'),
    ('.58','.019'), ('.59','.0181'), ('.60','.0173'), ('.606','.0162'),
    ('.61','.0157'), ('.615','.0142'), ('.625','.0125'),
]]
top = Q('.625'), Q('.0125')   # valid at and above its left endpoint
terminal = [(Q(a),Q(b),Q(h)) for a,b,h in [
    ('0','.540','.0275'), ('.540','.550','.025'), ('.550','.560','.0215'),
    ('.560','.570','.020'), ('.570','.580','.019'), ('.580','.590','.0181'),
    ('.590','.600','.0173'), ('.600','.606','.0162'), ('.606','.610','.0157'),
    ('.610','.615','.0142'), ('.615','1','.0125'),
]]
assert terminal[0][0]==0 and terminal[-1][1]==1
for k,(a,b,h) in enumerate(terminal):
    assert a<b
    if k:
        assert terminal[k-1][1]==a
    if k+1 < len(terminal):
        assert seed[k]==(b,h)
    else:
        assert a<=top[0]==seed[-1][0]<=b and h==top[1]==seed[-1][1]
print("11 exact rational tiers cover [0,1] including .606, .615 and .625")
print("each strict seed threshold implies the corresponding weak terminal threshold")

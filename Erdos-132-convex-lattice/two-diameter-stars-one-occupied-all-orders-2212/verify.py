"""All-orders supplement: replay the singleton-list masks of 2210.
Requires the exact sibling 2210 verifier; no third-party packages.
"""
from hashlib import sha256
from pathlib import Path
from fractions import Fraction as F


def check(raw):
    assert __debug__
    assert sha256(raw).hexdigest() == 'c9ce1753a6a0369709b31efe5970a96e0b8a0e20b8ed0a623bdded621606b7cd'
    # Rational guards of the new argument.
    rt = F(173,100)
    assert rt**2 < 3 and 2-rt < F(52,100)**2
    assert 1+2/(2+3*rt/2) < F(6,5)**2
    assert F(11,5)/6 < F(37,100) and F(74,100)*F(6,5) < 1
    assert F(11,5)*F(52,100)/(2*rt) < F(34,100)
    source = raw.decode()
    old = '        if sum(size)==2:cc-=max(0,19-(a+j+sum(code)+2+rem))'
    # Charge at most one new saving, only when actually needed.
    new = """        if cc>0:
            assert cc==1 and tau
            assert any(len(pb[pin])<=2 and
                       any(s in ('PQ','AB') and v in E[s] and (pin,s) not in paid
                           for s in pb[pin])
                       for v,pin in ((R,X[0]),(S,X[0]),(L,Y[0]),(M,Y[0])))
            corrected[edges]+=1
            cc-=1"""
    assert source.count(old)==source.count(' in gen():')==1
    source=source.replace(old,new).replace(' in gen():',' in gen(sizes=((1,1),)):')
    counts={}
    exec('from collections import Counter\ncorrected=Counter()\n'+source, counts)
    assert sum(counts['counts'].values()) == 92826
    print('corrected', sorted(counts['corrected'].items()), 'total',sum(counts['corrected'].values()))


if __name__ == '__main__':
    base = Path(__file__).resolve().parents[1] / 'two-diameter-stars-one-occupied-jump-2210'
    check((base/'verify.py').read_bytes())

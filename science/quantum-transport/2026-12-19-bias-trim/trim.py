"""Give the next common bias command from sequential total heat readings."""
import sys
import json
from fractions import Fraction as F
from decimal import Decimal
from pathlib import Path

if not __debug__:
    raise RuntimeError("Assertions required")

samples=dict(A=5,B=6,C=5)
data={r['name']:r for r in json.loads(Path(__file__).with_name('inputs.json').read_text(),parse_float=F)}
command=F('.00001')
reading=F('.0001')
decision=F('-.000125')
slope=F('1.17')


def bounds(row):
    d=data[row]
    R=d['radius'][-1]-command
    assert 0<R<F('.012')
    return d['v']-R,d['v']+R


def trim(row,history):
    # History consists of measured (total heat - benchmark) in temporal order.
    lo,hi=bounds(row)
    assert len(history)<=samples[row]
    for y in history:
        mid=(lo+hi)/2
        if y>decision:
            lo=mid
        else:
            hi=mid
    return ('run',hi) if len(history)==samples[row] else ('measure',(lo+hi)/2)


def test():
    delta=reading+command*slope
    # Signs at the initial endpoints follow from check.py.
    assert -F('.0002')+command*slope<=decision+delta<0
    assert F('.0002')-command*slope>=decision-delta
    assert decision+delta+command*slope<0
    for row,n in samples.items():
        lo,hi=bounds(row)
        lower=decision-delta-slope*((hi-lo)/2**n+command)
        assert lower>F('-.0007')
        for branch in range(2**n):
            path=[]
            for i in range(n):
                kind,v=trim(row,path)
                assert kind=='measure' and lo<v<hi
                path.append(decision if (branch>>i)&1 else decision+1)
            kind,v=trim(row,path)
            assert kind=='run' and lo<v<=hi
        print(row,n,'readings, relative heat lower',float(lower),'upper',float(decision+delta+command*slope))


if __name__=='__main__':
    if sys.argv[1:]==['test']:
        test()
    else:
        _,row,*history=sys.argv
        kind,v=trim(row,[F(x) for x in history])
        print(kind,'at v =',Decimal(v.numerator)/Decimal(v.denominator))

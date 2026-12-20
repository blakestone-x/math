"""One-lead, one-period modulation test. See modulation.md for conditions."""
from fractions import Fraction as F
import argparse
import csv
from pathlib import Path

def minimum(rows, v, penalty):
    """Minimize V*mean+penalty*variance over rational closed bin intervals."""
    if penalty <= 0 or v <= 0 or not rows or any(d<=0 or l>h for d,l,h in rows):
        raise ValueError('positive durations, positive voltage and ordered intervals required')
    size=sum(d for d,_,_ in rows)
    avglo=sum(d*l for d,l,h in rows)/size
    avghi=sum(d*h for d,l,h in rows)/size
    offset=v/(2*penalty)
    # Solve c = mean(clip(c-offset, lo, hi)). Piecewise affine, nonincreasing RHS-c.
    delta={}
    for d,l,h in rows:
        delta[l+offset]=delta.get(l+offset,F(0))+d
        delta[h+offset]=delta.get(h+offset,F(0))-d
    slope,intercept=-size,avglo*size
    for key in sorted(delta):
        if slope*key+intercept<=0:
            break
        slope+=delta[key]
        intercept-=delta[key]*key
    if not slope<0:
        raise ArithmeticError('expected a decreasing segment')
    c=-intercept/slope
    selected=[(d,max(l,min(h,c-offset))) for d,l,h in rows]
    if sum(d*x for d,x in selected)!=c*size:
        raise ArithmeticError('failed mean identity')
    variance=sum(d*(x-c)**2 for d,x in selected)/size
    return v*c+penalty*variance,v*avglo,v*avghi

def run(rows, v, matched):
    penalty=F('.225') if matched else F('.247')
    cap=F('.43162296414') if matched else F('.43854182826')
    value,low,high=minimum(rows,v,penalty)
    print('power interval from current alone:',low,high)
    print('minimum of power + variance penalty:',value,'cap:',cap)
    print('EXCLUDED under stated assumptions' if value>cap else 'INCONCLUSIVE')
    return value>cap

def test():
    if not __debug__:
        raise RuntimeError('enable assertions during tests')
    v=F('2.14')
    def bins(a,b):return [(F(1),F(a)-F('.001'),F(a)+F('.001')),(F(1),F(b)-F('.001'),F(b)+F('.001'))]
    a=bins('.03','.37')
    value,low,high=minimum(a,v,F('.225'))
    assert high<F('.43162296413')<value
    assert value==F('.42586')+F('.225')*F('.17')**2
    assert run(a,v,True)
    assert not run(a,v,False)
    assert not run(bins('.20','.20'),v,True)
    # Interior optimum with one pinned high bin and one movable bin.
    assert minimum([(F(1),F(-1),F(3)),(F(1),F(1),F(1))],F(1),F(1))[0]==F(3,4)
    print('PASS. Synthetic exclusion, both inconclusive controls and interior minimum.')

if __name__=='__main__':
    p=argparse.ArgumentParser(description=__doc__)
    p.add_argument('csv',type=Path,nargs='?')
    p.add_argument('--voltage',type=F)
    p.add_argument('--matched',action='store_true',help='assume separately verified mean heat at most Q*')
    p.add_argument('--self-test',action='store_true')
    a=p.parse_args()
    if a.self_test:
        test()
    elif a.csv is None or a.voltage is None:
        p.error('supply --self-test or filename and --voltage')
    else:
        with a.csv.open(newline='',encoding='utf-8-sig') as f:
            data=csv.reader(f)
            if next(data,None)!=['duration','low','high']:
                raise ValueError('expected duration,low,high')
            run([tuple(map(F,row)) for row in data],a.voltage,a.matched)


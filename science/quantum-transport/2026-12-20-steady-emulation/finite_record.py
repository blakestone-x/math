"""Finite duration, unknown end state. Conventions in finite_record.md."""
from pathlib import Path
from fractions import Fraction as F
import csv
import argparse
from screen import minimum

def credit(states,v,duration,cold=False):
    left,right=(F(-1),F(0)) if cold else (v,v+1)
    # pi < 22/7, for example by integrating x^4(1−x)^4/(1+x^2) on [0,1].
    S_hi=F(22,7)**2/3
    total=F(0)
    for density,m0,m1,t0,t1 in states:
        if density<=0 or m1<m0 or t0<=0 or t1<t0:
            raise ValueError('invalid inventory or uncertainty interval')
        total+=density*(max((m0-right)**2,(m1-left)**2)
                      +S_hi*max((t0-F(5,3))**2,(t1-1)**2))
    return total/(2*duration)

def assess(rows,states,v,matched,cold=False):
    if not rows or not states:
        raise ValueError('missing currents or initial probe bounds')
    cap=F('.43162296414') if matched else F('.43854182826')
    pen=F('.257' if cold else '.225') if matched else F('.247')
    val,low,high=minimum(rows,v,pen)
    extra=credit(states,v,sum(row[0] for row in rows),cold)
    print('reservoir work interval:' if cold else 'hot current power proxy interval:',low,high)
    print('modulation lower test:',val,'cap:',cap,'initial allowance:',extra)
    if val>cap+extra:
        print('EXCLUDED. Positive margin after initial allowance:',val-cap-extra)
        return True
    print('INCONCLUSIVE')
    return False

def read(path,header):
    with path.open(newline='',encoding='utf-8-sig') as f:
        data=csv.reader(f)
        if next(data,None)!=header.split(','):
            raise ValueError('expected '+header)
        return [tuple(map(F,row)) for row in data]

def check_prices(folder):
    if not __debug__:
        raise RuntimeError('enable assertions')
    lam=F('.06474287333')
    assert F('.3331507')+lam*F('1.52092508')<F('.43162296413')
    for case in ('free','matched'):
        left=F(0)
        for line in (folder/(case+'_prices.txt')).read_text().splitlines():
            l,u,h,k,s=map(F,line.split())
            assert l==left<u and h>=0 and k>=0 and max(u*k,u*h)<=F('.5')
            assert F('-.4')<=s<=0
            left=u
        assert left==6
    print('PASS. Initial allowance price bounds on both tables.')

def test(folder):
    check_prices(folder)
    v=F('2.14')
    states=[(F(1),v,v,F('1.5'),F('1.5'))]*2
    def make(d):
        return [(F(d),F('.029'),F('.031')),(F(d),F('.369'),F('.371'))]
    assert assess(make(1500),states,v,True)
    assert not assess(make(1000),states,v,True)
    assert not assess(make(1500),states,v,False)
    cold_states=[(F(1),F(0),F(0),F('1.5'),F('1.5'))]*2
    assert assess(make(1000),cold_states,v,True,True)
    assert not assess(make(500),cold_states,v,True,True)
    print('PASS. Long record exclusion and short record and free-heat controls.')

if __name__=='__main__':
    p=argparse.ArgumentParser(description=__doc__)
    p.add_argument('currents',type=Path,nargs='?')
    p.add_argument('inventory',type=Path,nargs='?')
    p.add_argument('--voltage',type=F)
    p.add_argument('--cold',action='store_true',help='read currents into C for reservoir work, default out of H for proxy')
    p.add_argument('--matched',action='store_true',help='independent heat bound at the direct reference')
    p.add_argument('--self-test',action='store_true')
    p.add_argument('--prices',type=Path,default=Path(__file__).resolve().parent.parent/'2026-12-19-support')
    a=p.parse_args()
    if a.self_test:
        test(a.prices)
    elif a.currents is None or a.inventory is None or a.voltage is None:
        p.error('supply --self-test or currents.csv inventory.csv --voltage V')
    else:
        assess(read(a.currents,'duration,low,high'),read(a.inventory,'density,mu_low,mu_high,T_low,T_high'),a.voltage,a.matched,a.cold)


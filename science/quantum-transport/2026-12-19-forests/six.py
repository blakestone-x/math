"""Finite three-step completion of the calibrated external bands.

All comparisons of numbers use integers or rational intervals. Decimal formatting
only serves the transcript. Keep the sibling contact folder with the certificate.
"""
from pathlib import Path
from fractions import Fraction as F
import json
import sys
if not __debug__:
    raise RuntimeError('Enable assertions.')
folder = Path(__file__).resolve().parents[1] / '2026-12-19-contacts'
sys.path.insert(0, str(folder))
from heat_intervals import Box, box, moments, positive, benchmark, weights
from lower_check import rounded, add, scale

def main():
    src = json.loads((folder / 'contacts.json').read_text(), parse_float=F)
    v = F(src['v'])
    leads = [(v/2,F(1,2)), (F(0),F(1))]
    assert v == F('2.14')
    bins = [[],[]]
    anchors = [None,None]
    count = [0,0]
    controls = {}
    fixed = (box(0),box(0))
    prior = None
    gaps = []
    for ix,row in enumerate(src['bands']):
        left,right,*state = map(F,row)
        assert -38 <= left < right
        if prior is not None:
            assert prior <= left
            if prior < left:
                gaps.append((prior,left))
        prior = right
        for l,(a,b) in enumerate(leads):
            u,w = state[2*l:2*l+2]
            B = (w-u)/(right-left)
            A = u-B*left
            assert F(1,2)<B<1
            edge = [leads[l],(A,B)]
            col = tuple(rounded(c) for c in moments(edge,(0,1),left,right))
            control = l==0 and ix in src['control']
            if control:
                controls[ix] = col
            else:
                fixed = add(fixed,col)
            crossing = (a-A)/(B-b)
            cuts = [left,right]
            if left<crossing<right:
                assert anchors[l] is None
                anchors[l] = crossing, a+b*crossing
                cuts.insert(1,crossing)
            for lo,hi in zip(cuts,cuts[1:]):
                j,m = (rounded(c) for c in moments(edge,(0,1),lo,hi))
                assert not j.lo<=0<=j.hi
                xi = rounded(m/j)
                xi.inside(lo,hi)
                bins[l].append((ix if control else -1,j,m,xi,rounded(A+B*xi)))
                count[l]+=1
    assert len(controls)==2 and len(gaps)==1
    assert gaps[0][0] < F('2.86') and gaps[0][1] > F('15.2')
    t0,t1 = weights(*controls.values(),tuple(-y for y in fixed))
    coeff = dict(zip(controls,(t0,t1)))
    coeff[-1] = box(1)
    total = (box(0),box(0))
    hot = total
    reserve = mass = box(0)
    for l,items in enumerate(bins):
        for tag,j,m,x,z in items:
            q,y = scale(coeff[tag],(j,m))
            total = add(total,(q,y))
            if l==0:
                hot = add(hot,(q,y))
            reserve = rounded(reserve-z*q)
            mass = rounded(mass+(q if q.lo>0 else -q))
    assert all(b.lo<=0<=b.hi for b in total)
    I,X = add(hot,moments(leads,(0,1),*gaps[0]))
    pstar,qstar = benchmark()
    a,b = moments(leads,(0,1),-40,-38)
    alpha = (qstar-X-v*I)/(b+v*a)
    alpha.inside(0,1)
    power = v*(I+a*alpha)
    gain = 100*(power/pstar-1)
    assert power.lo > F('.4316226554') and gain.lo>F('36.43974')
    shift = rounded(reserve/mass)
    shift.inside(0,'0.00001')
    print('Signed bins',count,'reserve',reserve.brief(),'uniform offset',shift.brief())
    print('Exact heat trim',alpha.brief(),'power',power.brief(),'gain (%)',gain.brief())


    (xh,zh),(xc,zc) = anchors
    H,C = (F('.5'),F('.56')),(F('.6645'),F('.90'))
    assert xh<xc and zh>zc
    for x,sgn in [(F('2.86'),1),(F('15.2'),-1)]:
        assert all(sgn*(zh+h*(x-xh)-zc-c*(x-xc))>0 for h in H for c in C)
        assert all(abs(zh+h*(x-xh))< F('9.99') for h in H)
    print('Anchor abscissas',float(xh),float(xc))
    # Mode bound from the sum over |leaf amounts| times a reciprocal
    # Fermi derivative estimate, plus the analogous central bound.
    work = F(0)
    for l,items in enumerate(bins):
        prior = None
        for tag,j,m,x,z in items:
            sgn=1 if j.lo>0 else -1
            sign=sgn if l==0 else -sgn
            y=z+sgn*shift
            x0,z0=anchors[l]
            assert (sign*(x-x0)).lo>0
            lo,hi = H if l==0 else C
            ((y-z0)/(x-x0)).inside(lo,hi)
            x1,z1=anchors[1-l]
            a,b = C if l==0 else H
            assert ((y-z1-a*(x-x1))*(y-z1-b*(x-x1))).lo>0
            if prior is not None:
                xp,yp=prior
                assert (x-xp).lo>0
                ((y-yp)/(x-xp)).inside(lo,hi)
            prior=x,y
            worst=max(abs(z.lo),abs(z.hi))+2*shift.hi
            # Round up before evaluating F so the denominator stays small.
            worst=F(-((-worst*1000)//1),1000)
            gmin=positive(worst)[0].lo/2
            assert gmin>0
            work += (sgn*j*coeff[tag]).hi/gmin
    print('All cone tests and all consecutive secants passed.')
    work += hot[0].hi/(positive(F(10))[0].lo/2)
    groups = sum(count)-3
    probes = 6*groups
    modes = 4*groups + 2*(2*5*groups+(16*work/shift.lo**2).__ceil__())
    print('At most',groups,'components,',probes,'probes and',modes,'total modes')

if __name__=='__main__':
    main()

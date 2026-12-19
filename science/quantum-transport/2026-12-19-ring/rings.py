"""Rational verification of constant contacts with a strict entropy reserve."""
from fractions import Fraction as F
from pathlib import Path
import json
from heat_intervals import positive, integrated, benchmark, Box, box
if not __debug__:
    raise RuntimeError('Use Python with assertions enabled')

def solve(matrix, rhs):
    rows = [row[:] for row in matrix]
    b = list(rhs)
    for i in range(4):
        j = max(range(i,4), key=lambda k: abs(rows[k][i]))
        rows[i],rows[j] = rows[j],rows[i]
        b[i],b[j] = b[j],b[i]
        a = rows[i][i]
        assert a != 0
        rows[i] = [x/a for x in rows[i]]
        b[i] = b[i]/a
        for k in range(4):
            if i==k:
                continue
            a = rows[k][i]
            rows[k] = [x-a*y for x,y in zip(rows[k],rows[i])]
            b[k] = b[k]-a*b[i]
    return b

def check(row):
    n=row['n']
    p,v=F(row['p']),F(row['v'])
    assert n>=3 and p>0 and v>0
    P,Q=benchmark()
    gain=100*(p/P-1)
    assert gain.lo>F(row['gain'])
    A,B=map(F,row['hc'])
    assert A<B
    leads=[(v/2,F(1,2)), (F(0),F(1))]
    dn,dw=[a-b for a,b in zip(*(integrated(*state,A,B) for state in leads))]
    # Target contact moments in physical x = E-v, at each lead.
    j=p/v-dn
    w=Q-p-dw
    target=(j,w,-j,-w)
    bands=[list(map(F,data)) for data in row['bands']]
    assert len(bands)==n
    ports=[[(A,B)],[(A,B)]]
    occ=[]
    moment=[]
    weights=[]
    for z,l,h,u,t in bands:
        assert l<=h and u<=t and (l<h or u<t)
        assert l==h or u==t or min(h,t)<=max(l,u)
        y=positive(abs(z))[0]
        y=y if z>=0 else 1-y
        occ.append(y)
        integrals=[]
        columns=[]
        for i,(a,b) in enumerate(((l,h),(u,t))):
            if a<b:
                integrals.extend(integrated(*leads[i],a,b))
                ports[i].append((a,b))
            else:
                integrals.extend((box(0), box(0)))
            columns.extend((b-a,(b*b-a*a)/2))
        weights.append(columns)
        moment.append([I-c*y for I,c in zip(integrals,columns)])
    for edges in ports:
        edges.sort()
        for left,right in zip(edges,edges[1:]):
            assert left[1]<=right[0]
    idx=row['controls']
    assert len(idx)==len(set(idx))==4 and min(idx)>=0 and max(idx)<n
    M=[[weights[i][r] for i in idx] for r in range(4)]
    mismatch=[sum(line[r] for line in moment)-target[r] for r in range(4)]
    correction=solve(M,mismatch)
    logits=[box(b[0]) for b in bands]
    for i,dy in zip(idx,correction):
        q=occ[i]+dy
        a,b=min(q.lo,occ[i].lo),max(q.hi,occ[i].hi)
        assert 0<a<=b<1
        dz=max(abs(dy.lo),abs(dy.hi))/(a*(1-b))
        logits[i]=Box(logits[i].lo-dz,logits[i].hi+dz)
        moment[i]=[J-c*dy for J,c in zip(moment[i],weights[i])]
    for r in range(4):
        err=sum(line[r] for line in moment)-target[r]
        assert err.lo<=0<=err.hi
    charge=[line[0]+line[2] for line in moment]
    assert all(not j.lo<=0<=j.hi for j in charge)
    reserve=-sum(a*b for a,b in zip(logits,charge))
    assert reserve.lo>F(1,10**7)
    print(n, 'probes, power', row['p'], 'gain %', gain.brief(),
          'reserve', reserve.brief(), 'lead contacts', sum(map(len,ports))-2, flush=True)

if __name__=='__main__':
    for case in json.loads(Path(__file__).with_name('rings.json').read_text()):
        check(case)

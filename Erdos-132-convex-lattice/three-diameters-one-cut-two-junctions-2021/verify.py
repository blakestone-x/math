"""Exact inventory and witness diagnostics; no geometry inferred by sampling."""
from itertools import combinations, combinations_with_replacement, product

arms = {'RX':'R', 'PY':'P', 'Tx':'T', 'Sy':'S'}
legs = ['PS','TQ']
labels = legs + list(arms)
supports = {'J':'PT', 'V':'SQ','L':'QR'}
mate = dict(zip('PRST','RPTS'))


def edge(a,b):
    assert a!=b
    return ''.join(sorted((a,b)))


def witnesses(missing, absent):
    # s,t>=2; X,x and Y,y denote first and last vertices of each list.
    D = {edge(*e) for e in ['PQ','PR','ST']}
    units = {edge(*p) for p in labels if p!=missing}
    units |= {edge('X','Y'), edge('x','y')}
    units |= {edge(j,c) for j,row in supports.items() if j!=absent for c in row}
    triples = []
    if absent!='V':
        triples += [('VTX', 'QQY' if missing=='Tx' else 'QxY'),
                    ('VPy', 'SSx' if missing=='PY' else 'SYx')]
    else:
        triples.append(('JQx','TLy'))
    for triple,wits in triples:
        assert len(set(triple))==3
        assert not any(edge(a,b) in (D|units) for a,b in combinations(triple,2))
        for c,w in zip(triple,wits):
            assert edge(c,w) in units
            assert not any(edge(v,w) in D for v in triple if v!=w)
    return len(triples)


def singles(missing, absent):
    short = arms.get(missing)
    incident = set(supports[absent])
    possible = []
    checked=0
    for a,b in combinations_with_replacement('PQRST',2):
        checked+=1
        if any(m!=short and m not in incident for m in (a,b)):
            continue  # intact actual endpoints
        if a in incident and b in incident:
            if short in incident:
                assert mate[short] not in incident
            continue  # missing geometric junction and either actual or virtual arm
        if a==b:
            assert a==short and a not in incident
            continue
        assert short not in incident and short in (a,b)
        other=b if a==short else a
        if other!=mate[short]:
            continue
        if short=='R':
            assert absent=='J' and missing=='RX'
        elif short=='S':
            assert absent=='J' and missing=='Sy'
        elif short=='T':
            assert absent=='V' and missing=='Tx'
        else:
            assert missing=='PY' and absent=='L'
            possible.append((a,b))
    assert len(possible)==int(missing=='PY' and absent=='L')
    return checked


def budgets(missing, absent):
    # t=0,1,2,3 counts; t>=3 adds no positions.
    num=0
    def two(t, endpoints):
        return min(2,2*t+endpoints)
    def grouped(t, endpoint):
        # one extra product, unavailable with two same-single slots by §3
        return min(2*t,2)+(t>1 or (not t and endpoint))
    for P,Q,R,S,T in product(range(4),repeat=5):
        b=P+Q+R+S+T
        qx=missing!='RX'
        ly=absent!='L' and missing!='PY'
        ls=absent!='L' and missing!='PS'
        first=absent!='V' or missing!='TQ'  # VR or RT
        common=two(R,qx+ly)+two(Q,first+ls)
        if absent=='L':
            total=common+two(P,0)+two(S,0)+two(T,0)+1+(missing=='PY' and P>0 and R>0)
        elif absent=='J':
            total=common+grouped(P,False)+grouped(T,missing!='Tx')
            total+=two(S,missing not in ['TQ','Sy'])
            total+=(P>0 and missing in ['PS','PY'])
        else:
            total=common+two(P,0)+two(T,missing not in ['PS','Tx'])
            total+=grouped(S,missing!='Sy')+(missing=='PS')+(P>0 and missing=='PY')
        assert total<=7+b
        num+=1
    assert 2+1+10+3<=19
    return num


if __name__=='__main__':
    a=b=c=0
    for missing,absent in product(labels,supports):
        a+=witnesses(missing,absent)
        b+=singles(missing,absent)
        c+=budgets(missing,absent)
    print('triple witness inventories:',a)
    print('single support pairs:',b)
    print('integer row budgets:',c)

"""Exact finite diagnostics of comparison/strand gadgets (not a proof)."""
from itertools import permutations, product, combinations
from random import Random

def nest(e,f,rank):
    if len(set(e+f))<4: return False
    a,b=sorted(rank[x] for x in e)
    c,d=sorted(rank[x] for x in f)
    return a<c<d<b or c<a<b<d

def local():
    count=0
    for late in (False,True):
        rel = [(3,0),(4,2),(5,1),(5,3),(5,4)] if late else [(0,3),(2,4),(1,5),(3,5),(4,5)]
        feasible=set()
        for p in permutations(range(6)):
            r={v:i for i,v in enumerate(p)}
            ok=all(r[u]<r[v] for u,v in rel) and not nest((3,4),(1,5),r)
            if ok: feasible.add(tuple(x for x in p if x<3))
            count+=1
        expect={p for p in permutations(range(3)) if p[-1 if late else 0]!=1}
        assert feasible==expect
    return count

def gates():
    count=0
    for m in range(2,9):
        anchors=list(range(m+3))
        # Distinct representative positions in every gap
        lo={g:4*g+1 for g in range(-1,m+3)}
        hi={g:4*g+2 for g in range(-1,m+3)}
        ar={i:4*i for i in anchors}
        gate=list(zip(anchors,anchors[1:]))
        def safe(g,h):
            r=dict(ar); r['x']=lo[g]; r['y']=hi[h]
            return not any(nest(('x','y'),e,r) for e in gate)
        def start(g):
            r=dict(ar); r['x']=lo[g]
            return not any(nest((0,'x'),e,r) for e in gate)
        def end(g):
            r=dict(ar); r['x']=lo[g]
            return not any(nest(('x',m+2),e,r) for e in gate)
        paths=[(g,) for g in lo if start(g)]
        for _ in range(m-1):
            paths=[p+(h,) for p in paths for h in lo if safe(p[-1],h)]
        count+=len(paths)
        assert [p for p in paths if end(p[-1])]==[tuple(range(1,m+1))]
    return count

def construct(var_order,triples):
    m=2*len(triples); strands=list(var_order); tests=[]
    for a,b,c in triples:
        for late in (False,True):
            i=len(tests)+1
            A,C,D=('A',i),('C',i),('D',i)
            rel = [(A,a),(C,c),(D,b),(D,A),(D,C)] if late else [(a,A),(c,C),(b,D),(A,D),(C,D)]
            # Choose a local order by exhaustive constant-size search, then merge
            # with already positioned strands relative to the original variables.
            loc_order=next(p for p in permutations((a,b,c,A,C,D)) if tuple(x for x in p if x in (a,b,c))==tuple(x for x in var_order if x in (a,b,c)) and all(p.index(u)<p.index(v) for u,v in rel) and not nest((A,C),(b,D),dict(zip(p,range(6)))))
            for j,z in enumerate(loc_order):
                if z in (A,C,D):
                    later=next((x for x in loc_order[j+1:] if x in strands),None)
                    if later is None: strands.append(z)
                    else: strands.insert(strands.index(later),z)
            tests.append((i,A,C,D,b,rel))
    order=[('t',0)]
    edges=[[] for _ in range(7)]
    def v(z,i): return ('v',z,i)
    def t(i): return ('t',i)
    for i in range(m+2): edges[0].append((t(i),t(i+1)))
    for z in strands:
        pp=[t(0)]+[v(z,i) for i in range(1,m+1)]+[t(m+2)]
        edges[0].extend(zip(pp,pp[1:]))
    for i in range(1,m+1):
        order.append(t(i)); order.extend(v(z,i) for z in strands)
    order.extend((t(m+1),t(m+2)))
    for i,A,C,D,b,rel in tests:
        edges[1].extend(((v(A,i),v(C,i)),(v(b,i),v(D,i))))
        for j,(u,w) in enumerate(rel,2):
            P,Q=('P',i,j),('Q',i,j)
            order.extend((P,Q))
            edges[j].extend(((v(u,i),P),(v(w,i),Q)))
    r=dict(zip(order,range(len(order))))
    assert len(r)==len(order)
    checks=0
    for es in edges:
        for e,f in combinations(es,2):
            assert not nest(tuple(e),tuple(f),r), (e,f)
            checks+=1
    # FVS certificate by union-find.
    parent={x:x for x in order if x not in (t(0),t(m+2))}
    def root(x):
        while parent[x]!=x: x=parent[x]
        return x
    for es in edges:
        for u,w in es:
            if u in parent and w in parent:
                a,b=root(u),root(w); assert a!=b; parent[a]=b
    return checks

if __name__=='__main__':
    print('Local order permutations:',local())
    print('Gate paths enumerated:',gates())
    rng=Random(44);checks=0
    for _ in range(100):
        n=rng.randrange(3,9); vs=list(range(n));rng.shuffle(vs); tt=[]
        for _ in range(rng.randrange(1,5)):
            a,b,c=sorted(rng.sample(range(n),3))
            tt.append((vs[a],vs[b],vs[c]) if rng.randrange(2) else (vs[c],vs[b],vs[a]))
        checks+=construct(vs,tt)
    print('Global valid layouts:',100, 'edge-pair checks:',checks)

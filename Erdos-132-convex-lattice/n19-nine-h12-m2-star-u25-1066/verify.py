"""Exact census, replay and analytic certificate; Python 3 and Node."""
import concurrent.futures
import itertools
import json
import os
from pathlib import Path
import subprocess
import tempfile
from generate import solve, fullmasks, n
P = Path(__file__).resolve().parent
pair = tuple(itertools.combinations(range(12), 2))
def canon(E):
    return min(tuple(sorted(tuple(sorted(((a+s*x)%12,(a+s*y)%12))) for x,y in E))
               for a in range(12) for s in (-1,1))
def span(a,b):
    return min((b-a)%12,(a-b)%12)
assert n == 12
U = solve(2)
assert len(U) == 36
stars = {canon(((0,b),(0,c))) for b,c in itertools.combinations(range(1,12),2)
         if min(span(0,b),span(0,c)) >= 3}
indices = [i for i,u in enumerate(U) if len(set(sum(u,()))) == 3]
assert len(stars) == 12 and stars == {canon(U[i]) for i in indices}
step3,step4 = ([i for i in indices if min(span(*e) for e in U[i]) == s] for s in (3,4))
assert len(step3) == 6 and step4 == [13,14,15,16]
assert set(indices) - set(step3+step4) == {25,26}
u = U[25]
assert u == ((0,5),(0,6))
D = fullmasks(u,12)
assert len(D) == 394
base = (P/'rank-circle.cjs').read_text()
old = 'if(ct[r]>=3)centers.push(a);'
new = 'if(ct[r]>=3){for(let b of S){let k=pr.id[a][b];if(L[k]>r||H[k]<r)return true;}centers.push(a);}'
assert base.count(old) == 1
patched = (P/'rank-center.cjs').read_text()
assert base.replace(old,new) == patched
with tempfile.TemporaryDirectory(prefix='h12-u25-') as td:
    T = Path(td)
    (T/'terminals').mkdir()
    out = subprocess.check_output(['node',str(P/'rank-masks.cjs'),'u25'],cwd=T,
                                  input=json.dumps(dict(n=n,U=u,D=D)),text=True)
    assert out == 'u25 394 chambers 10 group visits 2702 unresolved 849\n'
    rows = json.loads((T/'u25.open').read_text())
    assert len(rows) == 849
    masks = sorted({tuple(sorted(r['D'])) for r in rows})
    assert len(masks) == 199
    paths = []
    for k,mask in enumerate(masks):
        name = f'terminals/u25-mask{k}.json'
        data = dict(n=n,U=list(map(list,u)),D=[list(pair[j]) for j in mask],off=8)
        (T/name).write_text(json.dumps(data))
        paths.append(name)
        if k in (120,138):
            assert data == json.loads((P/f'u25-mask{k}.json').read_text())
    data = json.loads((T/paths[120]).read_text())
    X = {5,6}
    cyc = [0,4,10,3,9,2,8,1,7]
    assert all(X.intersection(e) for e in data['U'])
    assert len(set(cyc)) == 9 and not X.intersection(cyc)
    assert all(sorted([a,b]) in data['D'] for a,b in zip(cyc,cyc[1:]+cyc[:1]))
    V = sorted(cyc)
    assert all((V.index(a)-V.index(b))%9 in (4,5) for a,b in zip(cyc,cyc[1:]+cyc[:1]))
    assert 19-len(X) == 17 > 12
    print('PASS twelve star orbits split 6+4+1+1; U25 394 masks, 2702 group visits, 849 rows, 199 terminal masks',flush=True)
    print('PASS mask120: delete leaves 5,6; remaining 17 sites contain diameter nine-cycle',flush=True)
    base_paths = [p for k,p in enumerate(paths) if k not in (120,138)]
    inc = 'for(let r=L[k];r<=H[k];r++)'
    dec = 'for(let r=H[k];r>=L[k];r--)'
    def replay(job):
        kind,order,src,ps = job
        if order == 'reverse':
            assert src.count(inc) == 1
            src = src.replace(inc,dec)
        engine = T/f'{kind}-{order}.cjs'
        engine.write_text(src)
        txt = subprocess.check_output(['node','--max-old-space-size=512',str(engine),*ps],
                                      cwd=T,env=dict(os.environ,BUDGET='20000'),text=True)
        receipt = [json.loads(l) for l in txt.splitlines()]
        assert [r['path'] for r in receipt] == ps
        assert all(r['closed'] == 10 and r['opens'] == [] and r['U']==list(map(list,u))
                   and r['off'] == 8 for r in receipt)
        return kind,order,len(ps)*10,sum(r['nodes'] for r in receipt)
    jobs = [(kind,order,src,ps) for kind,src,ps in
            [('base',base,base_paths),('center',patched,[paths[138]])]
            for order in ('forward','reverse')]
    with concurrent.futures.ThreadPoolExecutor(max_workers=4) as pool:
        for kind,order,chambers,visits in pool.map(replay,jobs):
            print('PASS fresh',kind,order,chambers,'chambers',visits,'visits',flush=True)
print('PASS U25 fully excluded; all 12 h12 two-diameter star types now closed in the scope index')

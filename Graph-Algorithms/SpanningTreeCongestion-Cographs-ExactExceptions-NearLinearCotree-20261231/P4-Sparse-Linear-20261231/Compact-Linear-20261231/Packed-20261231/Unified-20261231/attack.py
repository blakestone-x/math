"""Reassociate binary inputs without changing the underlying graph."""
import sys
from pathlib import Path
from random import Random
from itertools import islice
sys.path.insert(0, str(Path(__file__).resolve().parent.parent))
import verify_packed as vp

rng = Random(1734091)
def recode(t, mode):
    if not t:
        return ()
    if t[0] in 'FT':
        return (t[0], t[1], recode(t[2], mode) if t[2] is not None else None)
    a = [recode(x, mode) for x in t[1:]]
    if mode == 2:
        rng.shuffle(a)
    def group(xs):
        if len(xs) == 1:
            return xs[0]
        i = (1, len(xs)//2, rng.randrange(1,len(xs)))[mode]
        return (t[0], group(xs[:i]), group(xs[i:]))
    return group(a)

def cases():
    for row in vp.shapes(10):
        for t in row:
            yield t
    for i in range(750):
        k = rng.choice([2,3,4,7])
        head = vp.gen(rng.randrange(1,15),i%2)
        spider = (rng.choice('FT'), k, head)
        sides = [('U', spider, ()), ('U',)+ ((),)*rng.randrange(2,19)]
        for _ in range(rng.randrange(1,5)):
            sides.append(('U', (), vp.gen(rng.randrange(1,9),1)))
        yield ('J', *sides)

def check(exe):
    vp.exe = exe
    it = cases()
    total = variants = thresholds = 0
    while batch := list(islice(it, 40)):
        lines, graphs, queries, want, keys = [], [], [], [], []
        for j,t in enumerate(batch):
            for u in dict.fromkeys([t]+[recode(t, i) for i in range(3)]):
                g = vp.graph(u)
                code = vp.code(u)
                lines.append(code)
                keys.append(j)
                graphs.append(g)
                for scale in ([1,2,4,8,16] if len(g)<=10 else [1,4,16,32]):
                    d = vp.labels(u,scale)
                    for cap in {rng.randrange(2*max(d)+2), max(d)}:
                        queries.append(f'{scale} {cap} : {code}')
                        want.append(vp.oracle(g,d,cap))
        seen = {}
        for force in (False,True):
            for key,g,code,out in zip(keys,graphs,lines,vp.run(lines,force),strict=True):
                k,*e = map(int,out.split())
                assert seen.setdefault(key,k) == k, (code,k,seen)
                assert len(e)==2*(len(g)-1)
                assert max(vp.loads(g,list(zip(e[::2],e[1::2]))),default=0)==k,code
            for q,expected,z in zip(queries,want,vp.run(queries,force,True),strict=True):
                assert int(z)==expected,(q,expected,z,force)
        total += len(batch)
        variants += len(lines)
        thresholds += len(queries)
    print('base cases',total,'decompositions',variants,'thresholds',thresholds,'per mode, two modes')
if __name__=='__main__':
    check(sys.argv[1])

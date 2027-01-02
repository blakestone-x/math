"""Exact finite diagnostics: chart product coordinates and packet separator.
These are not a full realization algorithm, nor a test of external novelty."""
import itertools, random, json
rng=random.Random(20270102)
def mm(a,b,p):
    return tuple(sum(a[2*i+k]*b[2*k+j] for k in range(2))%p
                 for i in range(2) for j in range(2))
def solve(cols,y,p):
    a=[[c[i]%p for c in cols]+[y[i]%p] for i in range(4)]
    for j in range(4):
        z=next((i for i in range(j,4) if a[i][j]),None)
        if z is None: return None
        a[j],a[z]=a[z],a[j]
        q=pow(a[j][j],-1,p);a[j]=[(q*x)%p for x in a[j]]
        for i in range(4):
            if i!=j:
                q=a[i][j];a[i]=[(x-q*y)%p for x,y in zip(a[i],a[j])]
    return tuple(a[i][4] for i in range(4))
counts={}
for p in [2,3,5,7]:
    count=0; trials=0
    while trials<100:
        ps=[(1,0,0,1)]+[tuple(rng.randrange(p) for _ in range(4)) for _ in range(4)]
        if solve(ps[:4],(0,0,0,0),p) is None: continue
        trials+=1
        for x in ps:
            for y in ps:
                z=mm(x,y,p);s=rng.randrange(p)
                v=tuple((a-s*b)%p for a,b in zip(z,ps[4]))
                c=solve(ps[:4],v,p)+(s,)
                assert tuple(sum(a*b[i] for a,b in zip(c,ps))%p for i in range(4))==z
                count+=1
    counts[str(p)]={"charts":trials,"product_coordinates":count}
# Packet filtering over the rationals using radix weights (coordinates from 0..3).
packet_checks=0
for q in [2,3,4]:
    for packets in itertools.combinations(list(itertools.product(range(3),repeat=3)),q):
        grid=list(itertools.product(*[sorted({x[i] for x in packets}) for i in range(3)]))
        ell=lambda x:x[0]+3*x[1]+9*x[2]
        assert len({ell(x) for x in grid})==len(grid)
        permitted={ell(x) for x in packets}
        assert {x for x in grid if ell(x) in permitted}==set(packets)
        packet_checks+=1
print(json.dumps({"status":"PASS","chart_diagnostics":counts,"packet_filter_diagnostics":packet_checks,
                  "scope":"finite exact illustrations, not full chart-center elimination"},indent=2))


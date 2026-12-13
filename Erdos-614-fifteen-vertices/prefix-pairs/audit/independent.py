"""Independent diagnostics. Python 3.10+, standard library, no manuscript imports."""
from collections import defaultdict, Counter
from fractions import Fraction
from math import isqrt,comb
from itertools import combinations_with_replacement

if not __debug__:
    raise RuntimeError("enable assertions")


def scoretest(m):
    # Necessary condition on any sorted tournament score list:
    # every initial j entries count all edges internal to those j vertices.
    r=m-1
    scale=10**16
    root=[isqrt(k*scale**2) for k in range(m)]
    target=sum((r-k)*(root[k]+1) for k in range(m))
    n=0
    for scores in combinations_with_replacement(range(m),m):
        if sum(scores)!=comb(m,2): continue
        if any(sum(scores[:j])<comb(j,2) for j in range(2,m)): continue
        n+=1
        if scores!=tuple(range(m)):
            assert sum((r-k)*root[k] for k in scores)>target
    return n


def plane(q, damage=False):
    # Affine slopes, vertical lines, and the line at infinity.
    # Vertices x,b,c, points, lines and w have degree >2.
    # The unused integers for 2-valent vertices are allocated on subdivision.
    adj=defaultdict(dict)
    seg={}
    number=0
    def new():
        nonlocal number
        number+=1
        return number
    def edge(u,v,k):
        assert v not in adj[u]
        adj[u][v]=adj[v][u]=k
        seq=(u,)+tuple(new() for _ in range(k-1))+(v,)
        seg[u,v]=seq[:-1]
        seg[v,u]=seq[:0:-1]
    x,b,c=new(),new(),new()
    edge(x,b,2)
    edge(b,c,1)
    start=seg[x,b]+(b,c)
    points=[[new() for _ in range(q)] for _ in range(q)]
    inf=[new() for _ in range(q+1)]
    lines=[]
    def line(ys):
        v=new()
        lines.append(v)
        edge(v,x,2)
        for y in ys:edge(y,v,3)
    for i in range(q):
        line(points[i]+[inf[-1]])
        for j in range(q):
            line([points[t][(i*t+j)%q] for t in range(q)]+[inf[i]])
    line(inf)
    if damage:
        edge(lines[0],points[1][0],3)
    ys=sum(points,[])+inf
    for y in ys:
        edge(c,y,2)
        for _ in range(q-2):
            w=new()
            edge(x,w,3)
            edge(w,y,2)
            edge(b,w,5)

    groups=defaultdict(set)
    arcs={}
    bad=set()
    kinds=Counter()
    def validate(path):
        assert len(path)==10
        wrap=path+path
        for j in range(10):
            z=wrap[j:j+5]
            e,f=wrap[j-1],wrap[j+5]
            if z[0]>z[-1]:
                z,e,f=z[::-1],f,e
            if z not in arcs:arcs[z]=(e,f)
            a,d=arcs[z]
            if a!=e:a=None
            if d!=f:d=None
            if a is None and d is None:bad.add(z)
            arcs[z]=(a,d)
            p=wrap[j:j+6]
            groups[p[0],p[-1]].add(p)
            groups[p[-1],p[0]].add(p[::-1])

    def visit(p,s):
        i,u=p[0],p[-1]
        if len(p)>2 and i in adj[u] and s+adj[u][i]<=10 and p[1]<u:
            seq=tuple(t for a,z in zip(p,p[1:]+p[:1]) for t in seg[a,z])
            validate(seq)
            lengths=tuple(sorted(adj[a][z] for a,z in zip(p,p[1:]+p[:1])))
            kinds[lengths]+=1
        if s>=9:return
        for v,k in adj[u].items():
            if s+k<=9 and v>i and v not in p:
                visit(p+(v,),s+k)
    for i in adj:visit((i,),0)
    if damage:
        assert bad
        print("Extraneous plane incidence at q=3, failed four-edge arcs",len(bad))
        return
    assert not bad
    r=q*q+q+1
    k,l=q+1,q-2
    assert len(adj[x])==q**3
    assert sum(kinds.values())==r*(k*k+l*(k+3)+comb(l,2))
    heavy={pair:ps for pair,ps in groups.items() if len(ps)>=3}
    first={p[-1]:p for pair in heavy for p in heavy[pair] if p[:4]==start}
    rev={p[-1]:p for pair in heavy for p in heavy[pair] if p[:4]==start[::-1]}
    assert set(first)==set(ys) and set(rev)==set(lines)
    for y,p in first.items():
        branches=heavy[x,y]
        assert len(branches)==1+k+l
        assert sum((a[2],p[3]) in heavy for a in branches-{p})==k
        assert sum((p[2],a[3]) in heavy for a in branches-{p})==l
    print('q',q,'vertices',number,'cycles',sum(kinds.values()),'arcs',len(arcs),
          'i,o',k,l,'squared ratio',Fraction(k*k*l,q**3))


if __name__=='__main__':
    print('Tournament score lists passing subset bounds, m=2..12',
          [scoretest(i) for i in range(2,13)])
    for q in (3,5,7,11):plane(q)
    plane(3,True)

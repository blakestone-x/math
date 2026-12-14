"""Rational illustrations of the motion-energy reductions, not an incidence proof."""
from collections import Counter, defaultdict
from fractions import Fraction as Q
from itertools import combinations, product

def add(x,y):
    return x[0]+y[0], x[1]+y[1]

def sub(x,y):
    return x[0]-y[0], x[1]-y[1]

def mul(x,y):
    return x[0]*y[0]-x[1]*y[1], x[0]*y[1]+x[1]*y[0]

def norm(x):
    return x[0]**2+x[1]**2

def div(x,y):
    z = mul(x,(y[0],-y[1]))
    return Q(z[0],norm(y)), Q(z[1],norm(y))

def turn(u):
    return (1-u*u)/(1+u*u), 2*u/(1+u*u)

def image(h,x):
    return add(mul(h[0],x),h[1])

def ratio(l,h):
    return div(h[0],l[0]), div(sub(h[1],l[1]),l[0])

def directed(p,q,x,y):
    # Direct map sending p -> x and q -> y, assuming equal nonzero length.
    a = div(sub(y,x),sub(q,p))
    return a,sub(x,mul(a,p))

def nongeneric_lines(F):
    # Each pair with distinct multipliers spans the unique line b=w-ay.
    lines = defaultdict(set)
    for h,l in combinations(F,2):
        if h[0]!=l[0]:
            y = div(sub(l[1],h[1]),sub(h[0],l[0]))
            w = image(h,y)
            assert image(l,y)==w
            lines[y,w].update([h,l])
    return lines

def remove(F,limit):
    F = set(F)
    assert max(Counter(h[0] for h in F).values()) <= limit
    pencils = {}
    while True:
        lines = nongeneric_lines(F)
        if not lines:
            break
        key = max(lines,key=lambda key:(len(lines[key]),key))
        if len(lines[key])<=limit:
            break
        assert key not in pencils
        pencils[key] = lines[key]
        F -= lines[key]
    return F,pencils

def squares(C):
    return sum(n*n for n in C.values())

def check(F,X,limit):
    assert len(F)==len(set(F)) and all(norm(h[0])==1 for h in F)
    rest,G = remove(F,limit)
    assert len(rest)+sum(map(len,G.values()))==len(F)
    F1 = set(F)-rest
    def energy(A):
        return squares(Counter(image(h,x) for h in A for x in X))
    assert energy(F)<=2*(energy(rest)+energy(F1))
    # Check the quotient convention and the ordered-quadruple bijection.
    groups = defaultdict(list)
    for x,y in product(X,repeat=2):
        if x!=y:
            groups[norm(sub(x,y))].append((x,y))
    g = Counter()
    for group in groups.values():
        for (x,y),(u,v) in product(group,repeat=2):
            g[directed(x,y,u,v)]+=1
    assert sum(g.values())==sum(len(L)**2 for L in groups.values())
    quot = Counter(ratio(l,h) for h,l in product(rest,repeat=2))
    v = {f:sum(image(f,x) in X for x in X) for f in quot}
    assert all(g[f]==n*(n-1) for f,n in v.items())
    assert energy(rest)==sum(quot[f]*v[f] for f in quot)
    assert max(0,energy(rest)-len(rest)**2)**2<=2*squares(quot)*sum(g.values())

    by_output = defaultdict(list)
    cent = same = other = 0
    for y,w in G:
        by_output[w].append(y)
    outputs = {key:Counter(image(h,x) for h in fam for x in X if x!=key[0])
               for key,fam in G.items()}
    for w,inputs in by_output.items():
        local = 0
        for p,q in product(inputs,repeat=2):
            C = outputs[p,w]
            D = outputs[q,w]
            local+=sum(z*D[v] for v,z in C.items())
        pop = Counter((p,norm(sub(x,p))) for p in inputs for x in X if x!=p)
        assert local<=squares(pop)*sum(len(G[p,w]) for p in inputs)
        same+=local
    for (p,w),(q,z) in product(G,repeat=2):
        C = outputs[p,w]
        D = outputs[q,z]
        if w!=z:
            tmp = sum(n*D[v] for v,n in C.items())
            assert tmp<=2*len(X)**2
            other+=tmp
        # Match with one or both pins equal to their pencil input.
        if p in X:
            cent+=len(G[p,w])*D[w]
        if q in X:
            cent+=len(G[q,z])*C[z]
        if p in X and q in X and w==z:
            cent+=len(G[p,w])*len(G[q,z])
    assert cent<=2*len(F1)**2
    assert energy(F1)==cent+same+other
    print('frames, rest, pencils, E(rest), center, same, other:',
          len(F),len(rest),len(G),energy(rest),cent,same,other)
    return rest,G,cent,same,other

def diagnostics():
    X = set(product(range(-2,3),repeat=2))
    X.add((Q(3,5),Q(4,5)))
    F = []
    data = [((0,0),(1,2)),((1,1),(1,2)),((-1,1),(1,2)),
            ((0,-1),(0,1)),((4,2),(1,-1)),((2,0),(1,-1))]
    for i,(p,w) in enumerate(data):
        for j in range(i+5):
            a = turn(Q(20*i+j,50))
            F.append((a,sub(w,mul(a,p))))
    extra = [(turn(Q(1)),(1,j)) for j in range(3)]+[
             (turn(Q(0)),(0,j)) for j in range(3)]
    F+=extra
    rest,G,cent,same,other = check(F,X,4)
    assert len(G)==len(data) and cent and same and other
    assert all(len(pts)<=4 for pts in nongeneric_lines(rest).values())
    # Powers of M and log M saved in the two parts of the proof.
    q,b,l,h = Q(1,5),Q(2,5),Q(3,5),Q(39,50)
    goal,loggoal = Q(14,5),Q(2,5)
    assert Q(3,2)+q/4+Q(5,4)==Q(3,2)+l/2+1==goal
    assert Q(1,2)-Q(2,5)/4==Q(1,2)-Q(1,5)/2==loggoal
    assert 2+2*(1-l)==1+b+1+(1-l)==goal
    assert 2*Q(1,5)==loggoal>Q(1,5)
    assert 1+max(2-b,1+h)+Q(1,1000)<goal
    print('common exponents:',goal,loggoal)

diagnostics()

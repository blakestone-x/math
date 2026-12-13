"""Exact seven-site identities and finite checks of the terminal charging rule."""
from itertools import combinations, product
from sympy import symbols, together, expand, rem

x,y,z,f,g,h,t,v = symbols("x y z f g h t v")
d = 1+x*y
a = (x+y)/2
u = z*z-x*y
rel = [
    (v, 4*z*z-u*u),
    (t, 4*d-z*z),
    (h, 1-(x-y)**2/4),
    (f, 1-x*x/4),
    (g, 1-y*y/4)
]


def check(expr):
    top, bottom = together(expr).as_numer_denom()
    assert bottom.free_symbols <= {x,y,z}
    p = expand(top)
    for var, rhs in rel:
        if var in p.free_symbols:
            p = rem(p, var**2-rhs, var)
    assert expand(p) == 0, p


def norm(P, Q):
    return (P[0]-Q[0])**2+(P[1]-Q[1])**2


def det(P,Q,R):
    return (Q[0]-P[0])*(R[1]-P[1])-(Q[1]-P[1])*(R[0]-P[0])


def geometry():
    W, N, R, T = (-x/2,0), (x/2,0), (y/2,h), (-y/2,h)
    ex, ey = (a*z-h*t)/(2*d), (h*z+a*t)/(2*d)
    Z = W[0]+z*ex,z*ey
    V = W[0]+(u*ex+v*ey)/(2*z), (u*ey-v*ex)/(2*z)
    check(ex**2+ey**2-1)
    check(det(R,Z,W)-z*t/2)
    check(det(W,V,Z)-v/2)
    for mode in [0,1]:
        X = (0,h-g if mode else f)
        pts = dict(W=W,N=N,R=R,S=T,V=V,Z=Z,X=X)
        slots = {}
        def assign(k,w):
            key = tuple(sorted(k))
            assert key not in slots
            slots[key] = w
        for k in ("WR","RZ","VZ","NS"):
            assign(k,d)
        for k in ("WS","NR","WV")+ (("XR","XS") if mode else ("XW","XN")):
            assign(k,1)
        assign("WN",x*x)
        assign("RS",y*y)
        assign("WZ",z*z)
        for k in (("XW","XN") if mode else ("XR","XS")):
            assign(k,x*x/4+(h-g)**2 if mode else y*y/4+(h-f)**2)
        assign("ZN",x*x+z*z-2*x*z*ex)
        assign("ZS",1+z*z-(x-y)*z*ex-2*h*z*ey)
        for k in ("XZ","XV","VN","VS","VR"):
            assign(k,norm(*[pts[i] for i in k]))
        assert len(slots)==21
        for p,q in combinations(sorted(pts),2):
            check(norm(pts[p],pts[q])-slots[(p,q)])
    print("exact pair assignments 42; orientation determinants z*t/2 and v/2")


def diameter(cells):
    adj = {}
    for p,q in cells:
        adj.setdefault(p,set()).add(q)
        adj.setdefault(q,set()).add(p)
    best = 0
    for p in adj:
        seen, pending = {p}, [(p,0)]
        for q,r in pending:
            best = max(best,r)
            for item in adj[q]-seen:
                pending.append((item,r+1))
                seen.add(item)
        assert len(seen)==len(adj)
    return best


def words():
    numbers = [0,0,0,0]
    for length in range(2,11):
        for seq in product((0,1),repeat=length):
            pos = [0,0]
            cells = [(0,1)]
            for step in seq:
                pos[step] += 1
                cells.append((2*pos[0],2*pos[1]+1))
            turns = [j for j in range(1,length) if seq[j]!=seq[j-1]]
            t = diameter(cells)
            assert t == len(turns)+2
            u = length-1-len(turns)
            if t<3:
                continue
            numbers[0]+=1
            end = []
            for flip in (0,1):
                read = cells[::-1] if flip else cells
                if (seq[0] if flip else seq[-1])==1:
                    read = [(b,a) for a,b in read]
                (Z,V),(T,R),(W,U) = read[-3:]
                assert R==U and W!=T
                if V==R: # repeated increment protects this end
                    assert Z!=T and u
                    end.append(None)
                    continue
                assert Z==T and len({Z,V,R,W})==4
                mark = (1 if flip else length-1)
                assert mark in turns
                end.append(mark)
                numbers[1] += 1
                if sum(V in e for e in cells)==1:
                    # Count V when genuinely intermediate in its fan.
                    fan = [b for a,b in read if a==Z]
                    numbers[2] += int(V in fan[1:-1])
            for mask in range(1<<len(turns)):
                misses = {k for j,k in enumerate(turns) if mask>>j&1}
                fs = sum(k is None or k in misses for k in end)
                assert (min(1,fs) if t==3 else fs) <= u+len(misses)
                numbers[3]+=1
    print("blocks, literal end readings, V intermediate, missing-turn masks:",*numbers)


if __name__=="__main__":
    geometry()
    words()

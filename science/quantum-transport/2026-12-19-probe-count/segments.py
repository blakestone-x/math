"""An upper bound for segmented natural-parameter paths near the power ceiling."""
from grids import Q, G, root, IL, IH, K_LOW, Interpolant
from itertools import combinations
import json

HOT = Q(1,2),Q(0)
COLD = Q(1),Q(-2)
U0,U1 = (Q(2,3),2*IL/3),(Q(2,3),2*IH/3)
V0,V1 = (Q(2,3),-(4+2*IH)/3),(Q(2,3),-(4+2*IL)/3)
DEFAULTS = U0,U1,V0,V1
RAD = Q(64)
# Both tails after the factor 1/2. The first 80 terms lower bound exp(30).
term = total = Q(1)
for j in range(1,80):
    term *= Q(30,j)
    total += term
TAIL = Q(74,total)


def segment(grid, i, start, low_end, high_end,endpoints=None):
    """Upper bound on integral of half width times Fermi change on retained pieces."""
    if endpoints is None:
        endpoints=DEFAULTS
        finite=False
    else:
        finite=True
    U0,U1,V0,V1=endpoints
    mid = tuple((a+b)/2 for a,b in zip(low_end,high_end))
    lines = [HOT,COLD,U0,U1,V0,V1,start,low_end,high_end,mid,(Q(0),Q(0))]
    points = {-RAD, Q(4), RAD}
    if finite:
        points.update(map(Q,range(-64,65,2)))
    for (a,b),(c,d) in combinations(lines,2):
        if a != c:
            y = (d-b)/(a-c)
            if -RAD < y < RAD:
                points.add(y)
    points = sorted(points)
    cost = TAIL
    second = Q(457,total)
    for l,r in zip(points,points[1:]):
        z = (r+l)/2
        def ev(line):
            return line[0]*z+line[1]
        def high(*args):
            return max(args,key=ev)
        def low(*args):
            return min(args,key=ev)
        if i == 0:
            bottom,top = low(HOT,U0),high(HOT,U1)
        else:
            bottom,top = low(COLD,V0),high(COLD,V1)
        left = high(bottom,low(start,low_end))
        right = low(top,high(start,high_end))
        portions = [(left,right)]
        if z > 4:
            L,R = high(HOT,V1),low(COLD,U0)
            assert ev(L) <= ev(R)
            portions = [(left,low(right,L)),(high(left,R),right)]
        if ev(mid) >= ev(start):
            width = tuple(a-b for a,b in zip(high_end,start))
        else:
            width = tuple(a-b for a,b in zip(start,low_end))
        assert ev(width) >= 0
        for a,b in portions:
            if ev(a) < ev(b):
                left_mass = grid.weighted(a,width,l,r)
                right_mass = grid.weighted(b,width,l,r)
                size = (r-l)*ev(width)
                assert 0 <= left_mass <= size and 0 <= right_mass <= size
                correction = (min(left_mass,size-left_mass)+min(right_mass,size-right_mass))/(4*G**2)
                correction += Q(4,10**14)*size
                first = (left_mass-right_mass+correction)/2
                assert first>=0
                cost += first
                if finite:
                    width_cap=max(width[0]*e+width[1] for e in (l,r))
                    second += first*width_cap/6
    if finite:
        return cost,second
    return cost


def route():
    grid = Interpolant(False, 67)
    with open("paths120.json") as f:
        tracks = json.load(f)
    assert len(tracks) == 2
    length = Q(0)
    for i, entries in enumerate(tracks):
        path = [HOT if i == 0 else COLD]
        for s,b in entries:
            assert type(s)==int and type(b)==int
            point = Q(s,10**9),Q(b,10**9)
            assert Q(1,2) < point[0] < 1 and abs(point[1]) <= 2
            path.append(point)
        low_end, high_end = (U0,U1) if i == 0 else (V0,V1)
        path.append(low_end)
        assert all((y[0]-x[0])*(1-2*i)>0 for x,y in zip(path,path[1:]))
        bounds = [segment(grid,i,x,y,y) for x,y in zip(path,path[1:-1])]
        bounds.append(segment(grid,i,path[-2],low_end,high_end))
        assert all(v>0 for v in bounds)
        part = sum(root(v)+Q(1,10**20) for v in bounds)
        print("Chain",i,"upper length in millionths",int(part*10**6)+1)
        length += part
    value = length**2/K_LOW
    print("Upper rate in millionths",int(value*10**6)+1)
    assert value < Q("1.024972")

if __name__ == "__main__":
    route()

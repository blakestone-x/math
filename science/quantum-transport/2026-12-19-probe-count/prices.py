"""Lower rate by energy-logit polygons. Run the C++ verifier from this directory."""
import subprocess
from grids import Q, EPS, root, K_HIGH, Interpolant, IL, IH

COORD = 48600000000
SLOPE = 108 << 37
UNIT = 10**10
CAP = 10002400000
A = Q(1,2), Q(0)
B = Q(1), Q(-2)
L, R = Q("0.34998"), Q("0.35")
assert L < IL < IH < R
U0, U1 = (Q(2,3),2*L/3), (Q(2,3),2*R/3)
V0, V1 = (Q(2,3),-(4+2*R)/3), (Q(2,3),-(4+2*L)/3)


def strips(mid):
    if mid < -4*R:
        return [(U1,A),(B,V0)]
    if mid < -4*L:
        return [(B,V0)]
    if mid < 2-2*R:
        return [(A,U0),(B,V0)]
    if mid < 2-2*L:
        return [(A,U0)]
    if mid < 4:
        return [(A,U0),(V1,B)]
    if mid < 6+2*L:
        return [(B,U0),(V1,A)]
    if mid < 6+2*R:
        return [(V1,A)]
    if mid < 8+4*L:
        return [(U1,B),(V1,A)]
    if mid < 8+4*R:
        return [(U1,B)]
    return [(U1,B),(A,V0)]


def polygons():
    breaks = [Q(i,6) for i in range(-72,67)]
    breaks += [Q(i) for i in (-26,-22,-19,-17,-15,-14,-13,12,13,15,18,22)]
    breaks += [-4*R,-4*L,2-2*R,2-2*L,6+2*L,6+2*R,8+4*L,8+4*R]
    breaks = sorted(set(breaks))
    for l,h in zip(breaks,breaks[1:]):
        if h-l < Q(1,10000):
            continue
        for left,right in strips((l+h)/2):
            for end in (l,h):
                assert left[0]*end+left[1] <= right[0]*end+right[1]
            lines = [tuple(((18-i)*x+i*y)/18 for x,y in zip(left,right)) for i in range(19)]
            for a,b in zip(lines,lines[1:]):
                yield l,h,*a,*b


def area(grid,p):
    """Lower bound on angular area by double primitive."""
    l,h,a,b,c,d = p
    prim = grid.angular_primitive
    right = (prim(c*h+d)-prim(c*l+d))/c
    left = (prim(a*h+b)-prim(a*l+b))/a
    volume = (h-l)*((c-a)*(h+l)/2+d-b)
    return max(Q(0),right-left-EPS*volume)


def verify():
    with open("fine.txt") as stream:
        prices = [int(q) for q in stream.read().split()]
    polys = list(polygons())
    assert len(prices)==len(polys)
    grid = Interpolant(True, 30)
    numerator = Q(0)
    records = [f"{len(polys)} {CAP}"]
    for p,q in zip(polys,prices):
        assert 0 <= q <= UNIT
        numerator += root(Q(q,UNIT))*area(grid,p)
        ints = [x*s for x,s in zip(p,(COORD,COORD,SLOPE,COORD,SLOPE,COORD))]
        assert all(x.denominator==1 for x in ints)
        records.append(" ".join(map(str,ints+[q])))
    subprocess.run(["./jump"], input="\n".join(records)+"\n", text=True, check=True)
    bound = numerator**2/(2*K_HIGH*Q(CAP,UNIT))
    print("Angular sum in millionths",int(numerator*10**6))
    print("Lower rate in millionths",int(bound*10**6))
    assert bound > Q("1.014909")

if __name__=="__main__":
    verify()

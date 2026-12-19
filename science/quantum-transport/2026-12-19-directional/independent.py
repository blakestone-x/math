"""Independent floating-point diagnostic of the published directional witnesses.
Uses mpmath 1.3.0. It neither replaces the exact certificates nor certifies lines.
Run next to the two input files. No import of their Python programs.
"""
from mpmath import mp
from itertools import combinations
from pathlib import Path
import json

mp.dps = 45
folder = Path(__file__).resolve().parent
prices = [mp.mpf(q)/10**10 for q in (folder/'prices.txt').read_text().split()]
tracks = json.loads((folder/'paths.json').read_text())
power = mp.sqrt(4+mp.pi**2/3)-2
I = power/2
kappa = (power+2)/3
a,b = (mp.mpf('0.5'),0),(mp.one,-2)
u,v = (mp.mpf(2)/3,2*I/3),(mp.mpf(2)/3,-(4+2*I)/3)
rule = list(zip(*mp.gauss_quadrature(32, "legendre")))


def ev(line, energy):
    return energy*line[0]+line[1]


def quad(low, high, f):
    middle = (low+high)/2
    width = (high-low)/2
    return width*sum(w*f(middle+width*t) for t,w in rule)


def true_intervals(E):
    A,B,U,V = (ev(line,E) for line in (a,b,u,v))
    if E < 4:
        return [sorted([A,U]),sorted([B,V])]
    return [sorted([B,U]),sorted([A,V])]


def diagnostic_area():
    nodes = set([mp.mpf(i)/3 for i in range(-36,34)]+list(map(mp.mpf,[-26,-22,-19,-17,-15,-14,-13,12,13,15,18,22])))
    for z in map(mp.mpf,["0.34998","0.35"]):
        nodes.update([-4*z,2-2*z,6+2*z,8+4*z])
    nodes = sorted(nodes)
    idx = 0
    value = mp.zero
    # Original inner strips are given by shrinking either representative endpoint.
    def contribution(E,weights):
        intervals = true_intervals(E)
        result = mp.zero
        for k, (lo,hi) in enumerate(intervals):
            representative = ev(u if k == 0 else v,E)
            assert lo == representative or hi == representative
            low, high = map(mp.mpf,["0.34998","0.35"])
            targets = [2*(E+z)/3 if k==0 else 2*(E-2-z)/3 for z in (low,high)]
            if lo == representative:
                lo = max(targets)
            else:
                hi = min(targets)
            assert lo < hi
            primitive = [2*mp.atan(mp.exp((lo+(hi-lo)*j/6)/2)) for j in range(7)]
            for j in range(6):
                result += mp.sqrt(weights[k*6+j])*(primitive[j+1]-primitive[j])
        return result
    for low,high in zip(nodes,nodes[1:]):
        if high-low < mp.mpf('0.0001'):
            continue
        value += quad(low,high,lambda E:contribution(E,prices[idx:idx+12]))
        idx += 12
    assert idx == len(prices)
    print("Independent unrounded angular sum", value)
    print("Rate using certified line cap", value**2/(2*kappa*mp.mpf('1.0002')))
    assert value > mp.mpf("1.346832")


def diagnostic_route():
    lengths=[]
    for i,track in enumerate(tracks):
        x,y=(a,u) if i==0 else (b,v)
        points = [x]+[tuple(mp.mpf(j)/10**6 for j in row) for row in track]+[y]
        assert all((r[0]-l[0])*(1-2*i)>0 for l,r in zip(points,points[1:]))
        length=mp.zero
        for start,end in zip(points,points[1:]):
            cuts={mp.mpf(j) for j in range(-144,145,4)}
            for (s,h),(q,t) in combinations([a,b,u,v,start,end],2):
                if s!=q:
                    E=(t-h)/(s-q)
                    if abs(E)<144:
                        cuts.add(E)
            cuts=sorted(cuts)
            def density(E):
                p,r=sorted([ev(start,E),ev(end,E)])
                total=mp.zero
                # Intersect the segment with its own original path and both
                # retained pieces, without constructing overlap enclosures.
                left,right=sorted([ev(x,E),ev(y,E)])
                for lo,hi in true_intervals(E):
                    L,R=max(lo,p,left),min(hi,r,right)
                    if L<R:
                        total += 1/(1+mp.exp(L))-1/(1+mp.exp(R))
                return (r-p)*total/2
            B=sum(quad(low,high,density) for low,high in zip(cuts,cuts[1:]))
            length += mp.sqrt(B)
        lengths.append(length)
    print("Independent unrounded path lengths", *lengths)
    print("Unrounded rate estimate",sum(lengths)**2/kappa)
    assert lengths[0]<mp.mpf("0.440757") and lengths[1]<mp.mpf("0.519813")


if __name__ == '__main__':
    print("Power ceiling",power)
    diagnostic_area()
    diagnostic_route()

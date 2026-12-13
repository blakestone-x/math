"""Finite rational probes of cell correction and surgery, not Gaussian asymptotics."""
from fractions import Fraction as Q
from itertools import product
from bisect import bisect_left

def cells():
    checks = 0
    for gamma,p in product((Q(1,7),Q(2,5),Q(3,4)),(Q(1,2),Q(3),Q(7,3))):
        # Harmonic phase drift, with an atom at each left endpoint.
        t=Q(0)
        positions=[]
        sums=[Q(0)]
        for i in range(1,81):
            h=p*(1+Q(1,i))
            for r,w in ((0,Q(1,2)), (Q(1,3),Q(1,6)),(Q(3,4),Q(1,3))):
                positions.append(t+r*h)
                sums.append(sums[-1]+gamma*p*w*h/p)
            t+=h
            assert sums[-1]==gamma*t
        assert t-80*p>4*p
        # Full-cell cancellation and two partial cells, even with endpoint jumps.
        for i,x in enumerate(positions[::5]):
            for y in positions[5*i+1::3]:
                amt=sums[bisect_left(positions,y)]-sums[bisect_left(positions,x)]
                assert abs(amt-gamma*(y-x))<=4*p*gamma
                checks+=1
    return checks

def K(t):
    return (max(Q(0),Q(3,2)-abs(t))+2*max(Q(0),Q(4)-abs(t)))/3

def patches():
    # Deliberately asymmetric deleted measures and two nonzero residual tails.
    steps=ends=0
    for phase,H in product((Q(0),Q(1,4),Q(1,2)),(Q(2),Q(5,2),Q(3))):
        b=[(phase+Q(i,2),Q(5+(i%3),20)) for i in range(-30,31)]
        X=Q(2)
        J=Q(43,8)
        base=sum(w*K(-x) for x,w in b if abs(x)>J)
        h=(H-base)/K(0)
        assert all(sum(w for x,w in b if 0<=x*sg<=X)>=h for sg in (-1,1))
        changed=[(x,w) for x,w in b if abs(x)>J]+[(Q(0),h)]
        probes=sorted({z for x,_ in b+changed for z in (x,x+4,x-4,x+Q(3,2),x-Q(3,2))}|{X,-X})
        def P(meas,t):
            return sum(w*K(x-t) for x,w in meas)
        last=None
        for t in probes:
            q=P(changed,t)
            if abs(t)>=X:
                assert q<=P(b,t)
                ends+=1
            if abs(t)<=X:
                if last is not None:
                    assert q>last if t<=0 else q<last
                last=q
                assert q<=H and ((q==H)==(t==0))
                steps+=1
        assert all(P(changed,sg*X)>h*K(X) for sg in (-1,1))
    return steps,ends

def restore():
    count=0
    for gamma in (Q(1,9),Q(2,5),Q(7,8)):
        for J in range(2,31):
            h=Q(J)*gamma
            # Erase density gamma on [-J,J], insert h at 0.
            delta=2*J*gamma-h
            assert delta>0
            for span in (10,100,10**6):
                height=delta/span
                discrepancy=0
                for change in (-J*gamma,h,-J*gamma,span*height):
                    discrepancy+=change
                    assert abs(discrepancy)<=2*J*gamma
                assert discrepancy==0
                count+=1
    return count

if __name__=="__main__":
    if not __debug__:
        raise RuntimeError("enable assertions")
    print("Half-open drift interval checks:",cells())
    print("Inner extrema / outer dominance at all knots:",patches())
    print("Exact mass restorations:",restore())

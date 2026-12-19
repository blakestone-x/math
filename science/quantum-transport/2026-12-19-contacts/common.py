"""Two concrete common-temperature examples for Section 7 of rational.md.

The current columns are enclosed by exact rational intervals. The checker
uses t selected from a geometric scale search, recorded in the output log.
"""
from fractions import Fraction as F
from heat_intervals import benchmark, box, moments, positive, weights

if not __debug__:
    raise RuntimeError("Use Python without -O.")


def check(beta):
    v = F("1.14455444")
    a = min(abs(beta-1), abs(beta-F(1, 2)))
    k = a+F(1, 2)
    assert a > 0 and (beta > 1 or beta < F(1, 2))
    s = 1 if beta > 1 else -1
    y3 = F(1)
    y4 = (1+a/k)/2
    y2 = epsilon = (1-y4)/8
    y1 = a*y2/(2*k)
    theta = (y2-y1+epsilon*(1-y2))/(1-y4)
    yAB = (y1-(1-epsilon)*y2)/epsilon
    cA = s*(k*y1+a*y2)/2
    cB = s*(a+k*y4)/2
    assert 0 < y1 < y2 < y4 < y3 and yAB < 0
    assert epsilon < theta < F(1,4)

    # Shift to z = E - 2v = -y, so all Fermi logits have positive slope.
    states = [(v,F(1,2)), (v,F(1)), (v+cA,beta), (v+cB,beta)]
    hot, cold = (0,1) if s == 1 else (1,0)
    pairs = [(hot,2), (cold,2), (cold,3), (hot,3), (2,3)]
    particle = [F(s), s*(-1+epsilon), s*(theta-epsilon), -s*theta, s*epsilon]
    means = [y1, y2, y3, y4, yAB]
    widths = [y1/4, y2/4, (1-y4)/4, (1-y4)/4, -yAB/4]
    intervals = []
    result = []
    for pair, amount, y, width in zip(pairs, particle, means, widths):
        if y > 0:
            assert y-width > 0
            for low, high in intervals:
                assert high < y-width or low > y+width
            intervals.append((y-width, y+width))
        else:
            assert y+width < 0
        left = moments(states,pair,-y-width,-y-width/2)
        right = moments(states,pair,-y+width/2,-y+width)
        assert (amount*left[0]).lo > 0 and (amount*right[0]).lo > 0
        # Compute the two controls at unit scale. They scale linearly with t.
        det = left[0]*right[1]-left[1]*right[0]
        l = amount*(right[1]+y*right[0])/det
        r = -amount*(left[1]+y*left[0])/det
        assert l.lo > 0 and r.lo > 0
        result.append((left,right,amount,y,l,r))
    scale = F(1)
    while any(z.hi*scale >= F(9,10) for *_, l, r in result for z in (l,r)):
        scale /= 2

    check_balance = [[F(0),F(0)] for _ in states]
    for pair, (left,right,amount,y,_,_) in zip(pairs,result):
        request = (scale*amount, -y*scale*amount)
        weights(left,right,tuple(map(box,request)))
        for j in (0,1):
            check_balance[pair[0]][j] += request[j]
            check_balance[pair[1]][j] -= request[j]
    assert check_balance[2:] == [[0,0],[0,0]]
    I,Z = check_balance[0]
    assert I == scale*(1-theta)
    assert Z == scale*(theta*y4-y1)

    # Start with the complete favorable direct half-line at this rational v.
    _,L,D = positive(v)
    P = v*(L+I)
    Q = 2*P+3*D+Z
    pstar,qstar = benchmark()
    It,Zt = moments(states,(0,1),1,2)
    fraction = (Q-qstar)/(2*v*It+Zt)
    fraction.inside(0,1)
    output = P-v*fraction*It
    gain = output-pstar
    assert gain.lo > 0
    print("inverse temperature", beta, "scale", scale,
          "trim fraction", fraction.brief(), "gain", gain.brief())


if __name__ == "__main__":
    for beta in [F(1,4),F(2)]:
        check(beta)

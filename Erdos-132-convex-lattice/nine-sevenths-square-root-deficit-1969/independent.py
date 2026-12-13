"""Independent rational margins using a fixed m<=10^-6 for the local wall.
Complements the authors' limiting argument, not a global n threshold.
"""
from fractions import Fraction as F

if __name__=='__main__':
    if not __debug__:raise RuntimeError
    m=F(1,10**6)
    # For any smaller positive actual m, theta<2m. On each pair of
    # edges about a double the direction error from its radial tangent
    # is asin(m/2)<m. The center's chosen normal tilts by at most 2m.
    # At most 6 theta to any needed edge's radial direction.
    assert 2*m-(2*m)**3/6>m and m-m**3/6>m/2
    eps=100*m
    assert 6*(12*m+m+2*m)<eps
    # Scaled coordinates of the nearest wall point vs. the integer
    # row. Upper half-plane and lower off-wall depth estimates.
    half=F(1,2)
    depth=F(86,100)
    assert (half+eps)**2+(depth+eps)**2<1
    assert 2*m<depth
    assert (depth-eps)*(1-F(11,10)**2/2)>2*m
    assert 1-(depth-eps)**2<F(52,100)**2
    assert 2*(1-eps)>2*F(52,100)
    # An apex has scaled depth within 2 eps of sqrt(3)/2.
    assert F(866,1000)**2<F(3,4)<F(867,1000)**2
    assert F(867,1000)+2*eps+F(27,100)<F(115,100)
    # Center height h above its two flanks in shortest units:
    # -m_actual/2 for a double; for an active, h=(R-r*cos(theta))/m_actual
    # <= (m_actual^2 + m_actual^2/2 + theta^2/4)/m_actual.
    # Apex-apex separation is sqrt(1-h^2)-sqrt(3)h.
    # Negative h gives >1 by 1-h²−sqrt(3)h>1, positive h gives (0,1).
    H=F(5,2)*m
    assert H<1 and 1-H**2-2*H>0
    count=0
    # Arbitrarily signed offset of chosen normal within the ambient arc.
    # Grid of hundredths treats all integer endpoints; analytically only
    # the width and the two allowed side margins enter.
    for span in range(111):
        for loc in range(span+1):
            lo=span-101-loc
            hi=101-loc
            if hi<43:lo,hi=-hi,-lo
            assert lo<=20<27<36<43<=hi and hi-lo<=202
            assert F(7,hi-lo)>F(1,29)
            count+=1
    print("Scaled wall / both apex signs / signed tilt positions:",count)
    # Matchstick slack plus contact debit substitution, both unbounded slopes.
    assert 2*500>=4*241 and 3*500>=1+42*29
    assert F(1840+1800-2000,500)+3*2000<6004
    # Sufficient final square-comparison range, not the full theorem threshold.
    assert (4-F(18,7))*9000>=12115
    print("Accounting and eventual square comparison: PASS")

from fractions import Fraction as F

def check():
    a,b,j=F(14,25),F(79,100),F(28,25)
    pi=F(157,50); sqrt3=F(173,100)
    assert sqrt3**2<3
    assert a*a<pi/10 and b*b<pi/5 and j==2*a
    cap=F(106,25)
    assert cap<F(42447,10000)
    budget=2*cap
    # At area >= 1/5, the filled-chamber floors by supported walls.
    assert F(79,50)**2<4*pi/5
    assert j*j<2*pi/5
    assert b*b<pi/5
    extras=[j+F(79,50)-j,j+j-b,j+j-b,j+b-a]
    assert min(extras)==F(27,20)
    def baseline(q):
        return 4*a+(6-q)*b+q*j
    assert baseline(1)+F(27,20)>budget
    assert baseline(5)>budget and j>b
    wsur=F(33,100)
    assert a>=wsur and 2*a-b==wsur
    assert budget-baseline(0)==F(3,2)
    assert 4*wsur<=budget-baseline(0)<5*wsur
    assert (4*a+2*b+4*j)==F(83,10)
    free=budget-baseline(4)
    assert free==F(9,50) and free<wsur
    max_squares=4*a*a+2*b*b+4*j*j+2*j*free+free**2
    assert max_squares==F(39779,5000)
    min_twelve=4*12*sqrt3/10
    assert max_squares<min_twelve and min_twelve==F(1038,125)
    print('Known span cap exceeds the working cap 106/25.')
    print('Strict chamber floors: no wall 28/25, wall noncorner 79/100, corner 14/25.')
    print('Hole floor excess > 27/20; total slack with an interior chamber <= 117/100.')
    print('Extra wall runs cost at least 33/100 each, with baseline 349/50+(33/100)q.')
    print(f'Four interior cells: sum-of-squares upper {max_squares}; twelve triples require > {min_twelve}.')
    print('Rational guards pass. Structural and gradient arguments are analytic.')

if __name__=='__main__':
    if not __debug__: raise RuntimeError('enable assertions')
    check()

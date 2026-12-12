from fractions import Fraction as Q
p=Q('9.8696')
for a,c in [(0,500),(320,4112)]:
    def D(n):return p*p*n**4+a*p*n*n-c
    assert D(1)<0<D(2)
    y=-D(1)*(sum(n*n/D(n) for n in range(3,16,2))+1/(32*(p*p-Q(500,17**4))))
    print(a, c, float(y))
    assert y<Q('0.999')

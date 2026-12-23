from fractions import Fraction
for k in range(2001):
    # Triangle conv((0,0),(0,1),(1/2,1/4)).
    count=sum((3*x+2*y<=2*k and x<=2*y) for x in range(k//2+1) for y in range(k+1)) if k<40 else sum(max(0,(2*k-3*x)//2-(x+1)//2+1) for x in range(k//2+1))
    expect=Fraction(k*k+3*k,4)+(1 if k%4<2 else Fraction(1,2))
    assert count==expect,(k,count,expect)
print("PASS: 2001 exact fixed-triangle lattice counts, k=0,...,2000")

from fractions import Fraction as F
# Scale and end-coincidence checks, then contraction of both credit branches.
D=F(1045,1000)
assert (8+2*F(14142,10000))**2*(D*D-1) > (D*F(22,7))**2
assert D*D-1 < min(F(93,1000),F(52,1000)**2+F(52,1000)*F(1732,1000))
assert F(113,100)*F(17321,10000)+(F(113,100)**2-1)*F(45,1000)<2
ends=0
for t in range(3,16):
    for mask in range(1<<(t-1)):
        e=(mask&1)+(mask>>(t-2))
        b=max(mask.bit_count()-1,0)
        assert 2*b<=2*(t-3)+e
        ends+=1
print("leaf masks",ends)
credits=0
for z in range(2,41):
    for i0 in range(z//2+1):
        for i1 in range(z-1-2*i0):
            for lam in range(z-1-2*i0-i1):
                B=lam//2
                rmax=z-2-2*i0-i1-lam
                # relaxed: ell=0, B_* greatest, E2=i2, fewest pivot or protected savings
                assert 4*i0+2*i1+B<=min(2*z,(z-rmax)+(i0+i1+z+1))
                credits+=1
print("credit triples",credits)

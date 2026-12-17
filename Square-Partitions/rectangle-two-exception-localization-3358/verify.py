from fractions import Fraction as F

def atan_bracket(inv, n):
    # Alternating series for arctan(1/inv). Pair successive partial sums.
    a = sum((F((-1)**j, (2*j+1)*inv**(2*j+1)) for j in range(n)), F())
    b = a+F((-1)**n, (2*n+1)*inv**(2*n+1))
    return min(a,b), max(a,b)

a,b = atan_bracket(5,9)
c,e = atan_bracket(239,4)
pl,ph = 16*a-4*e,16*b-4*c # Machin identity
sl,sh = F(173205080756887,10**14),F(173205080756889,10**14)
assert sl**2 < 3 < sh**2
kl,kh = 4*pl/3-sh,4*ph/3-sl
dl,dh = pl/3+sl/2-F(1,5),ph/3+sh/2-F(1,5)
ml,mh = pl/3-sh/2,ph/3-sl/2
ub = F(26,125)
assert 0 < ml < mh < F(182,1000) < F(4,5)
assert 1 < dl < dh < 2 and dh < 4*kl/5
assert (dh-1)**2 < ub*kl
assert ub < 1/kh and ub < kl/9
assert (dh-1)**2 < kl*F(2,5)
assert dh**2 < 4*kl*F(2,5)
assert 1-ph/6-sh/4 > 0
assert mh*F(4,5)**2 < F(19,100)
assert F(1,8)+F(182,1000)*(F(1,4)+F(1,16)) < F(19,100)
assert F(2,5)-ub > F(19,100) and ub < F(38,100)
assert kh < pl
print("PASS: exact rational enclosures for localization and the end-block gaps")

from fractions import Fraction as F
def add(a,b):
    z=[F(0)]*max(len(a),len(b))
    for i,c in enumerate(a):z[i]+=c
    for i,c in enumerate(b):z[i]+=c
    while len(z)>1 and not z[-1]:z.pop()
    return z
def mul(a,b):
    z=[F(0)]*(len(a)+len(b)-1)
    for i,c in enumerate(a):
      for j,d in enumerate(b):z[i+j]+=c*d
    return z
def scale(a,c):return [F(c)*v for v in a]
def numerator(coeffs):
    powers=list(coeffs)
    den=[F(1)]
    for j in powers:den=mul(den,[F(2**j),-1])
    num=[F(0)]
    for j,v in coeffs.items():
      term=[F(0),v]
      for i in powers:
        if i!=j:term=mul(term,[F(2**i),-1])
      num=add(num,term)
    return num,den
# A(t)=-t(t²−1)(33t^4−30t²+5)/16 = (-33t7+63t5−35t3+5t)/16
r={1:F(5,16),3:F(-35,16),5:F(63,16),7:F(-33,16)}
c={2:F(-1),4:F(10),6:F(-30),8:F(35),10:F(-14)}
nr,dr=numerator(r)
nc,dc=numerator(c)
assert nr==scale([0,-256,1360,59],F(21,8))
# 5 denominator factors in (q−2^j) gives minus relative to (2^j−q).
assert nc==scale([0,-524288,715776,46128,119],-60)
assert -256<0<59+1360-256
assert -524288<0<119+46128+715776-524288
print("R3 and C2 exceptional harmonic rational identities and root-sign tests: PASS")

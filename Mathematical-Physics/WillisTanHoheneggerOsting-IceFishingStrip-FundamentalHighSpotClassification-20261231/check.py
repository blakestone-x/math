from fractions import Fraction as F

def log_moment(m):
    # integral x^(2m-1) log((1+x)/(1-x)) dx
    return sum(F(1, m*(2*j+1)) for j in range(m))

def kernel(a,b):
    # pi times integral x^(2a-1) K_-(y^(2b-1))(x) dx
    return (log_moment(a)-log_moment(a+b))/ (2*b) + sum(
        F(1,b*(2*b-1-2*j)*(2*a+2*j+1)) for j in range(b))

assert kernel(1,1)==F(1,2)
checks=0
for a in range(1,21):
    for b in range(1,21):
        assert kernel(a,b)==kernel(b,a)
        checks+=1
p={1:F(1),2:F(-1,3)}
mass=sum(v*w/F(2*a+2*b-1) for a,v in p.items() for b,w in p.items())
energy=sum(v*w*(2*a-1)*(2*b-1)/F(2*a+2*b-3) for a,v in p.items() for b,w in p.items())
k=sum(v*w*kernel(a,b)for a,v in p.items()for b,w in p.items())
assert (mass,energy,k)==(F(68,315),F(8,15),F(1,3))
log2_lo=sum(F(2,3**(2*j+1)*(2*j+1)) for j in range(5))
log2_hi=log2_lo+F(2,3**11*11)*F(9,8)
assert F(68,105)*(F(8,3)-2*log2_lo)<1
assert (F(8,5)+F(68,105)*12)*(F(8,3)-2*log2_lo)<12
assert F(68,105)*2*log2_hi<1
# pi > 3 gives 5-pi^2/3 < 2 < 9/4.
assert 5-F(3**2,3)<F(9,4)
print(f'PASS: {checks} exact rational kernel symmetry identities; odd trials; even-sector bound; transition confinement.')

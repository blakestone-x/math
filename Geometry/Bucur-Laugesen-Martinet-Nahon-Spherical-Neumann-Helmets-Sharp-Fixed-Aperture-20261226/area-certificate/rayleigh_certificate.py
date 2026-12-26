from fractions import Fraction as F
xl, xu = F(9*333,80*106), F(9*355,80*113)
assert xl-xl**3/6 > F(346,1000)
assert xu-xu**3/6+xu**5/120 < F(347,1000)
N = [F(26,25),0,F(22,25),F(-4,5),F(4,25)]
D = [1,F(-2,5),F(-24,25),F(2,5),F(-1,25)]
def integral(p,c):
    return sum(F(a,k+1)*(1-c**(k+1)) for k,a in enumerate(p))
U, L = integral(N,F(-347,1000)), integral(D,F(-346,1000))
assert U == F(48172813092572757,31250000000000000)
assert L == F(3621935084601657,3906250000000000)
assert 1600*L-961*U == F(66695700938790123,31250000000000000)
assert U/L < F(1600,961)
print("PASS: exact aperture Rayleigh bound")

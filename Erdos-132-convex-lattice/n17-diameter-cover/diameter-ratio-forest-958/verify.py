from fractions import Fraction as Q
def cubic(x):
    return 16*x**3 - 16*x**2 + x + 1
left, right = Q(1196557, 10**6), Q(1196558, 10**6)
assert cubic(1/right) < 0 < cubic(1/left)
assert Q(275,81) > Q(121,36)
assert right < Q(6,5)
print('1.196557 < 1/a_* < 1.196558; 1/a_* < 6/5')

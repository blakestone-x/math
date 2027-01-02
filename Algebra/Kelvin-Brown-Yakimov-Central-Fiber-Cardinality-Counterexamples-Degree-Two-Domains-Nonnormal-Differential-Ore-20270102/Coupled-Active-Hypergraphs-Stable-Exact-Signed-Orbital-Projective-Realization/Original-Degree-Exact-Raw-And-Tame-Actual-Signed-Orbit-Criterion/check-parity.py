"""Exact finite parity and doubled signed-table diagnostic.
This verifies the arithmetic obstruction, not the actual-order descent theorem.
"""
from itertools import product
from fractions import Fraction
O=list(product(range(2),repeat=2))
def diffs(o):
    a,b=o
    return a,b,a^b
assert all(sum(diffs(o))%2==0 for o in O)
assert sum((1,1,1))%2==1
lift={o:Fraction(1,2) for o in O}
for i in range(3):
    assert [sum(lift[o] for o in O if diffs(o)[i]==bit) for bit in range(2)]==[1,1]
    assert [sum(2*lift[o] for o in O if diffs(o)[i]==bit) for bit in range(2)]==[2,2]
assert all((2*x).denominator==1 for x in lift.values())
print("PASS four orbit parity rows, three uniform marginals, exact doubling.")

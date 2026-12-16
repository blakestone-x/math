from fractions import Fraction as Q

# Elementary rational guards for fit and comparison in the normalized theorem.
pi_low, pi_high = Q(314159, 100000), Q(314160, 100000)
root_low, root_high = Q(1732, 1000), Q(1733, 1000)
assert root_low**2 < 3 < root_high**2
k2_low = 4*pi_low/3 - root_high
k2_high = 4*pi_high/3 - root_low
assert k2_low > 2
assert k2_high < pi_low
assert root_high/k2_low < 1
assert Q(141, 100) < 2
print("5 rational guards passed; proof is analytical")

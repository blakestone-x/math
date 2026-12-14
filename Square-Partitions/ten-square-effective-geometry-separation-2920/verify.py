"""Exact non-geometric arithmetic controls for the effective separation proof."""
from fractions import Fraction as F

tiles, edges_per_tile = 4, 25
edge_pieces = tiles*edges_per_tile
features_per_piece = 4
features = edge_pieces*features_per_piece
annuli = features+1
crossings = 2*edge_pieces
R0=delta=F(1,10**4)
epsilon=R0*delta**annuli
assert epsilon==F(1,10**1608)
assert epsilon/2>F(1,10**1609)
assert F(1,11)>epsilon and 2*F(3,11)>epsilon

pi_hi=F(22,7)
assert pi_hi*R0**2 < F(39,200000)  # Strict universal chamber mass floor .000195.
assert pi_hi*R0**2 < F(9,5000)    # One-sided mass tube .0018.
assert F(7,5)**2<2
chord=F(169,200)
assert F(17,16)-F(7,20)<chord**2
save=2-(F(1,4)+2*chord)
old_debit=crossings*delta
penalty=F("14.6")*pi_hi*R0
assert save==F(".06") and old_debit==F(".02") and penalty < F(".005")
assert save-old_debit-penalty > F(".035")
print("reflected pieces, radial features, annuli, boundary crossing cap =",edge_pieces,features,annuli,crossings)
print("separation scale 10^-1608; uniform true-edge floor 10^-1609")
print("replacement saving > .06 R; radial loss <= .02 R; penalty < .005 R")
print("all cells inside a test disk would violate the exact chamber mass floor")

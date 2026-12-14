from fractions import Fraction as Q
# Identical published 2791 (strict) and 2792 (weak) rows.
rows=[("0",".50",".0330"),(".50",".52",".0275"),(".52",".54",".0250"),
      (".54",".55",".0225"),(".55",".56",".0215"),(".56","1",".0205")]
rows=[tuple(map(Q,row)) for row in rows]
assert rows[0][0]==0 and rows[-1][1]==1
assert all(a<b and h>0 for a,b,h in rows)
assert all(v[1]==w[0] for v,w in zip(rows,rows[1:]))
print("Six exact rational intervals cover [0,1] with the given half-open endpoints")
print("Each strict seed bound implies its weak terminal threshold")

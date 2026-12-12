#!/usr/bin/env python3
from fractions import Fraction as Q
import json
squares={i*i for i in range(1,9)}
positive=[]
for a in range(1,9):
 for b in range(1,9):
  x=Q(a*a-b*b+81,18)
  y2=a*a-x*x
  if y2<=0: continue
  d1sq=a*a-2*x+1
  assert d1sq not in squares, (a,b,x,y2,d1sq)
  positive.append({'a':a,'b':b,'x':str(x),'y_squared':str(y2),'distance_to_1_squared':str(d1sq)})
assert len(positive)==28
# Independent integer version of the same obstruction.
valid=[]
for a in range(1,9):
 for b in range(1,9):
  X=a*a-b*b+81
  if 324*a*a<=X*X: continue
  assert all(9*c*c!=8*a*a+b*b-72 for c in range(1,9)), (a,b)
  valid.append((a,b))
assert valid==[(r['a'],r['b']) for r in positive]
assert {3,7,11}.isdisjoint({1,5,9})
print(json.dumps({'endpoint_pairs':64,'positive_intersections_up_to_axis_reflection':28,'allowed_distance_to_1':0,'independent_integer_replay':'PASS','cases':positive},indent=2))

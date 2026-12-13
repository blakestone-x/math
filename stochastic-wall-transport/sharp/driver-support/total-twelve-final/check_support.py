#!/usr/bin/env python3
"""Exact support premises for the final rank-six projection argument."""

P=((0,4,4),)
Q=((0,21,45),)
D=((1,-4,-4),(1,4,4))
A=((11,-16,8),(11,-8,16),(11,8,-16),(11,16,-8))
B=((1,-45,-21),(1,-21,-45),(1,21,45),(1,45,21))

def neg(p):return tuple(-x for x in p)
def sub(p,q):return tuple(x-y for x,y in zip(p,q))
def add(p,q):return tuple(x+y for x,y in zip(p,q))
def scale(c,p):return tuple(c*x for x in p)
def line(p):return p if next(x for x in p if x)>0 else neg(p)
def delta(S):
  T=S+tuple(neg(p) for p in S)
  return frozenset(line(sub(p,q)) for p in T for q in T if p!=q)
def norm2(p):return sum(x*x for x in p)

def projection_frequencies(single, foreign):
  # Products with the single plane initially have frequencies foreign +/- p.
  p=single[0];out=set()
  for q in foreign:
    for s in (p,neg(p)):
      u=sub(q,s)
      out.add((u,norm2(u),sum(x*y for x,y in zip(p,u))))
  return out

def real_scalar_shift_support(single, foreign):
  """Possible shifts in a real scalar factor alpha of g=i alpha z^p.

  Reality forces both u and -u.  Since multiplication by z^p translates
  Fourier coefficients injectively, both p+u and p-u must occur in the
  signed foreign support; there is no cancellation between coefficients.
  """
  p=single[0]
  signed=set(foreign)|{neg(q) for q in foreign}
  return frozenset(sub(q,p) for q in signed if sub(p,sub(q,p)) in signed)

def main():
  shells={name:norm2(S[0]) for name,S in
          [('P',P),('Q',Q),('D',D),('A',A),('B',B)]}
  assert shells=={'P':32,'Q':2466,'D':33,'A':441,'B':2467}
  # The four nonzero harmonic lines in |F_D|^2 are distinct.  Its constant
  # norm equations therefore force the cosine/sine coefficient vectors for
  # its two pairs to be four nonzero mutually orthogonal vectors.
  p,q=D
  D_harmonics={line(scale(2,p)),line(scale(2,q)),line(add(p,q)),line(sub(p,q))}
  assert len(D_harmonics)==4
  K={name:delta(S) for name,S in [('P',P),('Q',Q),('D',D),('A',A),('B',B)]}
  # These absent collisions force fixed coefficient-space orthogonality.
  for x,y in (('P','Q'),('Q','D'),('Q','A'),('P','B')):
    assert K[x].isdisjoint(K[y])
  # These present collisions explain why the earlier direct-sum proof stops.
  assert K['D']&K['A'] and K['D']&K['B'] and K['A']&K['B']
  # Single-plane projection lemma gives shell differences exactly.
  assert shells['D']-shells['P']==1
  assert shells['A']-shells['P']==409
  assert shells['B']-shells['Q']==1
  # Directly check the surviving orthogonal shifts u: p.u=0 and |u|^2=s-t.
  for target,S,expected in (('D',D,1),('A',A,409),('B',B,1)):
    single=P if target in ('D','A') else Q
    shifts=projection_frequencies(single,S)
    admissible={(u,n) for u,n,dot in shifts if dot==0}
    assert admissible and {n for _,n in admissible}=={expected}
    exact=real_scalar_shift_support(single,S)
    assert exact and {norm2(u) for u in exact}=={expected}
    assert all(sum(x*y for x,y in zip(single[0],u))==0 for u in exact)
    print('REAL_SCALAR_SHIFT_SUPPORT',target,sorted(exact))
  print('SHELLS',shells)
  print('D_INTERNAL_HARMONIC_LINES',sorted(D_harmonics))
  print('FORCED_ORTHOGONALITY P-Q Q-D Q-A P-B')
  print('PROJECTION_SHELLS d=1 a=409 b=1')
  print('FIXED_COMPLEMENT_DIMENSION 2')

if __name__=='__main__':main()

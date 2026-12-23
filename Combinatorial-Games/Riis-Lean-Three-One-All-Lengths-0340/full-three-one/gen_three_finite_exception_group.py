import importlib.util
from fractions import Fraction as F
from bisect import bisect_left
sp=importlib.util.spec_from_file_location('m','../publication-batch-0043/work/riis-one-sixteenth-three-one-checker-games-0045.py')
m=importlib.util.module_from_spec(sp);sp.loader.exec_module(m)
orig=m.profiles
m.profiles=lambda n: [(0,-1,-1),(0,0,-1),(0,0,0)] if n==3 else orig(n)+([( (n-3)//4,(n-3)//2,-1)] if (n-3)%4==0 else [])
def shp(P):
 t,s,r=P
 return '⟨'+str(t)+','+('none' if s<0 else 'some '+str(s))+','+('none' if r<0 else 'some '+str(r))+'⟩'
pre='import RiisFiniteExceptFormal\nopen RiisFiniteProfile RiisFiniteVerifier RiisFiniteExceptions RiisUnequal RiisProfile RiisP16Normalization\nnamespace RiisThreeFinite\nset_option maxRecDepth 100000\nset_option maxHeartbeats 4000000\n'
for lo,hi,name in [(63,79,'RiisThreeFiniteGroup1')]:
 out=[pre]
 for n in range(lo,hi+1):
  r=m.ranks(n);ks=[x[0] for x in r];u=F(15**(n-3),16**n);tau=52*n*n*u*u
  swaps=[];used=set()
  for j,R in enumerate(ks):
   for k in range(bisect_left(ks,(1-tau)*R,0,j),j):
    assert j==k+1 and k not in used and j not in used
    used|={k,j};swaps.append('('+shp(r[k][1:])+','+shp(r[j][1:])+')')
  out.append(f'def rows{n} : List Shape := ['+','.join(shp(x[1:]) for x in reversed(r))+']')
  out.append(f'def swaps{n} : List (Shape×Shape) := ['+','.join(swaps)+']')
  out.append(f'theorem check{n} : verifyFiniteExcept {n} {n} 3 rows{n} [] swaps{n}=true := by decide')
  out.append(f'theorem noTriangle{n} (a b c : Bits) (HA : ones a {n}=3) (HB : ones b {n}=3) (HC : ones c {n}=3) : ¬ (1/2 < W p {n} {n} a b ∧ 1/2 < W p {n} {n} b c ∧ 1/2 < W p {n} {n} c a) := finite_no_triangle_except {n} {n} 3 rows{n} [] swaps{n} (by omega) (Or.inr rfl) check{n} a b c HA HB HC')
  out.append(f'#print axioms noTriangle{n}')
 open(name+'.lean','w').write('\n'.join(out)+'\nend RiisThreeFinite\n')

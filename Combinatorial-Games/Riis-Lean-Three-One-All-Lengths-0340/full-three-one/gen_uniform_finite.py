from fractions import Fraction
def rows(o,M,N):
 z=M-o; d=15**z;D=15**(N-o);L=16**N
 def B(j):return 16**j*15**(z-j)
 def row(t,s):
  p=16*(B(t)-d)+(16*B(s) if s>=0 else 0)
  j=240*d+16*(t-15)*B(t)+(16*(s+1)*B(s) if s>=0 else 0)
  return (p,j,t,s)
 r=[row(t,-1) for t in range(z//2+1)]
 for t in range(z//2+1):
  for s in range(2*t,((z+t)//2 if o==2 else z//2)+1):
   r.append(row(t,s))
 r.sort()
 for a,b in zip(r,r[1:]):
  assert a[0]>=0 and a[0]<b[0]
  assert 52*N*N*D*D*b[0] < (L-N*D)*L*(b[0]-a[0])-D*L*max(0,a[1]-b[1]), (N,M,o,a,b)
 return r
for o,M,N in [(2,140,120),(2,236,130),(3,191,80)]:
 r=rows(o,M,N)
 pre=f'import RiisUniformFiniteCheckFormal\nopen RiisFiniteProfile RiisUniformFiniteCheck\nnamespace RiisUniformExamples\nset_option maxRecDepth 100000\nset_option maxHeartbeats 4000000\n'
 name=f'rows{o}_{N}_{M}'
 out=pre+f'def {name} : List Shape := ['+','.join(f'⟨{a[2]},'+('none' if a[3]<0 else f'some {a[3]}')+',none⟩' for a in r)+']\n'
 out+=f'theorem check{o}_{N}_{M} : verify {N} {M} {o} {name}=true := by decide\n#print axioms check{o}_{N}_{M}\nend RiisUniformExamples\n'
 open(f'RiisUniformExamples{o}_{N}_{M}.lean','w').write(out)
 print(o,N,M,len(r),'exact integer checks passed')

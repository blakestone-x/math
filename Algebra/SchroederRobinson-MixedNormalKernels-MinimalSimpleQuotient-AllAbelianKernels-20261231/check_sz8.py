from itertools import product
# Class blocks: identity, order 2, two order 4, order 5,
# three order 7, three order 13. Sums from actual ctoatres.tbl
# lines 2747--2782: sum complete nontrivial roots is -1,
# opposite i values cancel. Galois partners have same block sums.
base=[(1,1,2,1,3,3),(14,-2,0,-1,0,3),(35,3,-2,0,0,1),
      (64,0,0,-1,3,-3),(65,1,2,0,-1,0),(91,-5,-2,1,0,0)]
projective=[(40,0,0,0,1,3),(56,0,0,1,0,-1),(64,0,0,-1,3,-3),(104,0,0,-1,-3,0)]
# Full Galois multiplicities: source base 1+2+3+1+3+1=11, projective 3+3+1+1=8.
base=[r for r,m in zip(base,[1,2,3,1,3,1]) for _ in range(m)]
projective=[r for r,m in zip(projective,[3,3,1,1]) for _ in range(m)]
for center in (2,4):
 counts=[]
 for p2,p5,p7,p13 in product((0,1),repeat=4):
  # if 2 absent only unique odd lifts; otherwise all lifts.
  fac=center if p2 else 1
  vals=[fac*(r[0]+p5*r[3]+p7*r[4]+p13*r[5])+p2*(r[1]+r[2]) for r in base]
  vals += [0 if p2 else r[0]+p5*r[3]+p7*r[4]+p13*r[5] for r in projective]*(center-1)
  assert len(vals)==(19 if center==2 else 35)
  assert min(vals)>=0
  counts.append((p2,p5,p7,p13,min(vals),vals.count(0)))
 print('center',center,'rows',len(vals),'prime sets',len(counts),'min',min(x[-2] for x in counts),'zero count',sum(x[-1] for x in counts))
 print(counts)

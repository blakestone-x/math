from itertools import product
# Aggregated ordinary rows from CTblLib1.3.11 ctoline4.tbl MOT L3(3),
# columns identity, 2-only, 3-only, mixed6, 13; Galois partners sum exactly.
ordrows=[(1,4,2,1,4),(12,4,3,1,-4),(13,-4,5,0,0),*[(16,0,-1,0,-1)]*4,
 (26,4,-2,-1,0),*[(26,-2,-2,1,0)]*2,(27,0,0,0,4),(39,0,3,-1,0)]
def sel(i,cols):return tuple(ordrows[i-1][j] for j in cols)
def dot(a,rows):return tuple(sum(x*y for x,y in zip(a,col)) for col in zip(*rows))
# MBT mod 2: basicset [1,2,8], inverse is identity, four defect-zero rows.
r2=[sel(i,[0,2,4]) for i in [1,2,8,4,5,6,7]]
# MBT mod3 exact 8x8 inverse on basicset [1,2,3,4,5,6,7,9].
inv=[[1,0,0,0,0,0,0,0],[0,1,1,0,-1,-1,-1,1],[0,0,1,0,1,0,0,-1],[0,0,0,0,1,0,1,-1],
 [0,1,0,0,-1,0,-1,1],[0,-1,-1,0,0,1,1,0],[-1,0,0,1,0,0,0,0],[-1,0,0,0,1,0,0,0]]
r3=[dot(a,[sel(i,[0,1,4]) for i in [1,2,3,4,5,6,7,9]]) for a in inv]+[sel(11,[0,1,4])]
# MBT mod13 defect-one tree: edges yield chi1, chi2-chi1, chi4.
cols=[0,1,2,3]
r13=[sel(1,cols),dot([-1,1],[sel(1,cols),sel(2,cols)]),sel(4,cols)]+[sel(i,cols) for i in [3,8,9,10,12]]
assert tuple(x+y for x,y in zip(r13[1],r13[2]))==sel(11,cols)
for r,rows in [(2,r2),(3,r3),(13,r13)]:
    sums=[row[0]+a*row[1]+b*row[2]+(a*b*row[3] if r==13 else 0) for row in rows for a,b in product([0,1],repeat=2)]
    assert min(sums)>=0
    print(r, rows, 'tests', len(sums), 'min', min(sums))

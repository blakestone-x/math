"""Certified limiting cell for exponentially many equilibria at degree two."""
import contextlib
import io
with contextlib.redirect_stdout(io.StringIO()):
    import binary as b
from binary import C,Q,mat
p=Q(49,5000)
b.alpha,b.delta,b.gap=Q(2),Q(-2),Q(10)
b.T=mat(4,lambda i,j:int(i==j))
for i in (1,2):
    b.T[i][i]=C(1-p)
    b.T[i][3-i]=C(p)
b.terms=[]
for j in (0,1):
    R=mat(4,lambda i,k:0)
    i,k=3*j,j+1
    R[i][i]=R[k][k]=C(0,Q(-1,2))
    R[i][k]=R[k][i]=C(0,Q(1,2))
    b.terms.append((C(j*10,-1),R))

b.check([89067082563592,5861964490092,-66233690447879,5642594289652],
        [-70000,-50000,-30000,-1000,-30],-362,-361)
b.check([79049804011582,4189546078311,-57131554523764,4031767794137],
        [-60000,-40000,-25000,0,30],-422,-421)
b.check([36949164476664,868510135388,-17356642492729,853342802582],
        [-30000,-22000,-10000,-1000,-4],-715,-714)

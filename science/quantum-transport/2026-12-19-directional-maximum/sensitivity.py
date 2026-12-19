"""Local derivatives of the two global power frontiers in the heat budget."""
from pathlib import Path
import sys
if not __debug__:raise RuntimeError("Assertions required")
root=Path(__file__).resolve().parents[1]
directed=root/'2026-12-19-directional-heat'
sys.path.insert(0,str(directed))
from verify import assignment
from certify import data,value,box,pm,eye,norm,matmul,approximate_inv,S,ceil,I,Q0,matvec

def solve(X,rad,oracle):
    n=len(X)
    Z=[x+pm(rad) for x in X]
    # Enclose the actual root once more by interval Newton,
    # using the stationarity and certified initial boxes.
    _,g,h=oracle(X)
    M=approximate_inv(h)
    H=oracle(Z)[2]
    err=[[x-y for x,y in zip(col,row)] for row,col in zip(matmul(M,H),eye(n))]
    Z=[x-a+b for x,a,b in zip(X,matvec(M,g),matvec(err,[pm(rad)]*n))]
    P,_,H=oracle(Z)
    # Residual for the full stationary equations. Column 9 is the heat price.
    M=approximate_inv(H)
    e=norm([[x-y for x,y in zip(row,col)] for row,col in zip(matmul(M,H),eye(n))])
    assert 0<=e<S//100
    r=ceil(e*max(abs(row[9]).h for row in M),S-e)
    y=[-row[9]+I(-r,r) for row in M]
    return [P,Z[9],y[9],y[0]]

rec=solve(data()[0],'1e-19',value)
dr=solve([box(x) for x in (directed/'stationary.txt').read_text().split()],'1e-22',assignment)
for name,a in zip(('power','first derivative','second derivative','bias derivative'),zip(rec,dr)):
    u,v=a
    print(name,'reciprocal',u,'directional',v,'difference',v-u)
print('reference heat',Q0)
print('relative gain derivative',(dr[1]*rec[0]-rec[1]*dr[0])/rec[0]**2)
for row,expected in [(rec,("0.37038077406153","0.05937024008830","-0.29840056571127","-1.08662149296451")),
                     (dr,("0.37428424456118","0.06712767460491","-0.27357511272084","-0.98845259967217"))]:
    assert all(abs(x-box(v)).h<box("1e-14").l for x,v in zip(row,expected))
(dr[2]-rec[2]).bracket(".02482545299042",".02482545299045")
((dr[1]*rec[0]-rec[1]*dr[0])/rec[0]**2).bracket(".01925512241496",".01925512241498")
print("Derivative intervals and signs passed.")

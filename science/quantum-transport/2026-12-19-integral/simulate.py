"""Synthetic calibrated powers for a seven-factor witness. Diagnostics only."""
from readout import screen,names,HEADER
from witness import SET
from weights import *
from scipy.special import roots_legendre
import numpy as np
import csv
def simulate(order):
    t,p=roots_legendre(order)
    a=np.array([i for i,_,_,_ in CELLS])/M
    d=F('.0005')
    x=a[:,None]+(1+t[None,:])/(2*N)-float(d)
    r,z=SET[7]
    r=r/1000
    y=(x-.65)*(x-10)/((x-.65)**2/r+r*(x-10)**2)
    A=np.ones_like(x);B=A.copy()
    for c in z:
        A*=y+c/M;B*=y-c/M
    P=(A*A/(A*A+B*B))@(p/2)
    k=np.array([k for a,b,k,w in CELLS])
    P=.99995*np.where(k,1-P,P)
    w=np.array([[*u,mixed(u)] for a,b,k,u in CELLS],float)
    out={}
    for j,name in enumerate(names):
        for i,port in enumerate('BC'):
            for active in (0,1):
                weight=w[:,j,i]*(k==active)
                out[name,port,'HA'[i^active]]=weight@P/weight.sum()
    return out
if __name__=='__main__':
    values=simulate(64)
    check=simulate(100)
    assert max(abs(values[i]-check[i]) for i in values)<1e-10
    for mode in ('single','three'):
        file=Path(__file__).with_name("synthetic_"+mode+".csv")
        rows=[HEADER]
        for key,value in values.items():
            if (key[0]=='single')==(mode=='single'):
                rows.append([*key,"%.10f"%value,'.00047' if mode=='single' else '.001'])
        assert screen(rows)
        with file.open('w',newline='') as f:csv.writer(f,lineterminator='\n').writerows(rows)
        for r in rows[1:]:r[-1]='.003'
        assert screen(rows) is None

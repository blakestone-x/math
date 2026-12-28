"""Test every tile by certified polarization. Run without Python optimization."""
from ctypes import CDLL, c_int
from pathlib import Path
from tempfile import TemporaryDirectory
from subprocess import run
from fractions import Fraction as F
import os
for key in ('OPENBLAS_NUM_THREADS','OMP_NUM_THREADS','MKL_NUM_THREADS'):
    os.environ[key]='1'
import numpy as np
from generate import mesh

def library(tmp):
    src=Path(__file__).resolve().with_name('integrate.cpp')
    so=Path(tmp,'exact.so')
    run(['g++','-std=c++17','-fPIC','-shared','-O3','-ftrapv',str(src),'-o',str(so)],check=True)
    fun=CDLL(str(so)).verify
    fun.restype=None
    ptr=lambda dt:np.ctypeslib.ndpointer(dtype=dt,ndim=1,flags='C_CONTIGUOUS')
    fun.argtypes=[c_int]*3+[ptr(np.int32)]*2+[c_int]*6+[ptr(np.int64)]*3
    return fun

def grid(p,n,add):
    return np.array(sorted({0,n}|set(range(1,n,2))|set(add)|
                            (set(range(0,33)) if p==2 and n==256 else
                             set(range(112,129)) if p==2 else set())),dtype=np.int32)

def batches(fun,p,h,after,tiles):
    x=grid(p,256,[24,32])
    y=grid(p,128,[8,80,104,112])
    nx,ny=len(x)-1,len(y)-1
    R=.012 if not h else .015
    calc,(u0,w0)=mesh(x/8,y/8,p,after,h,R)
    result=[]
    for i in range(0,len(tiles),32):
        batch=tiles[i:i+32]
        patches=[[a/8,(a+s)/8,b/8,(b+s)/8] for a,b,s in batch]
        u,w=calc(patches)
        for j,(a,b,s) in enumerate(batch):
            assert s in (1,2)
            if after:t=-110 if not h else -120
            elif p==1:t=52
            elif a==29:t=78
            else:t=125 if not h else 135
            def trial(field):
                assert np.max(np.abs(field))<1000
                coeff=np.ascontiguousarray(np.rint(field*2**19),dtype=np.int64)
                assert coeff.shape==((nx*p+1)*(ny*p+1),)
                return coeff
            A=trial(u0[:,0]-t*u[:,j])
            B=trial(w0[:,0]+t*w[:,j])
            out=np.zeros(2,dtype=np.int64)
            fun(p,nx,ny,x,y,int(after),h,a,b,s,t,A,B,out)
            result.append((a,b,s,t,int(out[0]),int(out[1])))
    return result

def bound(row,r):
    a,b,s,t,c,d=row
    return (c+r*d)/(4000000*t)

def cover(fun,h):
    before=[(a,b,2) for a in range(1,256,4) for b in range(1,128,4)]
    modified=batches(fun,2,h,True,[(0,127,1)])
    limit=F(12 if not h else 15,1000)
    rows=batches(fun,1,h,False,before)
    target=F(348 if not h else 543,100)
    redo=[row[:3] for row in rows if bound(row,limit)>target]
    fine=batches(fun,2,h,False,redo)
    final={r[:3]:r for r in rows}
    for r in fine:final[r[:3]]=r
    assert set(final)==set(before) and len(final)==2048
    assert all(x[3]>0 for x in final.values()) and modified[0][3]<0
    print('Fixed bottom' if not h else 'Bottom exchange 10')
    print(len(final),'tile bounds and one modified surface average')
    print('Cap (thousandths), old peak below, new window above, gain % above, difference K above')
    claims=([(5,1105,191),(7,845,148),(10,403,73),(12,87,16)] if not h else
            [(5,822,225),(7,666,184),(10,438,122),(12,289,82),(15,71,20)])
    for cap,gain,temp in claims:
        r=F(cap,1000)
        hi=max(bound(x,r) for x in final.values())+F(96,1000)
        lo=bound(modified[0],r)
        assert lo>hi*(1+F(gain,10000)) and 5*(lo-hi)>F(temp,100)
        print(cap,(int(hi*1000)+1)/1000,int(lo*1000)/1000,gain/100,temp/100,flush=True)
    return final,modified

if __name__=='__main__':
    if not __debug__:raise RuntimeError('Enable assertions')
    with TemporaryDirectory() as tmp:
        fn=library(tmp)
        for h in [0,10]:cover(fn,h)

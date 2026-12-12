import numpy as np,sys
from scipy.interpolate import CubicSpline
B=int(sys.argv[1]); n=int(sys.argv[2]); shrink=float(sys.argv[3])
x,y=np.loadtxt(str(B)+'.dat').T
grid=np.round(np.expm1(np.linspace(0,np.log1p(y[0]),n+1))*.5/y[0]*10**10)
x0=(grid[1:]+grid[:-1])/2e10
G=np.exp(CubicSpline(np.log(x+1/y[0]),np.log(y))(np.log(x0+1/y[0])))
np.savetxt(str(B)+'.txt',np.array([np.diff(grid),G*shrink*1e6]).T,fmt='%.0f')

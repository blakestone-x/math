"""Export a simulated period as CSV, plus a TikZ plot for brief.tex."""
import csv
import numpy as np
from orbit import sol, T, s, current, m, t
ph=sol.t/T
assert np.max(abs(np.diff(ph)-1/1024))<1.e-12
assert np.max(abs(sol.y[:2,0]-sol.y[:2,-1]))<1.e-9
with open('period.csv','w',newline='') as f:
    w=csv.writer(f,lineterminator='\n')
    w.writerow(['phase','time','mu_A','mu_B','T_A','T_B','I_left'])
    w.writerows(zip(ph,sol.t/s,-m,m,t,t,current))
def curve(x,y,col):
    points=['(%.5f,%.5f)'%(a,b) for a,b in zip(x[::8],y[::8])]
    return '\\draw[%s,line width=1.2pt] plot coordinates {'%col+' '.join(points)+'};\n'
with open('curves.tex','w') as f:
    f.write(curve(ph,1.e6*abs(current)-65,'sea'))
    f.write(curve(ph,1000*(t-1),'ember'))
average=np.mean(abs(current[:-1]))
print("sample mean magnitude %.11f, peak-to-peak %.11f, ratio %.6f"%
      (average,np.ptp(current),np.ptp(current)/average))

import inspect
from input import *
exec(inspect.getsource(profilecaps).replace("return (17-n)*max(map(len,profiles),default=0)","return max(map(len,profiles),default=0), sum(len(p)==2 for p in profiles)"))
H={}
for u in solve(4):
 C,t=profilecaps(u);assert C==2
 z=H.setdefault(t,[0,0,0]);z[0]+=1;z[1]+=masks(u,6);z[2]+=masks(u,12-min(t,6))
print(sorted(H.items()))
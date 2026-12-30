import sympy as S
w,x,y,z,s,v,r,u,t,a,k,b=S.symbols('w x y z sA vA rA uA sB vB rB uB')
N=w*w+x*x+y*y+z*z
R=S.Matrix([[N-2*(y*y+z*z),2*(x*y-w*z),2*(x*z+w*y)],[2*(x*y+w*z),N-2*(x*x+z*z),2*(y*z-w*x)],[2*(x*z-w*y),2*(y*z+w*x),N-2*(x*x+y*y)]])/N
d=(1-v*u)/2
m=(1-s*k*R[0,0]+v*b*R[2,2])/2
ar=(s*b*R[0,2]-v*k*R[2,0])/2
mo=(1+u*b*R[2,2])/2
orr=-u*k*R[2,0]/2;oc=r*b*R[1,2]/2;orc=-r*k*R[1,0]/2
T=lambda ss,oo:2*d*(ss+oo)-d*d-(ss-oo)**2
# expand four row triangles separately, no use of claimed variance expression
direct=sum(S.cancel(N*N*T(m+i*ar,mo+i*orr+j*oc+i*j*orc)) for i in [-1,1] for j in [-1,1])/4
S0=(1-s*k+v*b)/2;O0=(1+u*b)/2
BS=d+O0-S0;BO=d+S0-O0
ax=-v*b;ay=s*k-v*b;az=s*k;c=u*b
P=s*b-k*(v-u);Q=s*b+k*(v-u);p2=(r*b)**2;r2=(r*k)**2
Lx=2*(BS*ax-BO*c);Ly=2*(BS*ay-BO*c);Lz=2*BS*az
C=[Lx-(ax+c)**2,Ly-(ay+c)**2,Lz-az**2,Lx+Ly-2*(ax+c)*(ay+c)-r2,Lx+Lz-2*(ax+c)*az-P*P,Ly+Lz-2*(ay+c)*az-p2,Lx-p2,Ly-Q*Q,Lz-r2,-2*(P*Q-p2+r2)]
mon=[x**4,y**4,z**4,x*x*y*y,x*x*z*z,y*y*z*z,x*x*w*w,y*y*w*w,z*z*w*w,w*x*y*z]
assert S.expand(direct-N*N*T(S0,O0)-sum(c*m for c,m in zip(C,mon)))==0
# column direct formula, swapped shape parameters, swapped x/y quaternion variables
dB=(1-a*b)/2
my=(1-t*r*R[1,1]+d*0+u*a*R[2,2])/2
ac=(r*a*R[1,2]-u*t*R[2,1])/2
# use explicit dB and four column triangles
TB=lambda ss,oo:2*dB*(ss+oo)-dB*dB-(ss-oo)**2
directB=sum(S.cancel(N*N*TB(my+j*ac,mo+i*orr+j*oc+i*j*orc)) for i in [-1,1] for j in [-1,1])/4
swap={s:t,v:a,r:k,u:b,t:s,a:v,k:r,b:u,x:y,y:x}
assert S.expand(directB-direct.xreplace(swap))==0
print('Exact independent-shape row and column quartic expansion PASS')

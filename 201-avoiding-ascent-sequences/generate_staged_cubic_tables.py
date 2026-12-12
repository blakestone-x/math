import sympy as s
z,x=s.symbols("z x")
t=1-z
u=x-1
d=1-t*x
den=x**2*u**2*d
j=(z**2*t**2*x**2-z*t*(1+z-z**2)*x+z**2*t)*den+z**2*t*x**2*u**2+z**2*x**2*d-z*(z**2-3*z+1)*x**2*u*d-t*(z**2-z+1)*x*u**2*d+t**2*u**2*d
a=2+26*z-115*z**2+166*z**3-111*z**4+42*z**5-10*z**6
b=6-36*z+72*z**2+12*z**3-54*z**4+12*z**5
c=-9+30*z-45*z**2+12*z**3
w=z*t*x
M=a+b*w+c*w**2
S=24*z**2*t**3-3*t**2*(t**2-z)**2+2*t**2*(z**4+26*z**3-45*z**2+18*z+1)+24*t**3*(z**3+t*z**2-(1+t)*z)
K=(1-t*x)*(t-z*x)**2+4*z**2*t*x**2


import json
F2=z**4+2*z**3+3*z**2-6*z+1
F4=-2*z*t*(10*z**5-59*z**4+81*z**3-61*z**2+10*z+10)
F6=-z*t*(4*z**9-72*z**8+304*z**7-727*z**6+843*z**5-528*z**4+280*z**3-148*z**2+36*z+4)
atoms={"d":den,"n":j,"dp":s.diff(den,x),"np":s.diff(j,x),"disc":d,"tors":K,"a2":F2,"a4":F4,"a6":F6,"four":s.Integer(4)}
steps=[("nd","mul","np","d"),("dn","mul","n","dp"),("p","sub","nd","dn"),("p2","mul","p","p"),("dt","mul","disc","tors"),("lhs","mul","dt","p2"),("n2","mul","n","n"),("n3","mul","n2","n"),("d2","mul","d","d"),("d3","mul","d2","d"),("term3","mul","four","n3"),("a2d","mul","a2","d"),("term2","mul","a2d","n2"),("a4n","mul","a4","n"),("term1","mul","a4n","d2"),("term0","mul","a6","d3"),("sum32","add","term3","term2"),("sum321","add","sum32","term1"),("sum3210","add","sum321","term0"),("rhs","mul","d","sum3210")]
allp={k:s.Poly(v,x,z,domain=s.ZZ) for k,v in atoms.items()}
for k,op,a,b in steps:
 v=allp[a];w=allp[b]
 allp[k]=v*w if op=="mul" else v+w if op=="add" else v-w
assert allp['lhs']==allp['rhs']
def arr(p):
 d = {tuple(k):int(v) for k,v in p.terms()}
 out=[]
 for i in range(int(p.degree(x))+1):
  deg=max((j for (a,j),v in d.items() if a==i and v),default=-1)
  out.append([d.get((i,j),0) for j in range(deg+1)])
 return out
print(json.dumps({"atoms":list(atoms),"steps":steps,"d":{k:arr(v) for k,v in allp.items()}}))

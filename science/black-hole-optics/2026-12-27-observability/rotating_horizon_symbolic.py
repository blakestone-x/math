"""Exact symbolic check of the positive-E0 horizon identity for all |b|<1."""
import sympy as s
b,x=s.symbols("b x",real=True)
P=1+b*b
E=1+b*b*x*x
G=P*P*(1-x*x)/E
C=E/(1-b*b)
Cratio=s.diff(E,x)/(2*E) # B_x/B
Bxxratio=s.diff(Cratio,x)+Cratio**2
Ar=4*P-b*b*(1-b*b)*(1-x*x)
A=P**2
beta_r=-P*b/A+P*b*Ar/(A*A)
n2=E*(1-b*b)/P**2
Rg=-s.diff(G,x,2)/P**2
lapB_over_B=s.diff((1-x*x)/E,x)*Cratio+(1-x*x)/E*Bxxratio
K0sq=G*beta_r**2/(2*n2*C)
E0=s.factor(Rg-2*lapB_over_B-K0sq)
expected=(1-b*b)*Ar/(2*E*A)
assert s.factor(E0-expected)==0
print("PASS exact rational E0 horizon identity all |b|<1")
print("E0 =", s.factor(expected))
print("positive as 1-b²>0, Ar >=4+3b²+b⁴>0")
# Analytic edge floor dominance is algebraic, not sampled.
print("No extremal assertion; at b=±1 analytic expression loses strict margin.")

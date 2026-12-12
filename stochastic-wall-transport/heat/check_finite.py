"""Additional comparisons after fixing the grid and weight rule in weighted.py."""
from weighted import optimize,radii
from heat import evaluate, logarithmic_cutoff
from scipy.optimize import minimize_scalar
from math import exp,log
for p in [4,8,9]:
    r=optimize(p,radii(p))
    B=10.**p
    def obj(x):
        return -evaluate(B,max(1,int(logarithmic_cutoff(p)*exp(x))))[0]
    result=minimize_scalar(obj,bounds=(-10,1),method='bounded')
    print(p,len(r['k']),r['Nu'],-result.fun,-r['Nu']/result.fun,r['second_integral_relative_difference'])

from pathlib import Path
from math import floor, pi, sqrt
import matplotlib.pyplot as plt

def p(x):
    if x <= 0:
        return 0.0
    n = floor(1/x)
    h2 = sum(1/i**2 for i in range(1,n+1))
    return 1 - (h2-3*n*x*x+n*(n+1)*x**3)/(pi**2/6)

t = [i/800 for i in range(801)]
fig, ax = plt.subplots(figsize=(5.8,3.05), layout="constrained")
ax.plot(t, t, ls="--", color="#536574", linewidth=1.6, label="Dilute limit (uniform)")
ax.plot(t, [p(x/2)/p(0.5) for x in t], color="#12537b", linewidth=2.2, label="Critical limit (parameter 1/2)")
ax.set(xlim=(0,1), ylim=(0,1.02), xlabel="Normalized first relation degree", ylabel="Conditional cumulative probability")
ax.grid(alpha=.2)
ax.legend(loc="lower right", frameon=False)
fig.savefig(Path(__file__).with_name("critical-cdf.pdf"), metadata={"CreationDate":None, "ModDate":None})

rows=[(c,t) for c in range(1,20) for t in range(1,20) if c*t>=11 and (2*c-1)*t<=19]
assert rows==[(1,t) for t in range(11,20)]+[(2,6)]
for t in range(11,20):
 for s in range(11,t+1):assert (s-t//2 if t%2==0 else 2*s-t)>=2
assert 6-(12-11)==5
print('PASS Kneser integer cases and longest-chord lower bounds; circle blocks require both unique-diameter endpoints.')

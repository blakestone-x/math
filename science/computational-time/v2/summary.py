"""Recalculate all reported statistics from the sample table. Python 3.10+."""
import csv,statistics as st,math
from collections import defaultdict
data=defaultdict(list)
with open("effects.csv",newline="") as f:
    for raw in csv.DictReader(f):
        n,t,p,h,two,four,*segments=map(int,raw.values())
        assert len(data[n])+1000==t and h<=two<=h+1 and h<=four<=h+3
        assert sum(segments[:2])<=two and sum(segments[2:6])<=four
        assert all(1<=a<=b+1 for a,b in zip(segments[:6],segments[6:]))
        data[n].append((p/(n//2),h,h/n**.25,sum(segments[:2])/two,sum(segments[2:6])/four,
                     sum(segments[6:8])/(2*n),sum(segments[8:])/(4*n)))
print('n,repetitions,'+','.join(f'{label},{label}_SE' for label in ['comparable','H','scaled','two','four','vol2','vol4']))
for n,rows in data.items():
    vals=[str(n),str(len(rows))]
    for col in zip(*rows):
        vals.extend(f'{x:.8f}' for x in (st.mean(col),st.stdev(col)/math.sqrt(len(rows))))
    print(','.join(vals))
assert list(map(len,data.values()))==[160,100,60,32,12]

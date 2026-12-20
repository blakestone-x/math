import math,csv,statistics
groups={}
with open('quad.csv',newline='') as f:
 for row in csv.DictReader(f):
    k,n,t,ad,bc,ac,bd,score=map(int,row.values())
    assert max(ac,bd)<ad and 1<=bc<min(ac,bd) and ac*ac+bd*bd-ad*ad-bc*bc==score
    g=groups.setdefault((k,n),[])
    assert len(g)==t
    g.append((ac*ac+bd*bd)/(ad*ad+bc*bc))
print('k,n,reps,mean_Q,MC_SE,rejections,min_Q,max_Q,limit_Q')
for (k,n),g in groups.items():
    s=0.01
    limit=2*((.5+s)*(1-s)**(k-1))**(2/k)/(1+((2*s)*(1-2*s)**(k-1))**(2/k))
    print(k,n,len(g),round(statistics.mean(g),7),round(statistics.stdev(g)/math.sqrt(len(g)),7),sum(x>1 for x in g),round(min(g),7),round(max(g),7),round(limit,7),sep=',')
assert sum(map(len,groups.values()))==896

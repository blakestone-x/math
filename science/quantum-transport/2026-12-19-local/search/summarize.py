"""Summary of the exploratory numerical search. All scores are heuristic."""
from broad import model,np
import csv
rows=np.load('broad.npy')
with open('broad-local.csv') as fp:
    local=list(csv.reader(fp))
print('Sobol points',len(rows),'inner reported success',int(rows[:,12].sum()))
print('At least 0.33 on initial scan',int(sum(rows[:,0]>=.33)))
print('Local runs',len(local),'last outer reported success',sum(r[-2]=='True' for r in local))
print('Distinct final route strings',len(set(r[-1] for r in local)))
print('Returns to 727173837',sum(r[-1]=='727173837' for r in local))
print('Best final scores (return, other)',max(float(r[0]) for r in local if r[-1]=='727173837'),max(float(r[0]) for r in local if r[-1]!='727173837'))
for row in rows[rows[:,0]>.37038]:
    print('Raw outlier',row)
    v,a,b,d,e=row[2:7]
    b/=4
    e/=4
    if min(a,d)>v and min(b,e)>1:
        # Kill both lead contacts of each cold probe by a rising affine price
        # through the price targets at both Fermi crossings.
        k=np.array([2*v*(b-.5),8*v*(b-.5)*(b-1)/(a-v),2*v*(e-.5),8*v*(e-.5)*(e-1)/(d-v),0])
        print('Cold-probe price score on 1000 grid',model(row[2:7],1000).eval(k)[0])

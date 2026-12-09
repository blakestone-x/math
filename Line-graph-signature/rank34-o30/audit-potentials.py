from math import ceil
def c(a): return (5*a+18)//19
for a,k,want in [(26,8,[(7,19),(11,15)]),(53,15,[(15,38),(19,34)]),(57,16,[(19,38)])]:
 failing=[(b,a-b) for b in range(1,a//2+1) if c(b)+c(a-b)<k]
 assert failing==want
 print('bridge',a,k,failing)
def split(o,delta,s,k):
 low={2:14,3:13,4:12,5:11}
 rows=[]
 for d in range(2,delta//2+1):
  dd=delta-d
  for p in range(low[d],o-low[dd]+1):
   pp=o-p
   if p%2!=d%2 or pp%2!=dd%2:continue
   for u in range(p%2,p+1,2):
    uu=s-u
    if not 0<=uu<=pp or uu%2!=pp%2:continue
    if (d,p,u)>(dd,pp,uu):continue
    a=p+(3*u+d)//2-1
    b=pp+(3*uu+dd)//2-1
    if c(a)+c(b)<k:rows.append(((p,d,u,a),(pp,dd,uu,b)))
 return rows
w=[((14,2,8,26),(11,5,9,26)),((13,3,11,30),(12,4,6,22)),((13,3,13,33),(12,4,4,19))]
z=[((14,2,8,26),(14,4,10,30)),((16,2,12,34),(12,4,6,22)),((16,2,14,37),(12,4,4,19)),((13,3,3,18),(15,3,15,38)),((13,3,11,30),(15,3,7,26))]
assert split(25,7,17,15)==w
assert split(28,6,18,16)==z
print('perfect split failure rows',w)
print('d2,t2 split failure rows',z)

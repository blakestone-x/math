# Python >=3.8, standard library only.
def digits(n,b):
 if not n:return [0]
 d=[]
 while n:d.append(n%b);n//=b
 return d

def eventual(k,b):
 q,r=divmod(k,b-1)
 if r==0:
  if q==1:return {b-1}
  D=set(digits(q-1,b));return D|{b-1-d for d in D}|{b-1}
 if not q:return {r}
 D=set(digits(q,b));e=0
 for d in digits(q,b):
  t=r-d-e;e=int(t<0);D.add(t%b)
 return D|{r,r-e}

def k_full(b):
 if b==2:return 2
 if b==4:return 7
 if b%2==0:
  m=b//2;s=0
  for d in [1,0]+list(range(2,m)):s=b*s+d
  return (b-1)*(s+1)
 h=(b-1)//2
 if b%4==3:return (2*b-1)*((b**h-1)//(b-1))-b*(b-3)//2
 m=h//2
 if m==1:return 34
 return (b**(2*m)-1)*(b*b+1)//(2*(b*b-1))+m+(b-1)*(b*b-1)*b**(2*m-3)

def k_nonzero(b):
 if b%2==0:
  m=b//2;return (b**m-1)//(b-1)+m-1
 if b%4==1:
  m=(b-1)//4;return (b**(2*m)-1)*(b*b+1)//(2*(b*b-1))+m
 m=(b+1)//4;return (b**(2*m-2)-1)*(b*b+1)//(2*(b*b-1))+m+b**(2*m-1)

def T_full(b):
 if b==2:return 1
 if b==4:return 3
 if b%2==0:return b//2
 return (b+1)//2 if b%4==1 else (b+3)//2

def product_set(k,b,N):return set(digits(k*((b**N-1)//(b-1)),b))

count=0
for b in range(2,21):
 for k in range(1,700):
  q,r=divmod(k,b-1)
  for N in range(1,len(digits(k,b))+4):
   if r==0:valid=q==1 or N>=len(digits(q-1,b))
   else:valid=q==0 or (N>=len(digits(q,b)) and q<=r*((b**N-1)//(b-1)))
   if valid:
    assert product_set(k,b,N)<=eventual(k,b);count+=1
print('general containment checks',count,'PASS')
for b in range(2,201):
 for full in (False,True):
  k=k_full(b) if full else k_nonzero(b);T=T_full(b) if full else (b+1)//2
  goal=set(range(0 if full else 1,b))
  if T>1:assert not goal<=product_set(k,b,T-1)
  for N in (T,T+1,T+3):assert goal<=product_set(k,b,N)
print('sharp candidate boundary and tail constructions: both targets bases2..200 PASS')
for b in range(2,12):
 for full in (False,True):
  k=k_full(b) if full else k_nonzero(b);T=T_full(b) if full else (b+1)//2
  goal=set(range(0 if full else 1,b))
  for N in (T,T+1):
   assert min(j for j in range(1,k+1) if goal<=product_set(j,b,N))==k
  print('direct tail minima',b,'full' if full else 'nonzero','T',T,'K',k,'PASS')
assert [T_full(b) for b in range(2,11)]==[1,3,3,3,3,5,4,5,5]
assert [(b+1)//2 for b in range(2,11)]==[1,2,2,3,3,4,4,5,5]
print('all printed primary row lengths bases2..10 agree PASS')
print('ALL CHECKS PASSED; earlier array entries not claimed')

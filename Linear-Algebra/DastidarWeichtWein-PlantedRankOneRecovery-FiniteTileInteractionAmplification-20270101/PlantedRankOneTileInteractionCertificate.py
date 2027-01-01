"""Exact F_2 certificates; no random generation or floating-point ranks."""
import base64, hashlib
import numpy as np
WITNESS = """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"""
raw = base64.b64decode(WITNESS)
assert len(raw)==2616
assert hashlib.sha256(raw).hexdigest()=="8ab2d81f08e4f5bdc6ec3a5b6823d06a578a6b192d4eaf1f05d30435c7f578e1"
d=13
r=109
words=np.frombuffer(raw,dtype="<u2").astype(np.uint32)
bits=((words[:,None]>>np.arange(d))&1).astype(np.uint8)
u,z,v,w,*other=np.split(bits, np.arange(1,12)*r)
def rank_rows(blocks):
    # Input rows are the columns of the coefficient matrices.
    piv={}
    count=0
    for A in blocks:
        for row in np.packbits(A,axis=1,bitorder="little"):
            count+=1
            x=int.from_bytes(row,"little")
            while x:
                p=x.bit_length()-1
                if p in piv:
                    x ^= piv[p]
                else:
                    piv[p]=x
                    break
    return len(piv),count
def same_blocks():
    P=np.array([(i,j) for i in range(d) for j in range(i+1,d)])
    for i in range(r):
        wedge=(u[i,P[:,0]][None,:]*z[:,P[:,1]]) ^ (u[i,P[:,1]][None,:]*z[:,P[:,0]])
        col=(v[i,:,None][None,:,:]*w[:,None,:]).reshape(r,d*d)
        yield (wedge[:,:,None]*col[:,None,:]).reshape(r,-1)
a,b,c,e=[other[2*i][:,:,None]*other[2*i+1][:,None,:] for i in range(4)]
def diag_blocks():
    # index order: row of first band, column of first band,
    # row of second band, column of second band
    # Actual C tile is c.transpose(0,2,1); c's stored axes are (p,k).
    for i in range(r):
        yield (a[i][None,:,:,None,None]*e[:,None,None,:,:]).reshape(r,-1)
    for i in range(r):
        yield (b[i][None,:,None,None,:]*c[:,None,:,:,None]).reshape(r,-1)
ans=rank_rows(same_blocks())
print("same-band",ans,"rows",d*d*d*(d-1)//2,flush=True)
assert ans==(11881,11881)
ans=rank_rows(diag_blocks())
print("diagonal",ans,"rows",d**4,flush=True)
assert ans==(23762,23762)
print("ALL EXACT F2 CERTIFICATES PASS")

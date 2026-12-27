"""Decode one squared-frequency list, or run the 12 perturbed examples."""
from argparse import ArgumentParser
import numpy as np
import gap
from fast import inputs

def codebook(n):
    if not 5<=n<=24:
        raise ValueError('Expected 5 to 24 ordered or unordered squared frequencies')
    words=gap.representatives(n,False)
    ds=[]
    for i in range(0,len(words),512):
        m,K=gap.matrices(words[i:i+512],False)
        D,U=gap.witnesses(m,K)
        gap.check(m,K,D,U)
        ds.append(D)
    return words, np.vstack(ds)/gap.S

def identify(x,book):
    w,X=book
    errors=np.max(np.abs(np.sort(x)-X),axis=1)
    i=np.argmin(errors)
    return ''.join(map(str,w[i])),errors[i],np.partition(errors,1)[1]

def example():
    rng=np.random.default_rng(20261227)
    book=codebook(18)
    print('18 sites, no marker, antiperiodic boundary. Nearest and second-nearest sup distances.')
    for word in inputs():
        # Independent construction as a sum of signed bond outer products.
        n=len(word)
        m=np.array([13. if a=='0' else 37. for a in word])
        m*=1+rng.choice([-0.0005,0.0005],size=n)
        K=np.zeros((n,n))
        for i in range(n):
            for step in (1,2):
                j=(i+step)%n
                edge=np.zeros(n)
                edge[i]=1
                edge[j]=1 if i+step>=n else -1
                c=(5,31,57)[int(word[i])+int(word[j])] if step==1 else 24
                K+=np.outer(edge,edge)*c*(1+rng.choice([-0.0005,0.0005]))
        freq2=np.linalg.eigvalsh(K/np.sqrt(m[:,None]*m[None,:]))
        observed=freq2+rng.choice([-0.010,0.010],size=n)
        rng.shuffle(observed)
        guess,error,runner=identify(observed,book)
        canon=min(a[i:]+a[:i] for i in range(n) for a in (word,word[::-1]))
        gap.require(guess==canon,'misidentification')
        print(word, '=>',guess, '%.6f %.6f'%(error,runner))
    print('12 of 12 recovered up to rotation and reflection.')

if __name__=='__main__':
    cli=ArgumentParser(description=__doc__)
    cli.add_argument('squared_frequencies',nargs='*',type=float)
    obs=cli.parse_args().squared_frequencies
    if not obs: example()
    else:
        gap.require(np.isfinite(obs).all(),'invalid data')
        print('Nearest class, max absolute residual, runner-up residual')
        print(*identify(obs,codebook(len(obs))))
        print('An out-of-model observation can still have a nearest class.')


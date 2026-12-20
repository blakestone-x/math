"""Noncommercial retrospective cross-channel study. Python 3.11+, standard library."""
import argparse
from bisect import bisect_left
from hashlib import sha256
from math import cos, degrees, fsum, isfinite, radians, sqrt
from pathlib import Path
from statistics import fmean as mean, correlation
from zipfile import ZipFile, is_zipfile

DIGEST = '7c92a9e0bfc8d70412e1972caf5cfcb98746e571e2c43409d1697140c787ca0e'
N = 22
TRAIN = tuple(i for i in range(14) if i % 3 != 1)
TEST = tuple(i for i in range(14) if i % 3 == 1)
WINDOWS = {'all': slice(None), 'left': slice(52), 'right': slice(-52,None),
           'central': slice(26,77)}

def load(path):
    if is_zipfile(path):
        with ZipFile(path) as z:
            entry, = [f for f in z.infolist() if Path(f.filename).name.startswith('142034_')
                      and f.filename.endswith('.dat')]
            if entry.file_size != 7358867:
                raise ValueError("Unexpected member size")
            data = z.read(entry)
    else:
        data = Path(path).read_bytes()
    if sha256(data).hexdigest() != DIGEST:
        raise ValueError('Expected the unchanged 4TU 13264931.v2 Fig. 2 data file.')
    table = {}
    for row in data.splitlines():
        if not row.strip() or row.startswith(b'#'):
            continue
        values = tuple(map(float,row.split()))
        if len(values)!=12 or not all(map(isfinite,values)):
            raise ValueError('Invalid row')
        gate,bias = values[2:4]
        if bias in table.setdefault(gate,{}):
            raise ValueError('Duplicate point')
        # col. 9 as microSiemens per the supplied plotting script, then nS
        table[gate][bias] = (1000*values[8], values[7], 1000*values[10], 10000*values[6])
    gates = sorted(table)
    volts = sorted(table[gates[0]])
    if (len(gates),len(volts))!=(308,103) or any(sorted(table[g])!=volts for g in gates):
        raise ValueError('Grid mismatch')
    rows = [list(zip(*(table[g][v] for v in volts))) for g in gates]
    return gates,volts,rows

def integrate(volts,signal):
    if len(volts)!=len(signal) or any(b<=a for a,b in zip(volts,volts[1:])):
        raise ValueError("Expected matching, strictly ordered samples")
    values = [0.0]
    for a,b,x,y in zip(volts,volts[1:],signal,signal[1:]):
        values.append(values[-1]+0.5*(b-a)*(x+y))
    return values

def contrast(values):
    if len(values)<20:
        raise ValueError("Edge averages need 20 points")
    return mean(values[-10:])-mean(values[:10])

def indices(blocks):
    return [g for b in blocks for g in range(N*b,N*(b+1))]

def clip(i,n):
    return min(n-1,max(i,0))

def contrasts(volts,rows,blocks,window='all',magnitude=False,
              scale=1.0,angle=0,lag=0,shift=0):
    output = {}
    w = WINDOWS[window]
    for i in indices(blocks):
        j = (i//N)*N+clip(i%N+shift,N)
        R,phase,_,alt = rows[j]
        if max(abs(r-t) for r,t in zip(R,alt))>1e-10:
            raise ValueError("Columns 7 and 9 have an unexpected ratio")
        deriv = [scale*r*(1 if magnitude else -cos(radians(p+angle))) for r,p in zip(R,phase)]
        x = [deriv[clip(k+lag,len(deriv))] for k in range(len(deriv))]
        output[i] = contrast(integrate(volts[w],x[w]))
    return output

def target(rows,blocks,window='all'):
    return {i:contrast(rows[i][2][WINDOWS[window]]) for i in indices(blocks)}

def calibrate(x,y,dv,blocks,offset=True):
    keys = indices(blocks)
    xbar = mean(x[i] for i in keys) if offset else 0.0
    ybar = mean(y[i] for i in keys) if offset else 0.0
    gain = fsum((x[i]-xbar)*(y[i]-ybar) for i in keys)/fsum((x[i]-xbar)**2 for i in keys)
    return gain,(ybar-gain*xbar)/dv

def predict(x,dv,pars):
    return {i:pars[0]*t+pars[1]*dv for i,t in x.items()}

def interpolate(gates,y):
    keys=indices(TRAIN)
    def value(i):
        k=bisect_left(keys,i)
        if k in (0,len(keys)):
            return y[keys[0 if k==0 else -1]]
        a,b=keys[k-1:k+1]
        return y[a]+(y[b]-y[a])*(gates[i]-gates[a])/(gates[b]-gates[a])
    return {i:value(i) for i in indices(TEST)}

def metrics(z,y,blocks):
    err=[z[i]-y[i] for i in indices(blocks)]
    return mean(map(abs,err)), sqrt(mean(u*u for u in err)), mean(err)

def show(label,z,y,blocks):
    print(f'{label:25s}', *(f'{u:12.6f}' for u in metrics(z,y,blocks)))

def main(path,training):
    gates,volts,rows=load(path)
    print("Split", TRAIN, "development gates",len(indices(TRAIN)))
    print("Evaluation", TEST, "held-out gates",len(indices(TEST)))
    x=contrasts(volts,rows,TRAIN)
    raw=contrasts(volts,rows,TRAIN,magnitude=True)
    y=target(rows,TRAIN)
    dv=contrast(volts)
    pars=calibrate(x,y,dv,TRAIN)
    weak=calibrate(x,y,dv,TRAIN,False)
    mag_aff=calibrate(raw,y,dv,TRAIN)
    mag_gain=calibrate(raw,y,dv,TRAIN,False)
    print("Primary signed fit. Gain %.9f, offset %.9f nS"%(pars))
    print("Magnitude fit. Gain %.9f, offset %.9f nS"%mag_aff)
    print("Single gains. Signed %.9f, magnitude %.9f"%(weak[0],mag_gain[0]))
    print('Contrast span %.9f mV'%dv)
    cv=[]
    for j in TRAIN:
        subset=tuple(k for k in TRAIN if k!=j)
        z=predict(x,dv,calibrate(x,y,dv,subset))
        cv.append(metrics(z,y,[j])[0])
    threshold=max(cv)
    print('Development leave-block-out MAEs pA',*(f'{x:.6f}' for x in cv))
    print('Worst held-out development MAE %.6f pA'%threshold)
    if training:
        return
    X=contrasts(volts,rows,TEST)
    R=contrasts(volts,rows,TEST,magnitude=True)
    Y=target(rows,TEST)
    Z=predict(X,dv,pars)
    print('Evaluation on held-out gates only. All errors are in pA.')
    print('Predictor                          MAE         RMSE         bias')
    for label,pred in [('Zero',{i:0.0 for i in Y}),('Development mean',{i:mean(y.values()) for i in Y}),
                       ('DC gate interpolation',interpolate(gates,y)),('Magnitude',R),
                       ('Magnitude gain',predict(R,dv,mag_gain)),('Magnitude affine',predict(R,dv,mag_aff)),
                       ('Signed projection',X),('Signed gain',predict(X,dv,weak)),('Signed affine',Z)]:
        show(label,pred,Y,TEST)
    print('Pearson r magnitude and signed affine',
          *(f'{correlation(list(z.values()),list(Y.values())):.8f}' for z in [R,Z]))
    for b in TEST:
        show('Signed affine block '+str(b),Z,Y,[b])
        show('Magnitude affine '+str(b),predict(R,dv,mag_aff),Y,[b])
    print("Secondary windows")
    for key in ['left','right','central']:
        yy=target(rows,TEST,key)
        for title,mag,coeff in [('signed',False,pars),('magnitude',True,mag_aff)]:
            xx=contrasts(volts,rows,TEST,key,magnitude=mag)
            show(key+' '+title,predict(xx,contrast(volts[WINDOWS[key]]),coeff),yy,TEST)
    print("Input stress tests. Held-out gates. Signed affine fit fixed.")
    print("Injection          MAE pA    alerted blocks / 5")
    for label,opts in [('As recorded',{}),('gain -10%',dict(scale=.9)),('gain +10%',dict(scale=1.1)),
                       ('polarity',dict(scale=-1)),('quadrature',dict(angle=90)),
                       ('x1000',dict(scale=1000)),('/1000',dict(scale=.001)),
                       ('bias -3',dict(lag=-3)),('bias +3',dict(lag=3)),
                       ('gate -2',dict(shift=-2)),('gate +2',dict(shift=2)),
                       ('phase -5',dict(angle=-5)),('phase +5',dict(angle=5))]:
        z=predict(contrasts(volts,rows,TEST,**opts),dv,pars)
        alarm=[j for j in TEST if metrics(z,Y,[j])[0]>threshold]
        print(f'{label:13s} {metrics(z,Y,TEST)[0]:11.6f}   {len(alarm)} / 5',alarm)
    print('Replay complete. A quiet block is inconclusive.')

if __name__=='__main__':
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument('input',type=Path,help='4TU archive ZIP or unchanged Fig. 2 data file')
    parser.add_argument('--training-only',action='store_true')
    opts=parser.parse_args()
    main(opts.input,opts.training_only)

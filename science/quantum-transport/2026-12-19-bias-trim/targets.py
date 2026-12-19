"""Export synthetic 50-ohm Touchstone targets, one file per row."""
import csv
import sys
from pathlib import Path
from amplitudes import data,network,np


def features(row):
    for k,group in zip('swu',row['roots']):
        for a,b in np.array(group,float):
            yield k,'+' if b>0 else '-',5e9+1e8*a,1e8*abs(b)


def table(path):
    with open(path,'w',newline='') as f:
        w=csv.writer(f,lineterminator='\n')
        w.writerow(['row','block','copies','eigenchannel','center_Hz','halfwidth_Hz',
                    'max_nominal_per_coordinate_shift_Hz'])
        for row in data():
            for k,sign,freq,width in features(row):
                copies=row['m']-1 if k=='u' else 1
                w.writerow([row['name'],k,copies,sign,f'{freq:.5f}',f'{width:.5f}',
                            f'{row["rho"]*width:.6f}'])


def export(row,base):
    m=row['m']
    n=2*m+2
    out=base/(row['name']+f'.s{n}p')
    points=[*np.arange(3.4e9,6.61e9,1e7)]
    for _,_,f,w in features(row):
        points.extend(f+w*np.linspace(-3,3,31))
    from screen import tones
    p=float(tones[row['name']])
    points.extend(5e9+1e8*p+np.array([-2000,-1000,0,1000,2000]))
    f=np.array(sorted({round(q) for q in points if 3.4e9<=q<=6.6e9}))
    S=network(row,(f-5e9)/1e8).conj()
    with open(out,'x') as outstream:
        print('! Synthetic. H, A1 through Am, B1 through Bm, C.  m =',m,file=outstream)
        print('# Hz S RI R 50',file=outstream)
        for freq,T in zip(f,S):
            for i,line in enumerate(T):
                for j in range(0,n,4):
                    tag=str(freq) if not i and not j else ' '
                    print(tag,*[f'{z.real:.14e} {z.imag:.14e}' for z in line[j:j+4]],file=outstream)
    print(out.name,len(f),'synthetic frequencies')


if __name__=='__main__':
    base=Path(sys.argv[1])
    base.mkdir(parents=True,exist_ok=True)
    if any(base.iterdir()):
        raise RuntimeError("Choose an empty destination.")
    table(base/'features.csv')
    for row in data():
        export(row,base)

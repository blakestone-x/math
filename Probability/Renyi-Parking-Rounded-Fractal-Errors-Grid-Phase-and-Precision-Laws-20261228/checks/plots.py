"""Emit the TikZ data used by the paper, without external images."""
import math
import sys
from pathlib import Path
from scipy.special import i0e, i1e
from grid import G

def path(xy,style):
    return (r'\draw[rounded corners=.15pt,line width=1.35pt,'+style+'] plot coordinates {\n'
            +'\n'.join(f'({x:.6f},{y:.6f})' for x,y in xy)+'\n};\n')

def chart(xlabels,ys,height,xname,yname,curves,legend):
    dy=height/ys[-1]
    out=[r'\begin{tikzpicture}[x=1cm,y=1cm,ink,font=\small]']
    for y in ys:
        out.append(rf'\draw[ink!17] (0,{y*dy}) -- (11,{y*dy});')
        out.append(rf'\node[left] at (0,{y*dy}) {{${y:g}$}};')
    for k,x in enumerate(xlabels):
        xx=11*k/(len(xlabels)-1)
        out.append(rf'\draw[ink!15] ({xx},0) -- ({xx},{height});')
        out.append(rf'\node[below] at ({xx},0) {{${x}$}};')
    out.append(fr'\draw[ink] (0,{height}) -- (0,0) -- (11,0);')
    out.append(fr'\node[right] at (11.08,0) {{${xname}$}};')
    out.append(fr'\node[left] at (-.18,{height+.28}) {{${yname}$}};')
    for f,color in curves:
        out.append(path(((11*i/240,dy*f(i/240)) for i in range(241)),color))
    for x,style,name in legend:
        out.append(fr'\draw[line width=1.35pt,{style}] ({x},{height+.36}) -- ++(.62,0) node[right,ink] {{{name}}};')
    return '\n'.join(out+[r'\end{tikzpicture}',''])

def cube(rho,ell):
    total=mean=0.
    j=0
    while mean<60:
        d=rho*(j+ell)**2/2
        total+=(j+ell)*G(d)*math.exp(-mean)
        mean+=d
        j+=1
    return rho**(2/3)*total

def heat(t):
    c=10**(4*t-2)
    return 2*c/(1+2*c)

def disk(t):
    c=10**(4*t-2)
    return 1-i0e(2*c)-i1e(2*c)

out=Path(sys.argv[1] if len(sys.argv)>1 else '.')
(out/'heatplot.tex').write_text(chart(
    ['0.01','0.1','1','10','100'],[0,.25,.5,.75,1],3.45,r'c=\eta/N',r'R_Q',
    [(heat,'sea'),(disk,'rust,dashed')],
    [(1,'sea',r'$Q(t)=e^{-t}$'),(6.1,'rust,dashed',r'$Q(t)=\mathbf1_{[0,1]}(t)$')]))
(out/'cubeplot.tex').write_text(chart(
    ['0','0.25','0.5','0.75','1'],[0,.5,1,1.5,2,2.5],4.4,r'\ell',r'\eta^{2/3}S',
    [(lambda t:cube(64,t),'sea'),(lambda t:cube(4,t),'rust,dashed'),
     (lambda t:cube(.005,t),'ink,densely dotted')],
    [(.8,'sea',r'$\rho=64$'),(4.4,'rust,dashed',r'$\rho=4$'),(8.,'ink,densely dotted',r'$\rho=0.005$')]))

# Illustrative curve for the fixed-noise construction. The plotted curve
# uses a finite cylinder rule. The points use the separate integer certificate.
import numpy as np

a,w=np.array([1.]),np.array([1.])
for j in range(1,8):
    a=(a[:,None]+np.array([-1.,0.,1.])/8**j).ravel()
    w=(w[:,None]*np.array([.25,.5,.25])).ravel()
df=w*(a*a+1/(126*8**14))/4
left=1/504+np.cumsum(df)-df

def normalized(z):
    part=0.
    for l in range(-2,8):
        t=z/128**l
        part+=.5*16**(-l)*np.sum(a*w*np.exp(-left*t)*(-np.expm1(-t*df))/(t*df))
    return z**(4/7)*part

samples=[]
for line in (Path(__file__).parent/'extra.txt').read_text().splitlines():
    if not line.strip() or not line.split()[0].isdigit(): continue
    z=float(line.split()[0])
    ends=line.split('[')[2].split(']')[0].split(',')
    samples.append((z,sum(map(float,ends))/2))
assert len(samples)==8
def scale(y): return 16*(y-.64)
op=[r'\begin{tikzpicture}[x=1cm,y=1cm,ink,font=\small]']
for y in [.65,.7,.75,.8,.85]:
    op.append(rf'\draw[ink!15] (0,{scale(y)}) -- (11,{scale(y)});')
    op.append(rf'\node[left] at (0,{scale(y)}) {{${y:.2f}$}};')
for j,(z,h) in enumerate(samples):
    assert abs(h-normalized(z))<1.e-6
    op.append(rf'\draw[ink!12] ({11*j/7},0) -- ({11*j/7},3.75);')
    op.append(rf'\node[below] at ({11*j/7},0) {{${int(z)}$}};')
op.append(r'\draw[ink] (0,3.75)--(0,0)--(11,0);')
op.append(r'\node[left] at (-.18,3.9) {$H(z)$};')
op.append(r'\node[right] at (11,0) {$z$};')
op.append(path(((11*i/210,scale(normalized(128**(i/210)))) for i in range(211)),'sea'))
for j,(z,h) in enumerate(samples):
    op.append(rf'\fill[rust] ({11*j/7},{scale(h)}) circle[radius=1.7pt];')
(out/'oneplot.tex').write_text('\n'.join(op+[r'\end{tikzpicture}','']))

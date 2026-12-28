"""Run python3 -B charts.py from this folder with matplotlib installed."""
from pathlib import Path
import sys
sys.path.insert(0,str(Path(__file__).resolve().parent.parent))
from exact import make
from verify import family, moment, direct, F
import matplotlib
matplotlib.use("Agg")
import matplotlib.pyplot as plt
from matplotlib.patches import Rectangle
plt.rcParams.update({"font.size":10,"pdf.fonttype":42,"font.family":"DejaVu Sans",
                     "axes.spines.top":False,"axes.spines.right":False,
                     "axes.spines.left":False,"axes.edgecolor":"#aac2c6",
                     "axes.labelcolor":"#133247","ytick.color":"#365666",
                     "xtick.color":"#365666","text.color":"#133247",
                     "axes.axisbelow":True,"ytick.major.size":0})
navy="#133247"
teal="#00746b"
orange="#c04b23"


def profiles():
    fig=plt.figure(figsize=(7.3,3.63))
    ax=fig.add_axes([.108,.38,.864,.58])
    bar=fig.add_axes([.108,.15,.864,.15])
    for row,color,name in [(1,orange,'X'),(0,teal,'Y')]:
        seq=make(12,1,88,308,200,row)
        total=sum(w for w,k in seq)
        x=temp=F(0)
        X=[0]
        Y=[0]
        for w,k in seq:
            y=x+F(w,total)
            bar.add_patch(Rectangle((float(x),row+.15),float(y-x),.65,
                                    facecolor=navy if k==1 else "#d8eceb",linewidth=0))
            for i in range(1,17):
                t=(y-x)*i/16
                X.append(float(x+t))
                Y.append(float(temp+((F(1,2)-x)*t-t*t/2)/k))
            temp+=(y-x)*(1-x-y)/(2*k)
            if y<1:
                temp+=F(1,10)*(F(1,2)-y)
                X.append(float(y))
                Y.append(float(temp))
            x=y
        assert temp==0
        ax.plot(X,Y,color=color,lw=2.3 if row else 1.9,linestyle='-' if row else (0,(4,2)))
        ax.text(.5,max(Y)+.009,name+"   "+format(max(Y),".4f"),ha="center",color=color,weight="bold")
    ax.set(xlim=(0,1),ylim=(-.01,.36),yticks=[0,.10,.20,.30],xticks=[],ylabel="Temperature rise")
    ax.spines['bottom'].set_visible(False)
    ax.grid(axis='y',color="#e0ebeb")
    bar.set(xlim=(0,1),ylim=(0,2),yticks=[.45,1.45],yticklabels=['Y','X'],xlabel="Position along the bar")
    for t,col in zip(bar.get_yticklabels(),[teal,orange]):
        t.set_color(col)
        t.set_weight("bold")
    fig.savefig("profiles.pdf",metadata={'CreationDate':None})
    plt.close(fig)


def reversals():
    fig,ax=plt.subplots(figsize=(7.3,2.72))
    fig.subplots_adjust(left=.13,right=.98,bottom=.23,top=.94)
    a,d,c=family([1])
    b=family([-1])[0]
    m,_=moment(a,0)
    f,beta=moment(a,1)
    def sample(y):
        rho=(m*y-f)/(beta-y)
        return float(rho),float((direct(a,rho)[1]-direct(b,rho)[1])*10**6)
    x,y=zip(*(sample(c[0]+i*d/48) for i in range(-24,361)))
    ax.axhline(0,color=navy,lw=.8)
    ax.plot(x,y,color=navy,lw=1.25)
    ax.fill_between(x,0,y,where=[v>=0 for v in y],color=orange,alpha=.17)
    ax.fill_between(x,0,y,where=[v<0 for v in y],color=teal,alpha=.17)
    for i,u in enumerate(c):
        r,v=sample(u)
        col=teal if v<0 else orange
        ax.scatter([r],[v],s=27,color=col,zorder=5)
        ax.text(r,v+(.019 if v>0 else -.019),str(i+1),color=col,ha="center",va="center",weight="bold")
    ax.grid(axis='y',color="#e0ebeb")
    ax.set(xlim=(x[0],x[-1]),ylim=(-.18,.18),xlabel="Total contact resistance",ylabel="Peak gap  (millionths)")
    fig.savefig("reversals.pdf",metadata={'CreationDate':None})
    plt.close(fig)


if __name__=="__main__":
    profiles()
    reversals()


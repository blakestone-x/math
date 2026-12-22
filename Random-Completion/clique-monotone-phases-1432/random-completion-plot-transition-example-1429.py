"""Render exact dyadic brackets as approximated display coordinates."""
import json
import matplotlib
matplotlib.use('Agg')
import matplotlib.pyplot as plt
data=json.load(open('exact-transition-examples.json'))['8']
tau=[(x['lower_num']+x['upper_num'])/(2*x['denominator']) for x in data]
s=[25]+[x['to'] for x in data]
ends=[0]+tau+[1]
fig,ax=plt.subplots(figsize=(9,5.2))
ax.hlines(s,ends[:-1],ends[1:],color='#164873',linewidth=2.8,label='Unique optimal part count between transitions')
ax.vlines(tau,[x['to'] for x in data],[x['from'] for x in data],color='#c45f21',linestyles=':',linewidth=1)
ax.scatter(tau,[x['from'] for x in data],s=13,color='#c45f21',zorder=4)
ax.scatter(tau,[x['to'] for x in data],s=13,color='#c45f21',zorder=4,label='Adjacent templates tie exactly at each step')
ax.set(xlim=(0,1),ylim=(6,26),xticks=[0,.2,.4,.6,.8,1],yticks=[7,10,15,20,25],xlabel='Random-completion probability p',ylabel='Optimal number of equal parts s',title='Every phase occurs in order: clique size r = 8')
ax.grid(True,alpha=.19);ax.spines[['top','right']].set_visible(False)
ax.legend(loc='lower left',frameon=False,fontsize=9)
fig.text(.09,.012,'Illustrative example: 18 transition brackets were certified by exact integer polynomial signs.',fontsize=8,color='#444')
fig.tight_layout(rect=[0,.035,1,1])
fig.savefig('r8-phase-diagram.pdf',bbox_inches='tight');fig.savefig('r8-phase-diagram.png',dpi=180,bbox_inches='tight')


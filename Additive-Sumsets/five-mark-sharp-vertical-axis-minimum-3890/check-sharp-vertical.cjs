const D=2**20;
const initial=[[.4921875,.78125],[0,.78125],[-.390625,.390625],[.234375,1.625],[.2109375,.5],[-.5,.5]].flat().map(x=>x*D);
const vec=[];for(let m=0;m<=3;m++)for(let n=-3;n<=3;n++)if(m||n>0)vec.push([n,m]);vec.sort(([n,m],[N,M])=>Math.abs(n)+m-Math.abs(N)-M);
const maxabs=(a,b)=>Math.max(Math.abs(a),Math.abs(b));
const phase=(l,h)=>{if(Math.ceil((l-D/2)/D)<=Math.floor((h-D/2)/D))return D/2;return Math.max(Math.abs(l-Math.round(l/D)*D),Math.abs(h-Math.round(h/D)*D));}
let local=0; let orient=0; const weights=[1,1,1,1,1,1];let nodes=0,leaf=0,k=0,maxdepth=0,fail=null;
function dfs(a,depth=0){
 nodes++;if(depth>maxdepth)maxdepth=depth;
 const [rl,rh,kl,kh,xl,xh,yl,yh,al,ah,bl,bh]=a;
 if(kl>rh||2*xl>rh||-2*xh>rh||rh+ah<D){leaf++;return}
 if(64*(rl*yl-(xh>=0?kh:kl)*xh)>39*D*D){leaf++;return}
 const forbidden=[]; for(const [n,m] of vec){
   const [p,q]=n>=0?[rl,rh]:[rh,rl], [u,v]=n>=0?[kl,kh]:[kh,kl];
   const x0=n*p+m*xl,x1=n*q+m*xh,y0=n*u+m*yl,y1=n*v+m*yh;
   const ph=phase(n*(n>=0?al:ah)+m*bl,n*(n>=0?ah:al)+m*bh);
   const H=Math.max(maxabs(x0,x1),maxabs(y0,y1)); const sum=maxabs(x0+y0,x1+y1), diff=maxabs(x0-y1,x1-y0); const [P,Q]=orient===0?[sum,diff]:[diff,sum]; if(2*H+ph<2*D){if(!ph){if(P<2*D&&Q<2*D){leaf++;return}}else {const q=Q+2*ph-2*D,p=2*D-P-ph;if(p>q&&p>0&&2*q<ph) forbidden.push([q,p,ph]);}} if(m&&H<rl){leaf++;return}
 }
 forbidden.sort((a,b)=>a[0]*b[2]-b[0]*a[2]); let end=0,den=1;for(const [a,b,d] of forbidden){if(a*den>=d*end)break;if(b*den>d*end){end=b;den=d;if(2*end>den){leaf++;return}}} let wi=0;for(let i=2;i<12;i+=2)if((a[i+1]-a[i])*weights[i/2]>(a[wi+1]-a[wi])*weights[wi/2])wi=i;
  if(orient===1&&40*rl>=23*D&&40*rh<=27*D&&40*kl>=13*D&&40*kh<=17*D&&20*xl>=3*D&&20*xh<=7*D&&40*yl>=43*D&&40*yh<=47*D&&100*al>=49*D&&40*bl>=-D&&40*bh<=D&&4*maxabs(xl-rh-yh+kl,xh-rl-yl+kh)<5*D&&maxabs(xl-rh+yl-kh,xh-rl+yh-kl)<D){leaf++;local++;return;} const mid=Math.floor((a[wi]+a[wi+1])/2);if(mid===a[wi]||nodes>2e7){fail=a;return}
 const l=a.slice(),r=a.slice();l[wi+1]=r[wi]=mid;dfs(l,depth+1);if(!fail)dfs(r,depth+1);
}
for(orient=0;orient<2;orient++){nodes=leaf=maxdepth=0;fail=null;dfs(initial);if(fail)throw Error('Unclassified box '+fail.join(','));if (nodes!==2*leaf-1) throw Error("cover not full"); console.log({orient,nodes,leaf,maxdepth,local});local=0;}

const D=2**20;
const initial=[[.4921875,.65625],[0,.328125],[-.328125,.328125],[.2109375,.796875],[.3359375,.5],[-.5,.5]].flat().map(x=>x*D);
const vec=[];for(let m=0;m<=3;m++)for(let n=-3;n<=3;n++)if(m||n>0)vec.push([n,m]);vec.sort(([n,m],[N,M])=>Math.abs(n)+m-Math.abs(N)-M);
const maxabs=(a,b)=>Math.max(Math.abs(a),Math.abs(b));
const phase=(l,h)=>{if(Math.ceil((l-D/2)/D)<=Math.floor((h-D/2)/D))return D/2;return Math.max(Math.abs(l-Math.round(l/D)*D),Math.abs(h-Math.round(h/D)*D));}
let orient=0; const weights=[1,1,1,1,1,1];let nodes=0,leaf=0,k=0,maxdepth=0,fail=null;
function dfs(a,depth=0){
 nodes++;if(depth>maxdepth)maxdepth=depth;
 const [rl,rh,kl,kh,xl,xh,yl,yh,al,ah,bl,bh]=a;
 if(2*kl>rh||2*xl>rh||-2*xh>rh||100*rh+101*ah<100*D){leaf++;return}
 if(10*(rl*yl+(xl>=0?kl:kh)*xl)>3*D*D){leaf++;return}
 for(const [n,m] of vec){
   const [p,q]=n>=0?[rl,rh]:[rh,rl], [u,v]=n<=0?[kl,kh]:[kh,kl];
   const x0=n*p+m*xl,x1=n*q+m*xh,y0=-n*u+m*yl,y1=-n*v+m*yh;
   const z0=n>=0?n*(rl-kh)+m*(xl+yl):n*(rh-kl)+m*(xl+yl);
   const z1=n>=0?n*(rh-kl)+m*(xh+yh):n*(rl-kh)+m*(xh+yh);
   const ph=phase(n*(n>=0?al:ah)+m*bl,n*(n>=0?ah:al)+m*bh);
   const Y=[maxabs(x0,x1),maxabs(y0,y1),maxabs(z0,z1)][orient]; const X=[maxabs(2*y0+x0,2*y1+x1), maxabs(2*x0+y0,2*x1+y1), maxabs(x0-y1,x1-y0)][orient]; if(100*Math.max(maxabs(x0,x1),maxabs(y0,y1),maxabs(z0,z1))+101*ph<100*D && 2*X+3*Y<4*D){leaf++;return}
   if(m&&Math.max(maxabs(x0,x1),maxabs(y0,y1),maxabs(z0,z1))<rl){leaf++;return}
 }
 let wi=0;for(let i=2;i<12;i+=2)if((a[i+1]-a[i])*weights[i/2]>(a[wi+1]-a[wi])*weights[wi/2])wi=i;
 const mid=Math.floor((a[wi]+a[wi+1])/2);if(mid===a[wi]||nodes>2e7){fail=a;return}
 const l=a.slice(),r=a.slice();l[wi+1]=r[wi]=mid;dfs(l,depth+1);if(!fail)dfs(r,depth+1);
}
for(orient=0;orient<3;orient++){nodes=leaf=maxdepth=0;fail=null;dfs(initial);if(fail)throw Error('Unclassified box '+fail.join(','));console.log({orient,nodes,leaf,maxdepth});}

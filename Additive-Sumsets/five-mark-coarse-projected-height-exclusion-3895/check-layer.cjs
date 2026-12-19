let count=0, leaves=0, fail=null,dep=0;
const D=2**16;
const sh=[1,1,1.3,1.5,.7,.7,4];
const initial=[65536,85197,0,42599,-42599,42599,16384,103547,0,32768,-32768,32768,14745,16384];
const vec=[];for(let j=0;j<=4;j++)for(let m=-3;m<=3;m++)for(let n=-3;n<=3;n++)if(j||m>0||(!m&&n>0))vec.push([n,m,j]);vec.sort(([n,m,j],[x,y,z])=>Math.abs(n)+Math.abs(m)+j-Math.abs(x)-Math.abs(y)-z);
function pp(a,b,c,d){return Math.max(Math.abs(a*c),Math.abs(a*d),Math.abs(b*c),Math.abs(b*d));}
function lo(a,b,c,d){return Math.min(a*c,a*d,b*c,b*d);}
function hi(a,b,c,d){return Math.max(a*c,a*d,b*c,b*d);}
function dfs(a,depth=0){
 count++;dep=Math.max(dep,depth);
 const [rl,rh,kl,kh,xl,xh,yl,yh,av,aw,bv,bw,tl,th]=a;
 if(kl*2>rh||xl*2>rh||-xh*2>rh){leaves++;return;}
 if(25*tl*(rl*yl+lo(kl,kh,xl,xh))>7*D**3){leaves++;return;}
 for(const [n,m,j] of vec){
 if(j*th>=D)continue;
 const u=n*D+j*av,U=n*D+j*aw,v=m*D+j*bv,V=m*D+j*bw;
 const A=Math.max(Math.abs(lo(u,U,rl,rh)+lo(v,V,xl,xh)),Math.abs(hi(u,U,rl,rh)+hi(v,V,xl,xh)));
 const B=Math.max(Math.abs(lo(u,U,-kh,-kl)+lo(v,V,yl,yh)),Math.abs(hi(u,U,-kh,-kl)+hi(v,V,yl,yh)));
 const C=Math.max(Math.abs(lo(u,U,rl-kh,rh-kl)+lo(v,V,xl+yl,xh+yh)),Math.abs(hi(u,U,rl-kh,rh-kl)+hi(v,V,xl+yl,xh+yh)));
 if(Math.max(A,B,C)+j*th*D<D**2){leaves++;return;}
 if(j===0&&m&&Math.max(A,B,C)<rl*D){leaves++;return;}
 }
 let w=0;for(let i=2;i<a.length;i+=2)if((a[i+1]-a[i])*sh[i/2]>(a[w+1]-a[w])*sh[w/2])w=i;
 const mid=Math.floor((a[w]+a[w+1])/2);if(mid===a[w]||count>3e6){fail=a;return}
 const l=a.slice(),r=a.slice();l[w+1]=r[w]=mid;dfs(l,depth+1);if(!fail)dfs(r,depth+1);
}
dfs(initial); if(fail)throw new Error("Unclassified "+fail.join(",")); if(count!==2*leaves-1)throw new Error("Not a full binary cover"); console.log({count,leaves,dep});

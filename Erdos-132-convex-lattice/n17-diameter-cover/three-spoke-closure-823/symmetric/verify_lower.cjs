// Exact outward dyadic interval arithmetic with integer endpoints.
'use strict';
const W=2**30, MAX=2**53-1;
function ck(a){if(!Number.isSafeInteger(a))throw Error("unsafe integer");return a}
function Z(x){return [ck(x*W),ck(x*W)]}
function add(a,b){return [ck(a[0]+b[0]),ck(a[1]+b[1])]}
function sub(a,b){return [ck(a[0]-b[1]),ck(a[1]-b[0])]}
function neg(a){return [-a[1],-a[0]]}
function pad(x){if(!Number.isFinite(x)||Math.abs(x)>=2**42)throw Error("round bound");return x}
function mul(a,b){let v=[a[0]*b[0]/W,a[0]*b[1]/W,a[1]*b[0]/W,a[1]*b[1]/W];return [Math.floor(pad(Math.min(...v)))-1,Math.ceil(pad(Math.max(...v)))+1]}
function div(a,b){return divQ(a,b)}
function sq(a){let l=a[0],r=a[1],mn=l<=0&&0<=r?0:Math.min(l*l,r*r)/W;return [Math.max(0,Math.floor(pad(mn))-1),Math.ceil(pad(Math.max(l*l,r*r)/W))+1]}
function hit(a,b){return a[0]<=b[1]&&b[0]<=a[1]}
const zero=Z(0),one=Z(1),two=Z(2),half=Z(0.5);
function delta(A,B){return add(sq(sub(A[0],B[0])),sq(sub(A[1],B[1])))}
function cis(t){let f=sq(t),b=add(one,f);return [div(sub(one,f),b),div(mul(two,t),b)]}
function complex(a,b){return [sub(mul(a[0],b[0]),mul(a[1],b[1])),add(mul(a[0],b[1]),mul(a[1],b[0]))]}
function n(a){return [neg(a[0]),neg(a[1])]}
function cadd(a,b){return [add(a[0],b[0]),add(a[1],b[1])]}

function inter(a,b){return [Math.max(a[0],b[0]),Math.min(a[1],b[1])]}
function nonempty(a){return a[0]<=a[1]}
function divQ(a,b){if(b[1]<0)return divQ(neg(a),neg(b));if(b[0]<=0)throw Error("zero D");let v=[a[0]/b[0]*W,a[0]/b[1]*W,a[1]/b[0]*W,a[1]/b[1]*W];return [Math.floor(pad(Math.min(...v)))-1,Math.ceil(pad(Math.max(...v)))+1]}
function cm(a,b){return [sub(a[0],b[0]),sub(a[1],b[1])]}
const cover=[[0,1,2],[0,1,3],[0,4,5],[1,4,5],[2,3,4],[2,3,5]]
const all=[];for(let i=0;i<6;i++)for(let j=i+1;j<6;j++)for(let k=j+1;k<6;k++)all.push([i,j,k]);
function isqrt(n){if(n<0n)throw Error('negative sqrt');if(n<2n)return n;let x=1n<<BigInt(Math.ceil(n.toString(2).length/2));for(;;){let y=(x+n/x)>>1n;if(y>=x)return x;x=y}}
function sroot(b){if(b[1]<0)return null;return [Number(isqrt(BigInt(Math.max(0,b[0]))*BigInt(W))),1+Number(isqrt(BigInt(b[1])*BigInt(W)))]}
const cross=(v,w)=>sub(mul(v[0],w[1]),mul(v[1],w[0]));
function check(l,h,mode){
 let g=inter([l,h],[W/512,25*W/32]);if(!nonempty(g))return [true,'range'];
 let gs=sq(g),K=sub(Z(4),gs),k=sroot(K),A=mul(Z(0.25),gs),G=mul(K,A),C=sq(sub(one,mul(half,gs))),t=mul(Z(.25),K);
 if(G[0]>C[1])return [true,'order'];if(C[0]>315*315*G[1])return [true,'scale'];
 let pal=[one,t,C,A,G], min=Math.max(1,Math.floor(Math.min(...pal.map(v=>v[0]))/225)),ay=mul(Z(.25),mul(g,k));
 let perms=[[-1,-2,3,4],[-1,3,-2,4],[-1,3,4,-2],[3,-1,-2,4],[3,-1,4,-2],[3,4,-1,-2]],order=perms[mode],gaps=[3,5,7,9,12,13];
 if(mode===5&&g[1]<=W/16){let rr=[one,K];for(let L of rr)for(let R of rr)for(let T of rr){let v=add(sub(sq(sub(T,R)),mul(L,add(T,mul(two,R)))),sq(L));if(hit(v,zero))throw Error('two-distance pencil')};gaps[1]=2}
 function rank(U,V){let seq=[...order,2,1,0].map(i=>(i<0?(i===-1?U:V):pal[i]).slice());
  for(let j=0;j<2;j++){for(let i=1;i<7;i++){seq[i][0]=Math.max(seq[i][0],seq[i-1][0]);seq[i][1]=Math.min(seq[i][1],gaps[i-1]**2*seq[i-1][1])}
  for(let i=5;i>=0;i--){seq[i][1]=Math.min(seq[i][1],seq[i+1][1]);seq[i][0]=Math.max(seq[i][0],Math.ceil(seq[i+1][0]/gaps[i]**2))}}
  if(seq.some(v=>!nonempty(v)))return null;return [seq[order.indexOf(-1)],seq[order.indexOf(-2)],seq[0][0]]}
 let allowed=rank([min,C[1]],[min,C[1]]);if(!allowed)return [true,'rank'];min=allowed[2];
 const S=[[zero,zero],[one,zero],[A,ay],[A,neg(ay)],[sub(one,A),ay],[sub(one,A),neg(ay)]],rough=[],bank=[];
 function push(z){
  let p=z.map(v=>inter(v,[-W,W]));if(p.some(v=>!nonempty(v)))return;
  let ds=S.map(T=>inter(delta(p,T),[min,W]));if(ds.some(v=>!nonempty(v)))return;
  let novel=ds.filter((v,i)=>!pal.some((w,j)=>(i>=2||j!==0)&&hit(w,v))).sort((a,b)=>(a[1]-a[0])-(b[1]-b[0]));
  let uv=[[allowed[0],allowed[1]]];
  for(let v of novel){let nn=new Map();for(let [u,w] of uv){
   for(let [s,t] of [[inter(u,v),w],[u,inter(w,v)]])if(nonempty(s)&&nonempty(t)&&s[0]<=t[1])nn.set(s.join(',')+','+t.join(','),[s,t]);
  }uv=Array.from(nn.values());if(!uv.length)return}
  let upper=p[1][1]>ay[0]&&p[0][1]>A[0]&&p[0][0]<W-A[0]&&ds[2][0]<=C[1]&&ds[4][0]<=C[1];
  for(let [u,v] of uv){let ab=rank(u,v);if(!ab)continue;let e=[p,ab[0],ab[1]];rough.push(e);if(upper)bank.push(e)}
 }
 for(let i=0;i<6;i++)for(let j=i+1;j<6;j++){
  let d=cm(S[j],S[i]),dd=delta(S[i],S[j]);if(dd[0]<=0)return [false,'pair'];
  for(let R of pal)for(let T of pal){
   let V=add(sub(R,T),dd),det=sroot(sub(mul(Z(4),mul(R,dd)),sq(V)));if(!det)continue;let f=div(V,mul(two,dd)),h=div(det,mul(two,dd));
   let c=cadd(S[i],[mul(f,d[0]),mul(f,d[1])]),v=[mul(h,neg(d[1])),mul(h,d[0])];push(cadd(c,v));push(cm(c,v));
   if(rough.length>400)return [false,'many']
  }
 }
 push([half,zero]);
 if(rough.length<11)return [true,'points'];if(bank.length<4)return [true,'bank'];
 function clique(E,N,upper){
  let edges=E.map(([p,u,v],i)=>E.map(([r,s,t],j)=>{if(i>=j)return false;let uu=inter(u,s),vv=inter(v,t);if(!nonempty(uu)||!nonempty(vv)||uu[0]>vv[1])return false;
   let d=delta(p,r);return d[1]>=min && (!upper||d[0]<=C[1])&&((!upper&&d[1]>W)||pal.some(z=>hit(d,z))||hit(d,uu)||hit(d,vv))}));
  function go(n,ls,chosen,u,v){if(!n)return true;for(let i=0;i<=ls.length-n;i++){
  let j=ls[i],s=inter(u,E[j][1]),t=inter(v,E[j][2]);if(!nonempty(s)||!nonempty(t))continue;
  let options=[[s,t]];for(let p of chosen){let w=delta(E[p][0],E[j][0]);if((!upper&&w[1]>W)||pal.some(z=>hit(w,z)))continue;
   let next=new Map();for(let [a,b] of options)for(let [f,h] of [[inter(a,w),b],[a,inter(b,w)]])if(nonempty(f)&&nonempty(h)&&f[0]<=h[1])next.set(f.join(',')+','+h.join(','),[f,h]);options=Array.from(next.values());if(!options.length)break}
  for(let [a,b] of options)if(go(n-1,ls.slice(i+1).filter(y=>edges[j][y]),[...chosen,j],a,b))return true;
  }return false}return go(N,E.map((_,i)=>i),[],allowed[0],allowed[1])
 }
 if(!clique(bank,4,true))return [true,'cap clique'];if(!clique(rough,11,false))return [true,'all clique'];return [false,'pending']
}
function run(mode,start,stop,dmax){
 let total=0,unc=0,max=0,types={},ex=[];
 function rec(l,r,d){total++;let ok,k;try{[ok,k]=check(l,r,mode)}catch(e){if(e.message!=='round bound'&&e.message!=='unsafe integer')throw e;ok=false;k='wide'};types[k]=(types[k]||0)+1;
 if(ok)return;max=Math.max(max,d);if(d===dmax){unc++;if(ex.length<5)ex.push([l/W,r/W]);return}
 let m=(l+r)/2;if(!Number.isSafeInteger(m))throw Error('grid');rec(l,m,d+1);rec(m,r,d+1)}
 for(let i=start;i<stop;i++)rec(i*W/32,(i+1)*W/32,0);
 return {mode,start,total,unc,max,types,ex}
}
let total=0,left=0;for(let mode=0;mode<6;mode++){let r=run(mode,0,2,17);console.log(JSON.stringify(r));total+=r.total;left+=r.unc}console.log({total,left});if(left||total!==3518)throw Error('unexpected lower cover');

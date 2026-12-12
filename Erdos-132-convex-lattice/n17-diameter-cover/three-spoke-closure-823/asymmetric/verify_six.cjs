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
 let g=inter([l,h],[W/256,W]);if(!nonempty(g))return [true,'domain'];
 let gs=sq(g),K=sub(Z(4),gs),k=sroot(K),P=mul(K,gs),q;
 if(mode===0)q=div(one,k);
 if(mode===1){let h=sub(K,two),rt=sroot(add(sq(h),mul(Z(4),sub(P,one))));if(!rt)return [true,'root'];q=mul(half,sub(rt,h))}
 if(mode===2)q=sub(P,one);
 q=inter(q,[W/128,W]);if(!nonempty(q))return [true,'ratio'];
 const a=div(g,add(one,q)),b=mul(a,q),A=sq(a),B=sq(b),t=sub(one,mul(a,b)),C=sub(one,mul(K,mul(a,b))),G=mul(A,K),H=mul(B,K);
 if(C[0]>3969*G[1])return [true,'scales'];
 if([A,B,G,H].some(v=>v[0]>C[1]&&!hit(v,t))||G[0]>t[1])return [true,'order'];
 let pal=[one,t,C,A,B,mode===0?G:H], min=Math.max(0,Math.floor(Math.min(...pal.map(v=>v[0]))/9));
 const LM=[mul(half,mul(a,g)),mul(half,mul(a,k))],RM=[sub(one,mul(half,mul(b,g))),mul(half,mul(b,k))];
 const S=[[zero,zero],[one,zero],LM,[LM[0],neg(LM[1])],RM,[RM[0],neg(RM[1])]];
 const entries=[],bank=[];let full=false;
 function save(z){let p=z.map(v=>inter(v,[-W,W]));if(p.some(v=>!nonempty(v)))return;
  let U=[min,C[1]],ds=S.map(T=>inter(delta(p,T),[min,W]));if(ds.some(v=>!nonempty(v))||!nonempty(U))return;
  for(let i=0;i<6;i++)if(!pal.some((w,j)=>(i>=2||j!==0)&&hit(w,ds[i]))){U=inter(U,ds[i]);if(!nonempty(U))return}
  let e=[p,U];entries.push(e);
  if(ds[2][0]<=C[1]&&ds[4][0]<=C[1]&&cross(cm(RM,LM),cm(p,LM))[1]>0)bank.push(e);
  if(entries.length>180)full=true;
 }
 for(let [i,j] of [[0,1],[2,5],[3,4]]){
  let d=cm(S[j],S[i]),dd=one;if(dd[0]<=0)return [false,'pair'];
  for(let R of pal)for(let T of pal){
    let fill=div(add(sub(R,T),dd),mul(two,dd)),h=sroot(sub(div(R,dd),sq(fill)));if(!h)continue;
    let center=cadd(S[i],[mul(fill,d[0]),mul(fill,d[1])]),off=[mul(h,neg(d[1])),mul(h,d[0])];save(cadd(center,off));save(cm(center,off));if(full)return [false,'many'];
  }
 }
 for(let i=0;i<6;i++)for(let j=i+1;j<6;j++)for(let h=j+1;h<6;h++){
  if((i===0&&j===2&&h===3)||(i===1&&j===4&&h===5)){save([div(one,add(one,q)),zero]);continue}let u=cm(S[j],S[i]),v=cm(S[h],S[i]),D=mul(two,cross(u,v));if(hit(D,zero))return [false,'det'];
  let a=delta(S[j],S[i]),b=delta(S[h],S[i]);save(cadd(S[i],[div(sub(mul(a,v[1]),mul(b,u[1])),D),div(sub(mul(b,u[0]),mul(a,v[0])),D)]));if(full)return [false,'many']
 }
 if(entries.length<11)return [true,'points'];if(bank.length<4)return [true,'bank'];
 function clique(E,n,cap){
 let edges=E.map(([p,U],i)=>E.map(([q,V],j)=>{if(i>=j)return false;let uv=inter(U,V);if(!nonempty(uv))return false;let d=delta(p,q);return d[1]>=min&&(!cap||d[0]<=C[1])&&((!cap&&d[1]>W)||pal.some(w=>hit(d,w))||hit(d,uv))}));
 function go(k,ls){if(!k)return true;for(let j=0;j<=ls.length-k;j++)if(go(k-1,ls.slice(j+1).filter(t=>edges[ls[j]][t])))return true;return false}
 return go(n,E.map((_,i)=>i))
 }
 if(!clique(bank,4,true))return [true,'bank clique'];if(!clique(entries,11,false))return [true,'clique'];return [false,'pending'];
}
function run(mode,start,stop,dmax){
 let total=0,unc=0,max=0,types={},ex=[];
 function rec(l,r,d){total++;let ok,k;try{[ok,k]=check(l,r,mode)}catch(e){if(e.message!=='round bound'&&e.message!=='unsafe integer')throw e;ok=false;k='wide'};types[k]=(types[k]||0)+1;
 if(ok)return;max=Math.max(max,d);if(d===dmax){unc++;if(ex.length<5)ex.push([l/W,r/W]);return}
 let m=(l+r)/2;if(!Number.isSafeInteger(m))throw Error('grid');rec(l,m,d+1);rec(m,r,d+1)}
 for(let i=start;i<stop;i++)rec(i*W/32,(i+1)*W/32,0);
 return {mode,start,total,unc,max,types,ex}
}
let total=0,left=0;for(let mode=0;mode<3;mode++)for(let i=0;i<32;i+=4){let r=run(mode,i,i+4,18);console.log(JSON.stringify(r));total+=r.total;left+=r.unc}if(total!==2130||left!==0)throw Error('unexpected cover');console.log({total,left});

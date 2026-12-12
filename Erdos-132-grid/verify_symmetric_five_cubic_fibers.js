
"use strict";

const p=(1n<<127n)-1n,C=120n*8n**4n*72n;
let t=0n;
function must(x){if(!x)throw Error("cubic modular fibre certificate mismatch");}
function gcd(a,b){a=a<0n?-a:a;while(b)[a,b]=[b,a%b];return a;}
function pow(a,n,m=p){let z=1n;while(n){if(n&1n)z=z*a%m;a=a*a%m;n>>=1n;}return z;}
let L=4n;for(let j=0;j<125;j++)L=(L*L-2n)%p;must(L===0n&&p%4n===3n);
const mp=p-1n, ip=(p+1n)/2n;
function md(a){let k=a%p;return k<0n?k+p:k;}
function cm(a,b,c,d){const r=Array(5);for(let i=0;i<5;i++)r[i]=md(a[i]*b+c[i]*d);return r;}
function ax(a,b,z){const r=Array(5);for(let i=0;i<5;i++)r[i]=md(a[i]-b[i]*z);return r;}
function inv(a){let y=IC.get(a);if(y!==undefined)return y;let q=p,u=1n,v=0n,b=a;
 while(b){let k=q/b;[q,b]=[b,q-k*b];[v,u]=[u,v-k*u];}
 must(q===1n);y=md(v);IC.set(a,y);return y;
}
let IC=new Map;
const key=B=>B.map(([j,r])=>r.join()).join(";");
function insert(B,w){
 for(let [i,r] of B)if(w[i])w=ax(w,r,w[i]);let j=w.findIndex(x=>x!==0n);
 if(j<0)return B;if(j===4)return null;
 if(w[j]!==1n){let z=inv(w[j]);w=w.map(x=>md(x*z));}
 return [...B.map(([i,r])=>[i,r[j]?ax(r,w,r[j]):r]),[j,w]].sort((a,b)=>a[0]-b[0]);
}
function constv(B,w){for(let [i,r] of B)if(w[i])w=ax(w,r,w[i]);return w.slice(0,4).some(x=>x!==0n)?null:w[4];}
const c0=x=>[0n,0n,0n,0n,md(BigInt(x))];
const o=[[1,0,0,1],[2,1,0,1],[2,1,0,0],[3,1,0,2],[3,2,0,1],[3,2,1,0]];
function picks(k){let L=[];function f(a,j){if(a.length===k){L.push(a);return;}for(let x=j;x<8;x++)f([...a,x],x+1);}f([],0);return L;}
const S={2:picks(2),3:picks(3),4:picks(4)};
let SQ=new Map;
function sqrt(a){let e=SQ.get(a);if(e!==undefined)return e;let d=pow(a,(p+1n)/4n);e=md(d*d)===a?[d,0n]:[0n,d];SQ.set(a,e);return e;}
function dist(a,b){const x=a[0]-b[0],u=a[1]-b[1],v=a[2]-b[2];return [md(x*x+u*u-v*v),md(2n*u*v)].join();}
function geom(B,P,active){
 let palette=P.map(a=>constv(B,a)),colors=new Set(palette.filter(c=>c!==null).map(c=>[c,0n].join())),free=8-colors.size,pts=[],mv=0;
 for(let a of active){let x=constv(B,a.x),z=constv(B,a.z);if(x===null||z===null){mv+=a.w;continue;}
 x=md(ip*x);let [y0,y1]=sqrt(md(z-x*x));
 for(let j of [1n,-1n]){let y=[md(j*y0),md(j*y1)];pts.push([x,...y]);if(a.w===4)pts.push([md(2n+t-x),...y]);}
 }
 let N=13-mv;if(pts.length<N)return false;
 let E=pts.map((a,i)=>pts.slice(0,i).map(b=>dist(a,b)));
 function go(j,sel,M){if(sel.length>=N)return true;
   for(let i=j;i+N-sel.length<=pts.length;i++){let Z=new Set(M);for(let x of sel)if(!colors.has(E[i][x]))Z.add(E[i][x]);if(Z.size<=free&&go(i+1,[...sel,i],Z))return true;}
   return false;
 }
 return go(0,[],new Set);
}
function scan(ord,fixed){
 IC=new Map;SQ=new Map;
 let a=0,b=0,old=[1n,t*t,(t+1n)**2n,(t+2n)**2n];if(ord<0)[old[0],old[1]]=[old[1],old[0]];
 const knownNeg=old.map(x=>c0(-x).join());
 const pal=Array.from({length:8},(_,i)=>{let z=c0(0);if(fixed.includes(i))z[4]=old[b++];else z[a++]=1n;return z});
 const variable=Array.from({length:4},(_,i)=>{let w=c0(0);w[i]=mp;return w.join()});
 const zero=c0(0).join();
 let al=[],cache=new Map;
 function test(B){
   const seen=new Set(knownNeg);let j=0;
   for(let i=0;i<4;i++){
    let k;
    if(j===B.length||B[j][0]!==i)k=variable[i];
    else{let v=[...B[j++][1]];v[i]=0n;k=v.join();}
    if(k===zero||seen.has(k))return false;seen.add(k);
   }
   return true;
 }
 function ok(B){const k=key(B);let r=cache.get(k);if(r===undefined){r=test(B);cache.set(k,r);}return r;}
 const M=2n+2n*t,U=t+2n;
 for(let a of o)for(let s of S[Math.max(...a)+1]){
  let ix=a.map(i=>s[i]),[u,v,w,z]=ix.map(i=>pal[i]);let r=cm(cm(u,1n,z,1n),1n,cm(v,1n,w,1n),-1n);
  r[4]=md(r[4]-M);
  let s1=cm(cm(u,1n,z,-1n),t,cm(v,1n,w,-1n),-U);
  let B=insert([],r);if(!B)continue;B=insert(B,s1);if(!B||!ok(B))continue;
  let x=cm(u,1n,v,-1n);x[4]=md(x[4]+1n);
  al.push({B,x,z:u,w:ix[0]===ix[3]?2:4,ix});
 }
 let n=0,H={},winners=[],seen=new Set;
 function walk(B,Q,K=key(B)){
   if(seen.has(K))return;seen.add(K);n++;
   if(B.length===4){
     let C=pal.map(a=>constv(B,a)),A=[];
     for(let a of Q){let [u,v,w,z]=a.ix.map(i=>C[i]);
       if(md(u+z-v-w-M)===0n&&md(t*(u-z)-U*(v-w))===0n)A.push(a);
     }
     if(A.reduce((x,y)=>x+y.w,0)>=13){H[4]=(H[4]||0)+1;if(geom(B,pal,A))winners.push([4,K,A.length]);}
     return;
   }
   let N=[],A=[],T=new Map;
   for(let q of Q){let cur=B;for(let [_,r] of q.B){cur=insert(cur,r);if(!cur)break;}
     if(!cur||!ok(cur))continue;
     N.push(q);if(cur.length===B.length)A.push(q);else T.set(key(cur),cur);
   }
   if(A.reduce((x,y)=>x+y.w,0)>=13){H[B.length]=(H[B.length]||0)+1;if(geom(B,pal,A))winners.push([B.length,K,A.length]);}
   if(N.reduce((x,y)=>x+y.w,0)>=13)for(let [k,r] of T)walk(r,N,k);
 }
 walk([],al);
 return {ord,fixed,n,pat:al.length,H,winners};
}


const fibers=[{"ord":-1,"pol":[1,2,-1,-1],"root":"104908231432627944058948145699265446958"},{"ord":-1,"pol":[1,4,3,-1],"root":"157925810593753030950881440099180544392"},{"ord":1,"pol":[1,1,-2,-3],"root":"134269015398321247007314038864367525395"},{"ord":1,"pol":[1,1,-2,-1],"root":"157925810593753030950881440099180544393"},{"ord":-1,"pol":[1,2,0,-2],"root":"27340651850930154389811195091055001995"}];
let j0=0;const expected=[[1216523,14070,300,9487],[1125239,14350,260,7185],[1208881,14042,340,6666],[1179770,14238,340,9384],[1141144,14882,268,5179]];
for(let {ord,pol,root} of fibers){
 t=BigInt(root);
 let a=pol.map(BigInt);
 must(a[0]===1n && p>a.reduce((u,v)=>u+(v<0n?-v:v),0n)**7n*C**3n && a.reduce((u,v)=>md(u*t+v),0n)===0n);
 for(let i=-Math.abs(pol[3]);i<=Math.abs(pol[3]);i++)must(pol.reduce((u,v)=>u*i+v,0)!==0);
 let n=0,pat=0,H={},seen=0,winners=0;
 for(let fixed of picks(4)){
  let a=scan(ord,fixed);n+=a.n;pat+=a.pat;seen++;winners+=a.winners.length;
  for(let [k,v] of Object.entries(a.H))H[k]=(H[k]||0)+v;
  if(a.winners.length)console.log("Survivors:",JSON.stringify({pol,fixed,winners:a.winners.length}));
 }
 must([n,pat,H[3],H[4]].every((x,i)=>x===expected[j0][i])&&winners===0);j0++;
 console.log(JSON.stringify({pol,ord,n,pat,H,winners}));
}

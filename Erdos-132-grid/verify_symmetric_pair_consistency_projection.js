
"use strict";
const p=1645504557321206042154999467688006468496312699416724257321779023n,t=1n<<26n;
const Q=(1n<<127n)-1n,K=9671406556917033397649586n;
function must(x){if(!x)throw Error("modular certificate mismatch")}
function gcd(a,b){a=a<0n?-a:a;while(b)[a,b]=[b,a%b];return a}
function pow(a,n,m=p){let z=1n;while(n){if(n&1n)z=z*a%m;a=a*a%m;n>>=1n;}return z;}
let L=4n;for(let j=0;j<125;j++)L=(L*L-2n)%Q;must(L===0n);
must(p===Q*K+1n&&Q*Q>p&&p%4n===3n&&pow(2n,p-1n)===1n&&gcd(pow(2n,K)-1n,p)===1n);
const C=120n*8n**4n*72n;must(t>C&&C*t**7n<p);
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

const rranks=[[1,0,0,1],[2,1,0,1],[2,1,0,0],[3,1,0,2],[3,2,0,1],[3,2,1,0]];

const f0=[[1],[0,0,1],[1,2,1],[4,4,1]],f1=[1],f2=[2],ft=[0,1],fu=[2,1],delta=[-2,-2],Z=[];
function clean(a){while(a.length&&!a.at(-1))a.pop();return a;}
function poly(a,b,s=1){const out=Array(Math.max(a.length,b.length));for(let i=0;i<out.length;i++)out[i]=(a[i]||0)+s*(b[i]||0);return clean(out);}
function pm(a,b){if(!a.length||!b.length)return Z;const r=Array(a.length+b.length-1).fill(0);for(let i=0;i<a.length;i++)for(let j=0;j<b.length;j++)r[i+j]+=a[i]*b[j];return r;}
function comb(a,b,c,d){return a.map((p,i)=>poly(pm(p,b),pm(c[i],d)));}
function raw(w){
 const e=w.map(i=>{let a=[Z,Z,Z,Z,Z];a[i>=4?i-4:4]=i>=4?f1:f0[i];return a;});
 const a=comb(comb(e[0],f1,e[3],f1),f1,comb(e[1],f1,e[2],f1),[-1]);a[4]=poly(a[4],delta);
 const b=comb(comb(e[0],f1,e[3],[-1]),ft,comb(e[1],f1,e[2],[-1]),[-2,-1]);
 return [a,b];
}
function val(P){let n=0n;for(let j=P.length-1;j>=0;j--)n=n*t+BigInt(P[j]);return md(n);}
function det(M){
 if(!M.length)return f1;if(M.length===1)return M[0][0];let out=Z;
 for(let j=0;j<M.length;j++)if(M[0][j].length){
  let N=M.slice(1).map(r=>r.filter((_,i)=>i!==j));out=poly(out,pm(M[0][j],det(N)),j%2?-1:1);
 }
 return out;
}
function project(A){
 let B=[],keep=[];
 for(let i=0;i<A.length;i++){
  const v=A[i].map(val);v[4]=0n;let T=insert(B,v);
  if(T.length>B.length){B=T;keep.push(i);}
 }
 const cols=B.map(e=>e[0]),M=keep.map(i=>A[i]);
 return A.map((a,i)=>keep.includes(i)?Z:det([...M,a].map(w=>[...cols.map(j=>w[j]),w[4]])));
}
function cleanB(a){while(a.length&&!a.at(-1))a.pop();return a;}
function primitive(a){if(!a.length)return a;let g1=a.reduce((x,y)=>gcd(x,y<0n?-y:y),0n);if(a.at(-1)<0n)g1=-g1;return a.map(d=>d/g1);}
function modP(a,b){while(a.length>=b.length){
 const z=b.at(-1),w=a.at(-1),k=a.length-b.length;
 a=cleanB(a.map((x,i)=>x*z-(i>=k?b[i-k]*w:0n)));
 a=primitive(a);
 }return a;}
function gcdP(a,b){
 a=primitive(a);b=primitive(b);
 while(b.length){if(b.length===1)return [1n];[a,b]=[b,modP(a,b)];}return a;
}
function pu(P){
 let a=Z;for(let p of P){if(!p.length)continue;a=gcdP(a,p.map(BigInt));if(a.length===1)return null;}
 if(a.length<=1)return null;return a.map(x=>{const v=Number(x);must(Number.isSafeInteger(v)&&BigInt(v)===x);return v;});
}
function orderSignature(w,ord){
 let r=w.filter((x,i)=>w.indexOf(x)===i);
 // Radius ranks are known geometrically by the pattern, recovered from positions only if ties differ;
 // build the sorted-by-radius color list outside this function instead.
 return r;
}
function eligible(s0,s1,ord){
 let R=Array(8).fill(0),L=[s0,s1,ord===1?[0,1,2,3]:[1,0,2,3]];
 for(let w of L)for(let i=1;i<w.length;i++)R[w[i-1]]|=1<<w[i];
 for(let k=0;k<8;k++)for(let v=0;v<8;v++)if(R[v]>>k&1)R[v]|=R[k];
 return R.every((x,i)=>!(x>>i&1));
}
function gen(ord){
 const A=[],B=[],known=ord===1?[0,1,2,3]:[1,0,2,3],P=new Map;
 for(let r of rranks){
  function add(t){
   if(t.length===Math.max(...r)+1){
    if(t.filter(c=>c<4).some((x,j,L)=>j&&known.indexOf(x)<known.indexOf(L[j-1])))return;
    const w=r.map(i=>t[i]),W=raw(w),B0=[],rawB=[];
    let B1=B0;for(let v of W){const T=insert(B1,v.map(val));if(!T){B1=null;break;}B1=T;}
    if(!B1){let q=pu(project(W));if(q)P.set(q.join(),q);return;}
    const V={w,t,W,B:B1,c:t.filter(c=>c>=4).length};B.push(V);
    if(t.filter(c=>c>=4).every((c,i)=>c===4+i))A.push(V);
    return;
   }
   for(let x=0;x<8;x++)if(!t.includes(x))add([...t,x]);
  }add([]);
 }
 return {A,B,P};
}
function compute(ord){
 const {A,B,P}=gen(ord);let n=0,inc=0,guarded=0,h={};
 for(let a of A)for(let b of B){
  if(!b.t.filter(c=>c>=4+a.c).every((c,i)=>c===4+a.c+i))continue;
  if(!eligible(a.t,b.t,ord))continue;n++;
  let Z=a.B;
  for(let [_,r] of b.B){Z=insert(Z,r);if(!Z)break;}
  if(Z)continue;inc++;
  let q=pu(project([...a.W,...b.W]));if(q){P.set(q.join(),q);guarded++;h[q.length-1]=(h[q.length-1]||0)+1;}
 }
 return {ord, A:A.length,B:B.length,n,inc,guarded,h,P:[...P.values()]};
}
const R=[compute(1),compute(-1)];
must(R[0].A===199&&R[0].B===2920&&R[0].n===161411&&R[0].inc===63986&&R[0].P.length===2016);
must(R[1].A===198&&R[1].B===2916&&R[1].n===160633&&R[1].inc===63806&&R[1].P.length===1990);
console.log(JSON.stringify(R));

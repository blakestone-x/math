// Independent cross-check two distinct finite templates and general formulas.
// E reconstructed by genuine square permutations and quaternion multiplication.
const A=[
[[0,0],[6,1],[7,0],[3,2],[4,1],[2,2],[1,2],[5,1],[6,0],[0,1],[5,2],[1,1],[2,1],[3,2],[7,2],[4,0],[4,1],[2,0],[0,1],[6,2],[7,2],[1,0],[5,1],[3,2]],
[[0,0],[7,2],[3,1],[6,2],[4,1],[5,2],[1,0],[2,1],[2,2],[6,1],[4,2],[0,1],[1,2],[7,0],[3,0],[5,1],[3,2],[0,1],[6,1],[7,2],[2,0],[1,2],[5,1],[4,0]]];
const H=[[[0,2,4,6,3,1,7,5],[0,3,5,4,2,1,7,6],[4,0,5,3,2,7,1,6]],[[0,2,4,6,1,3,7,5],[1,0,6,5,3,2,4,7],[2,4,1,5,7,3,6,0]]];
const expectedD=[[[0,0,0,1,0,1,0,0],[0,2,1,1,0,0,0,2],[2,0,0,2,0,0,0,0]],[[0,0,1,0,1,0,0,0],[2,0,1,1,2,0,0,0],[0,0,2,2,0,0,0,0]]];
const mod=(x,m)=>(x%m+m)%m;
const D=Array.from({length:8},(_,g)=>Array.from({length:4},(_,x)=>mod(g%4+(g<4?x:-x),4)));
const dm=(a,b)=>D.findIndex(c=>c.every((x,i)=>x===D[a][D[b][i]]));
const Q=[[1,0,0,0],[0,1,0,0],[-1,0,0,0],[0,-1,0,0],[0,0,1,0],[0,0,0,1],[0,0,-1,0],[0,0,0,-1]];
function qm(a,b){let [w,x,y,z]=Q[a],[u,v,s,t]=Q[b],R=[w*u-x*v-y*s-z*t,w*v+x*u+y*t-z*s,w*s-x*t+y*u+z*v,w*t+x*s-y*v+z*u];return Q.findIndex(q=>q.every((v,i)=>v===R[i]))}
function perm(a,n){if(a.length!==n||a.some(v=>v<0||v>=n)||new Set(a).size!==n)throw Error("not permutation")}
function arr(k){let m=3*k,t=(m+1)/2,eps=j=>j>=2*k&&j<=(5*k-3)/2?1:2,beta=(i,j)=>{if(i===0)return (j>0&&j<k)||j===2*k?0:j>=k&&j<2*k?1:2;if(i===1)return Math.floor(mod(j+t,m)/k);let z=mod(j+1,m);return z>0&&z<=k?0:z>k&&z<2*k||z===0?1:2};return {m,t,eps,beta}}
let arrayChecks=0;for(let k=1;k<=101;k+=2){const {m,t,eps,beta}=arr(k);for(let i=0;i<3;i++)for(let j=0;j<k;j++){perm([0,1,2].map(a=>beta(i,j+a*k)),3);arrayChecks++}for(let j=0;j<m;j++){let d=mod(2*j,m);perm([0,1,2].map(i=>{let z=mod(j-i*t,m);return mod(beta(i,z)-i*eps(z)-Number(z+d>=m),3)}),3);arrayChecks++;}}
let cases=0,inputs=0,cubeInputs=0,templateChecks=0;
for(let kind=0;kind<2;kind++){
 const mul=kind?qm:dm, M=Array.from({length:8},(_,g)=>Array.from({length:8},(_,h)=>mul(g,h))),I=M.map(r=>r.indexOf(0)),T=A[kind],P=H[kind];
 for(let h=0;h<3;h++){perm(T.slice(8*h,8*h+8).map(t=>t[0]),8);perm(P[h],8);perm(P[h].map((x,g)=>M[I[g]][x]),8);templateChecks+=24}
 for(let [plus,sign] of [[true,1],[false,1],[false,-1]]){perm(T.map(([y,w],z)=>(plus?M[z%8][y]:M[I[z%8]][y])+8*mod(w+sign*Math.floor(z/8),3)),24);templateChecks+=24}
 let pool=new Uint8Array(8),delta=Array.from({length:3},()=>new Uint8Array(8));for(let w=0;w<3;w++)for(let g=0;g<8;g++){let y=P[w][g],q=M[I[g]][y],z=M[g][y];delta[w][q]=mod(pool[z]++-w,3)}
 if(pool.some(x=>x!==3)||delta.some((r,w)=>r.some((v,q)=>v!==expectedD[kind][w][q])))throw Error("pool table");
 perm(P.flatMap((r,w)=>r.map((y,g)=>M[g][y]+8*mod(w+delta[w][M[I[g]][y]],3))),24);templateChecks+=24;
 // Explicit cube construction; encode independent tuple coordinates.
 function packC(g,u,v,j){return g+8*(mod(u,3)+3*mod(v,3)+9*mod(j,3))}
 let f=Array(216),p=Array(216),q=Array(216);
 for(let g=0;g<8;g++)for(let h=0;h<3;h++)for(let i=0;i<3;i++)for(let j=0;j<3;j++){
  let [y,w]=T[g+8*h],U=-h+i,V=h+2*j+i+w,J=i,x=packC(g,h,i,j);f[x]=packC(y,U,V,J);p[x]=packC(M[g][y],h+U,i+V,j+J);q[x]=packC(M[I[g]][y],U-h,V-i,J-j);
 }
 for(let a of [f,p,q])perm(a,216);cubeInputs+=216;cases++;
 // Both independent templates, full actual semidirect group products.
 for(let k of [1,3,9,27,81,243]){let {m,eps,beta}=arr(k),n=72*m,N=3*m;
 for(let c of [0,1])if(!c||k>1)for(let mode of [0,1]){
  const pack=(g,u,x)=>g+8*(mod(x,N)+N*mod(u,3)),power=u=>1+c*m*u;
  function unpack(a){return [a%8,Math.floor(a/8/N),Math.floor(a/8)%N]}
  function prod(a,b){let [g,u,x]=unpack(a),[y,v,z]=unpack(b);return pack(M[g][y],u+v,x+power(u)*z)}
  function inv(a){let [g,u,x]=unpack(a);return pack(I[g],-u,-power(mod(-u,3))*x)}
  let F=new Int32Array(n).fill(-1),seen=Array.from({length:3},()=>new Uint8Array(n));
  for(let j=0;j<m;j++)for(let i=0;i<3;i++)for(let h=0;h<3;h++)for(let g=0;g<8;g++){
   let a=pack(g,h,j+m*mod(c*j*h+i*eps(j),3)),W=mod(h+i,3),y,cor;
   if(mode===0){[y,cor]=T[g+8*h]}else{y=P[W][g];cor=delta[W][M[I[g]][y]]}
   let J=mod(3*j+i,m),U=mod(-h+i,3),s=1-c*(j+i),D=1+c*(i-j),V=mod(s*h+beta(i,j)+D*i+cor,3);
   if(F[a]!==-1)throw Error("domain");F[a]=pack(y,U,J+m*V);
  }
  for(let x=0;x<n;x++){let y=F[x];if(prod(x,inv(x))!==0||prod(inv(x),x)!==0)throw Error("inverse");[y,prod(x,y),prod(inv(x),y)].forEach((v,z)=>{if(v<0||v>=n||seen[z][v]++)throw Error("collision "+[kind,k,c,mode,x,v,z]);});inputs++}
  cases++;
 }
 }
}
console.log(JSON.stringify({arrayChecks,templateChecks,cases,cubeInputs,inputs,outputs:3*(inputs+cubeInputs),status:"PASS"}));
// Independent exact verification of two distinct order27 rescue certificates.
const T=[
[[0,0],[6,1],[7,0],[3,2],[4,1],[2,2],[1,2],[5,1],[6,0],[0,1],[5,2],[1,1],[2,1],[3,2],[7,2],[4,0],[4,1],[2,0],[0,1],[6,2],[7,2],[1,0],[5,1],[3,2]],
[[0,0],[7,2],[3,1],[6,2],[4,1],[5,2],[1,0],[2,1],[2,2],[6,1],[4,2],[0,1],[1,2],[7,0],[3,0],[5,1],[3,2],[0,1],[6,1],[7,2],[2,0],[1,2],[5,1],[4,0]]];
const pool=[[[0,2,4,6,3,1,7,5],[0,3,5,4,2,1,7,6],[4,0,5,3,2,7,1,6]],[[0,2,4,6,1,3,7,5],[1,0,6,5,3,2,4,7],[2,4,1,5,7,3,6,0]]];
const data=[
{C:[0,2,0,1,0,0,0,0,0],v:[0,0,2,1,2,1,2,1,0,0,1,1,2,2,0,1,0,2,2,0,0,1,2,1,0,1,2],psi:[1,21,7,18,26,13,25,4,11,14,9,24,12,15,23,6,19,3,22,2,8,20,16,10,17,5,0],F:[0,1,1,2,0,2,2,1,0],M:[2,1,0,1,0,2,0,2,1],C0:[1,2,1,2,1,0,0,0,2]},
{C:[2,1,0,0,0,0,0,0,0],v:[0,1,2,1,2,0,2,0,1,1,2,0,2,0,1,0,1,2,1,2,0,2,0,1,0,1,2],psi:[4,8,20,9,21,10,3,19,15,6,13,0,26,25,12,1,24,17,23,18,16,7,2,5,11,14,22],F:[1,2,0,1,2,0,1,2,0],M:[0,1,1,2,2,0,1,0,2],C0:[2,0,0,0,1,1,0,2,0]}];
const mod=(x,n=3)=>(x%n+n)%n;
const D=Array.from({length:8},(_,g)=>Array.from({length:4},(_,x)=>mod(g%4+(g<4?x:-x),4)));
const dm=(a,b)=>D.findIndex(c=>c.every((x,i)=>x===D[a][D[b][i]]));
const Q=[[1,0,0,0],[0,1,0,0],[-1,0,0,0],[0,-1,0,0],[0,0,1,0],[0,0,0,1],[0,0,-1,0],[0,0,0,-1]];
function qm(a,b){let [w,x,y,z]=Q[a],[u,v,s,t]=Q[b],R=[w*u-x*v-y*s-z*t,w*v+x*u+y*t-z*s,w*s-x*t+y*u+z*v,w*t+x*s-y*v+z*u];return Q.findIndex(q=>q.every((v,i)=>v===R[i]))}
const unpack=x=>[x%3,Math.floor(x/3)%3,Math.floor(x/9)],pack=(u,v,j)=>mod(u)+3*mod(v)+9*mod(j);
function perm(a,n){if(a.length!==n||a.some(v=>v<0||v>=n)||new Set(a).size!==n)throw Error("not permutation")}
let arrayChecks=0,isoChecks=0,colorChecks=0,groups=0,inputs=0;
for(let k=0;k<2;k++){
 let {C,v,psi,F,M,C0}=data[k],V=(h,i,j)=>v[9*h+3*i+j],B=(i,j)=>C[3*i+j];
 function mult(a,b){let [u,v,j]=unpack(a),[U,V,J]=unpack(b);
  if(k===0){ // multiply upper triangular 3x3 matrices, specialized entries
    return pack(u+U,v+V+u*J,j+J);
  } else { // actual a^A b^u, A modulo9, b action 4^u
    let A=j+3*v,B=J+3*V,z=mod(A+4**u*B,9);return pack(u+U,Math.floor(z/3),z%3);
  }
 }
 const pinv=Array.from({length:27},(_,p)=>Array.from({length:27},(_,q)=>q).find(q=>mult(p,q)===0&&mult(q,p)===0));
 // Discrete coordinates x+3y+9z map to fresh coordinates (-y,z-xy,x).
 const iso=Array.from({length:27},(_,p)=>{let[x,y,z]=unpack(p);return pack(-y,z-x*y,x)}),back=Array.from({length:27},(_,i)=>iso.indexOf(i));
 perm(iso,27);
 const oldProd=(p,q)=>back[mult(iso[p],iso[q])];
 for(let p=0;p<27;p++)for(let q=0;q<27;q++){let[x,y,z]=unpack(p),[X,Y,Z]=unpack(q);if(oldProd(p,q)!==pack(x+X,y+Y,z+Z+x*Y+k*Math.floor((x+X)/3)))throw Error("coordinate iso");isoChecks++}
 let oldPlus=psi.map((v,p)=>oldProd(p,v)),oldMinus=psi.map((v,p)=>oldProd(back[pinv[iso[p]]],v)),w=psi.map(v=>F[v%9]);
 for(let U of [psi,oldPlus,oldMinus])perm(U,27);
 for(let p=0;p<27;p++){if(w[p]!==M[oldMinus[p]%9]||Math.floor(oldPlus[p]/9)!==mod(w[p]+C0[oldPlus[p]%9]))throw Error("color");colorChecks+=2}
 for(let h=0;h<3;h++)for(let j=0;j<3;j++){perm([0,1,2].map(i=>V(h,i,j)),3);arrayChecks++}
 for(let h=0;h<3;h++)for(let i=0;i<3;i++){perm([0,1,2].map(j=>mod(B(i,j)-V(h,i,j))),3);arrayChecks++}
 for(let u=0;u<3;u++)for(let d=0;d<3;d++){perm([0,1,2].map(i=>{let h=mod(u-i),j=mod(i-d);return mod(h+V(h,i,j)-h*(i+d)+B(i,j)-k*Number(j+d>=3))}),3);arrayChecks++}
 for(let typ=0;typ<2;typ++){
  const me=typ?qm:dm,E=Array.from({length:8},(_,g)=>Array.from({length:8},(_,h)=>me(g,h))),I=E.map(r=>r.indexOf(0)),tt=T[typ],hh=pool[typ];
  let counts=new Uint8Array(8),delta=Array.from({length:3},()=>new Uint8Array(8));for(let r=0;r<3;r++){perm(hh[r],8);perm(hh[r].map((h,g)=>E[I[g]][h]),8);for(let g=0;g<8;g++){let h=hh[r][g],z=E[g][h],q=E[I[g]][h];delta[r][q]=mod(counts[z]++-r)}}if(counts.some(v=>v!==3))throw Error("pool");
  const mul=(a,b)=>E[a%8][b%8]+8*mult(Math.floor(a/8),Math.floor(b/8)),inv=a=>I[a%8]+8*pinv[Math.floor(a/8)];
  let f1=new Int16Array(216).fill(-1),f2=new Int16Array(216).fill(-1);
  for(let g=0;g<8;g++)for(let h=0;h<3;h++)for(let i=0;i<3;i++)for(let j=0;j<3;j++){
   let [y,z]=tt[g+8*h],v=V(h,i,j),a=g+8*pack(h,v,j),b=y+8*pack(-h+i,h-v-h*i+B(i,j)+z,i);if(f1[a]!==-1)throw Error("domain");f1[a]=b;
  }
  for(let p=0;p<27;p++)for(let g=0;g<8;g++){let r=w[p],y=hh[r][g],q=E[I[g]][y],z=oldProd(psi[p],9*delta[r][q]);f2[g+8*iso[p]]=y+8*iso[z]}
  for(let f of [f1,f2]){let p=[],q=[];for(let a=0;a<216;a++){let b=f[a];p.push(mul(a,b));q.push(mul(inv(a),b));}for(let R of [Array.from(f),p,q])perm(R,216);groups++;inputs+=216;}
 }
}
console.log(JSON.stringify({arrayChecks,isoChecks,colorChecks,groups,inputs,outputs:3*inputs,status:"PASS"}));
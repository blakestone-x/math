"use strict";
let state=123456789;function rnd(n){state=(Math.imul(state,1664525)+1013904223)>>>0;return state%n}
function pop(x){let k=0;while(x){k+=x&1;x>>=1}return k}
let fixtures=0,subsets=0,graphs=0;
for(let n=1;n<=5;n++)for(let rep=0;rep<100;rep++){
 const q=BigInt([2,3,4,5,7][rep%5]), sz=Array.from({length:n},()=>1+rnd(5)), A=Array.from({length:n},(_,i)=>Array.from({length:n},(_,j)=>i===j?1+rnd(3):rnd(3)));
 let m=1<<n, coef=Array(m).fill(1n), L=Array(m).fill(0n);
 for(let U=1;U<m;U++){
  let ex=0;
  // Eq6: each grade alpha is indicator of chosen sizes, beta is tail indicator
  for(let k=1;k<=5;k++){
   let v=Array.from({length:n},(_,i)=>((U>>i)&1)&&sz[i]===k?1:0), b=Array.from({length:n},(_,i)=>((U>>i)&1)&&sz[i]>=k?1:0);
   let e=(x)=>x.reduce((s,a,i)=>s+a*x[i]-x.reduce((z,c,j)=>z+a*A[i][j]*c,0),0);
   ex+=e(v)-e(b)+v.reduce((s,a,i)=>s+v.reduce((z,c,j)=>z+a*A[i][j]*c,0),0);
  }
  coef[U]=q**BigInt(ex);
  let bit=U&-U; L[U]=coef[U];
  for(let T=(U-1)&U;T;T=(T-1)&U)if(T&bit)L[U]-=L[T]*coef[U^T];
  let V=Array.from({length:n},(_,i)=>i).filter(i=>(U>>i)&1), E=[];
  for(let i of V)for(let j of V)if(i<j)E.push([i,j,q**BigInt((A[i][j]+A[j][i])*Math.min(sz[i],sz[j]))-1n]);
  let sum=0n;for(let g=0;g<1<<E.length;g++){let w=1n, reach=bit; for(let a=0;a<E.length;a++)if((g>>a)&1)w*=E[a][2];for(let j=0;j<n;j++)for(let a=0;a<E.length;a++)if((g>>a)&1){let [i,k]=E[a],pair=(1<<i)|(1<<k);if(reach&pair)reach|=pair}if(reach===U)sum+=w;graphs++;}
  let diag=V.reduce((x,i)=>x*q**BigInt(1+(A[i][i]-1)*sz[i]),1n);
  if(L[U]!==sum*diag)throw Error("mismatch");
  subsets++;
 }
 fixtures++;
}
console.log({fixtures,subsets,graphs});
function mul(a,b){let z=0;for(let i=0;i<2;i++)for(let j=0;j<2;j++){let v=0;for(let k=0;k<2;k++)v^=((a>>(2*i+k))&1)*((b>>(2*k+j))&1);z|=v<<(2*i+j)}return z}
let mats=Array.from({length:16},(_,i)=>i), G=mats.filter(a=>mats.some(b=>mul(a,b)===9&&mul(b,a)===9)),seen=new Set,abs=0,bricks=0;
for(let a of mats)for(let b of mats){let key=16*a+b;if(seen.has(key))continue;for(let g of G){let h=mats.find(h=>mul(g,h)===9&&mul(h,g)===9);seen.add(16*mul(mul(g,a),h)+mul(mul(g,b),h));}
let end=mats.filter(t=>mul(t,a)===mul(a,t)&&mul(t,b)===mul(b,t));
if(end.length===2)bricks++;
if(end.every(t=>((t&1)^((t>>3)&1))===0))abs++;
}
if(abs!==40||G.length!==6||seen.size!==256)throw Error("F2");
console.log({F2pairs:seen.size,abs,bricks,refined:32,difference:abs-32});

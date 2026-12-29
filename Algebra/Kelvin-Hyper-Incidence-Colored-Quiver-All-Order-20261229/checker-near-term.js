'use strict';
const gl=[];for(let x=0;x<512;x++){let col=[x&7,(x>>3)&7,(x>>6)&7],set=new Set;for(let s=0;s<8;s++){let v=0;for(let j=0;j<3;j++)if(s>>j&1)v^=col[j];set.add(v)}if(set.size===8)gl.push(col)}
const allowed=(i,j)=>i>0&&j>0&&i>=j;
function expected(A,B){for(let a=1;a<3;a++){for(let i=0;i<a;i++)if(A[a]>>i&1)return false;for(let j=0;j<3;j++)if((j===0||j>a)&&(B[a]>>j&1))return false;}return true;}
let autoTotal=0,autoGood=0,derTotal=0,derGood=0;
for(let A of gl)for(let B of gl){autoTotal++;let ok=true;for(let a=1;a<=2;a++)for(let b=1;b<=a;b++)for(let i=0;i<3;i++)for(let j=0;j<3;j++)if((A[a]>>i&1)&&(B[b]>>j&1)&&!allowed(i,j))ok=false;if(ok)autoGood++;if(ok!==expected(A,B))throw Error('automorphism');}
for(let a=0;a<512;a++)for(let b=0;b<512;b++){let A=[a&7,(a>>3)&7,(a>>6)&7],B=[b&7,(b>>3)&7,(b>>6)&7],ok=true;for(let i=1;i<3;i++)for(let j=1;j<=i;j++)for(let p=0;p<3;p++)for(let q=0;q<3;q++){if(allowed(p,q))continue;let v=(((A[i]>>p)&1)*(q===j))^(((B[j]>>q)&1)*(p===i));if(v)ok=false;}derTotal++;if(ok)derGood++;if(ok!==expected(A,B))throw Error('derivation')}
console.log({gl:gl.length,autoTotal,autoGood,derTotal,derGood});

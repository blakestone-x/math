"use strict";
const assert=require("node:assert/strict");
let cases=0,wins=0,losses=0;
function check(s,H,m){
 const L=100000,h=3000;
 const board=Array.from({length:m},(_,i)=>L+i+(i>m/2?2:0))
   .concat(H.map((p,j)=>p*L+[31,-19,43][j]));
 const P=H.reduce((a,b)=>a+b,0);
 assert(m>=s+P+1 && new Set(board).size===board.length);
 const sum=[0];
 for(let mask=1;mask<1<<board.length;mask++){
   const b=mask&-mask;sum[mask]=sum[mask^b]+board[31-Math.clz32(b)];
 }
 const memo=new Map;
 function f(mask,d){
   if(!mask)return -Math.sign(d);
   if(sum[mask]<d)return -1;
   const id=mask+":"+d;
   if(memo.has(id))return memo.get(id);
   let u=-1;
   for(let bmask=mask;bmask;bmask&=bmask-1){
     const b=bmask&-bmask,x=board[31-Math.clz32(b)],j=d-x;
     u=Math.max(u,j>0?f(mask^b,j):-f(mask^b,-j));
     if(u===1)break;
   }
   memo.set(id,u);return u;
 }
 const ans=f((1<<board.length)-1,s*L-h);
 assert.equal(ans,(m+P-s)%2===0?1:-1);
 cases++;if(ans===1)wins++;else losses++;
}
for(let s=1;s<=4;s++)for(let p=2;p<=4;p++)for(let q=p+1;q<=5;q++)
 for(let j=0;j<2;j++){const m=s+p+q+1+j;if(m<=14)check(s,[p,q],m);}
for(let s=1;s<=3;s++)for(const H of [[2,2,3],[2,3,4],[3,3,3]])
 for(let j=0;j<2;j++){const m=s+H.reduce((a,b)=>a+b,0)+1+j;if(m<=14)check(s,H,m);}
console.log({cases,wins,losses});
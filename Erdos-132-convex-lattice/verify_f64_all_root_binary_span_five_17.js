'use strict';
function assert(x,m='assertion failed'){if(!x)throw new Error(m);}
function fm(x,y){let r=0;while(y){if(y&1)r^=x;y>>=1;x<<=1;if(x&64)x^=67;}return r;}
function pow(x,n){let r=1;while(n){if(n&1)r=fm(r,x);n>>=1;x=fm(x,x);}return r;}
const F=Array.from({length:64},(_,i)=>i);
const m=F.map(x=>Uint8Array.from(F,y=>fm(x,y)));
const F4=F.filter(x=>pow(x,4)===x),F8=F.filter(x=>pow(x,8)===x);
const iv=F.map(x=>x?pow(x,62):0), transforms=F.map(r=>Array.from({length:6},(_,j)=>F.map(x=>pow(m[x][iv[r]],1<<j))));
function tr(x){let t=0;for(let i=0;i<6;i++){t^=x;x=m[x][x];}assert(t<2);return t;}
for(const x of F.slice(1))assert(m[x][iv[x]]===1,'field inverse');
assert(F4.length===4&&F8.length===8);
const H=F.filter(x=>tr(x)===0);
assert(H.length===32);
const xs=[0],basis=[];
for(const x of H)if(!xs.includes(x)){
 basis.push(x);
 const j=xs.length;
 for(let i=0;i<j;i++)xs.push(xs[i]^x);
}
assert(basis.length===5 && xs.length===32);
const ys=[0],attempts=Array(6).fill(0),survived=Array(6).fill(0);
const byHue={}; let unique=0;
function dfs(j,low,high,n){
 survived[j]++;
 if(j===5){
  byHue[n]=(byHue[n]||0)+1;
  const R=F.slice(1).filter(x=>x<32?(low>>>x&1):(high>>>(x-32)&1));
  assert(n===R.length);
  assert(ys.every((y,i)=>y===pow(xs[i],8)),'a distinct map survived');
  assert(R.join()===F8.slice(1).join(),'wrong unique product image');
  unique++;
  return;
 }
 const b=1<<j;assert(ys.length===b);
 for(const y of H){
   if(ys.includes(y))continue;
   attempts[j+1]++;
   let l=low,h=high,k=n;
   for(let i=0;i<b;i++){
      const q=m[xs[b+i]][ys[i]^y];assert(q);
      if(q<32){if(!(l>>>q&1)){l|=1<<q;k++;}}
      else if(!(h>>>(q-32)&1)){h|=1<<(q-32);k++;}
      if(k>8)break;
   }
   if(k>8)continue;
   for(let i=0;i<b;i++)ys.push(ys[i]^y);
   dfs(j+1,l,h,k);
   ys.length=b;
 }
}
dfs(0,0,0,0);
assert(basis.join()==='1,2,4,8,16');
assert(attempts.join()==='0,31,930,26040,624960,5040');
assert(survived.join()==='1,31,930,26040,315,1');
assert(unique===1&&byHue[7]===1);
console.log(JSON.stringify({basis,attempts,survived,byHue,unique:'x^8 on trace-zero space'}));

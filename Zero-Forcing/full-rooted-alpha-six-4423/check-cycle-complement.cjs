'use strict';
// Exact coefficient guard. Base 2^32 packing; total coefficient <=2^21.
const B=32n,z=1n<<B,mask=z-1n,p=[1n,1n+z];
for(let n=2;n<=30;n++)p[n]=p[n-1]+z*p[n-2];
const pop=x=>{let y=0;while(x){x&=x-1;y++}return y};
function states(r,g){
 const N=(1<<r)-1, out=[];
 for(let m=0;m<=N;m++){
  let f=z**BigInt(pop(m));
  for(let i=0;i<=r;i++){
   let t=g>>i&1,a=i>0?(m>>(i-1)&1):0,d=i<r?(m>>i&1):0;
   if(i>0&&i<r&&a&&d&&!t){f=0n;break}
   if(t&&!a&&!d)f*=1n+z;
  }
  if(f)out.push([m,f]);
 }
 return out;
}
let profiles=0,checks=0,min=1000000n;
function check(F,target){
 let v=F,t=target;
 while(t){const d=(v&mask)-(t&mask);if(d<0n)throw Error('negative coefficient');min=d<min?d:min;checks++;v>>=B;t>>=B}
 profiles++;
}
function patterns(b,r){
 const N=(1<<r)-1;let out=[],sets=[],d=4-b;
 for(let u=1;u<=N;u++)if(pop(u)==d)sets.push(u);
 function rec(arr,i){
  if(arr.length==b){
   let u=arr.reduce((a,v)=>a|v,0);
   out.push({arr:arr.slice(),u,pol:Array.from({length:N+1},(_,m)=>{
    let f=1n;
    for(let k=1;k<(1<<b);k++){
     let j=pop(k),ok=true;
     for(let i=0;i<b;i++)if(k>>i&1){let w=b-j,q=pop(arr[i]&m);if(d-q+w<2){ok=false;break}}
     if(ok)f+=z**BigInt(j)
    }return f
   })});return;
  }
  for(let j=i;j<sets.length;j++){arr.push(sets[j]);rec(arr,j);arr.pop()}
 }
 rec([],0);return out;
}
for(let b=1;b<=3;b++)for(let c=b;c<=3;c++)for(let r=1;r<=b*(4-b)+c*(4-c);r++){
 let N=(1<<r)-1,A=patterns(b,r),C=b==c?A:patterns(c,r),types=[];
 for(let i=0;i<A.length;i++)for(let j=b==c?i:0;j<C.length;j++)if((A[i].u|C[j].u)==N)types.push([A[i],C[j]]);
 if(!types.length)continue;
 for(let g=0;g<1<<(r+1);g++){
  let s=r+pop(g),target=p[s+b+c],st=states(r,g);
  for(const [a,cx] of types){let F=0n;for(const [m,f] of st)F+=f*a.pol[m]*cx.pol[m];check(F,target)}
 }
}
console.log('disconnected',profiles,checks,String(min));
if(profiles!==772092||checks!==6568897||min!==0n)throw Error('replay count mismatch');
profiles=0;checks=0;min=1000000n;
for(let a=1;a<=2;a++)for(let b=1;b<=3;b++)for(let t=1;t<=b;t++){
 let n=a+b+1,H=Array(n).fill(0),edge=(i,j)=>{H[i]|=1<<j;H[j]|=1<<i};
 for(let i=0;i<=a;i++)for(let j=0;j<i;j++)edge(i,j);
 for(let i=a+1;i<n;i++)for(let j=a+1;j<i;j++)edge(i,j);
 for(let i=a+1;i<=a+t;i++)edge(0,i);
 let d=H.map(v=>Math.max(0,3-pop(v))),sum=d.reduce((x,y)=>x+y,0);
 for(let r=Math.max(...d);r<=sum;r++){
  let N=(1<<r)-1,S=[[],[],[],[]];
  for(let k=0;k<=N;k++)if(pop(k)<=3)S[pop(k)].push(k);
  let patterns=[];
  function rec(arr,u){
   let i=arr.length;if(i==n){if(u==N)patterns.push(arr.slice());return}
   let lower=0;
   if(i>=2&&i<=a)lower=arr[i-1];
   if(i>=a+2&&i<=a+t)lower=arr[i-1];
   if(i>=a+t+2)lower=arr[i-1];
   for(const v of S[d[i]])if(v>=lower){arr.push(v);rec(arr,u|v);arr.pop()}
  }
  rec([],0);
  let pols=patterns.map(arr=>Array.from({length:N+1},(_,m)=>{
   let f=1n;
   for(let k=1;k<(1<<n);k++){
    let ok=true;
    for(let i=0;i<n;i++)if(k>>i&1){let w=pop(H[i]&~k),q=pop(arr[i]&~m);if(w+q<2){ok=false;break}}
    if(ok)f+=z**BigInt(pop(k))
   }return f
  }));
  for(let g=0;g<1<<(r+1);g++){
   let s=r+pop(g),target=p[s+n],st=states(r,g);
   for(let i=0;i<patterns.length;i++){let F=0n;for(const [m,f] of st)F+=f*pols[i][m];check(F,target)}
  }
 }
}
console.log('articulation',profiles,checks,String(min));
if(profiles!==72480||checks!==528970||min!==0n)throw Error('replay count mismatch');

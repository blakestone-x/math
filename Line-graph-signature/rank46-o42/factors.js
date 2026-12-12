"use strict";
function four(max){
 const C=Array.from({length:max+1},()=>Array(30).fill(-999)),B=C.map(x=>x.slice());
 for(let o=0;o<=max;o++){B[o][0]=C[o][0]=0;
 for(let r=1;r<25;r++){const min=r===1?4:r===2?5:Math.max(6,2*(r-1));
 if(o>=min){const basic=r<=2?1:r===3?2:r===5?3:Math.floor(2*(r-1)/3);
 C[o][r]=Math.max(basic,(o>=4&&r>=3&&B[o-4][r-2]>=0)?1+B[o-4][r-2]:-999);}
 if(o)C[o][r]=Math.max(C[o][r],C[o-1][r]);B[o][r]=C[o][r];
 for(let j=1;j<r;j++)for(let v=4;v<=o-4;v++)if(C[v][j]>=0&&B[o-v][r-j]>=0)B[o][r]=Math.max(B[o][r],C[v][j]+B[o-v][r-j]);
 }}return {B,C};}
const {C}=four(42), raw=a=>Math.ceil(5*a/19);
const strict=new Map(Object.entries({15:5,18:6,19:6,22:7,26:8,30:9,33:10,34:10,37:11,38:11,41:12,45:13,49:14,52:15,53:15,56:16,57:16,60:17,63:18,64:18,67:19,68:19,71:20,72:20,75:21,76:21,78:22}).map(([x,y])=>[+x,y]));
const caps=new Map(Object.entries({15:4,18:0,19:4,22:0,26:4,30:4,33:0,34:4,37:4,38:4,41:4,45:4,49:4,52:4,53:4,56:4,57:4,60:4,63:4,64:4,67:4,68:3,71:2,72:1,75:1,76:0,78:0}).map(([x,y])=>[+x,y]));
function feasible(a){
 for(let n=1;2*n<=a+1;n++){
  const m=4*n-a-1;
  if(m>=n-1&&m<=Math.min(2*n,Math.floor(n*n/4)))return true;
 }
 return false;
}
for(const a of [26,30,37,41,45,52,53,56,63,64,67,68,71,75,78]){
 const goal=strict.get(a), p=caps.get(a), bad=[],sub=[];
 for(let cut=0;cut<=1;cut++)for(let b=3;b<=(a-cut)/2;b++){
   const c=a-cut-b;
   if(!feasible(b)||!feasible(c)||raw(b)+raw(c)>=goal)continue;
   if(cut&&raw(b)+raw(c)===goal-1&&raw(b+2)>raw(b)&&raw(c+2)>raw(c))continue;
   if(cut&&b===3)continue; // a singleton cannot have two incidences to x.
   if(cut&&b===11&&(a===63||a===67||a===78)){
     if(!strict.has(c+2)||strict.get(c+2)+3<goal||caps.get(c+2)<p)throw Error([a,b,c,"square"]);
     bad.push([cut,b,c,"square"]);continue;
   }
   if(raw(b)+raw(c)!==goal-1)throw Error([a,b,c,"too far"]);
   for(let i=0;i<=p;i++)if(![ [b,i],[c,p-i] ].some(([k,h])=>strict.has(k)&&strict.get(k)>raw(k)&&caps.get(k)>=h))throw Error([a,b,c,p,i]);
   bad.push([cut,b,c]);
 }
 for(let n=1;n<=40;n++){
   const m=4*n-a-1,r=m-n+1;
   if(n<=m&&2*m<=3*n){
      const f=n-C[n][r];if(C[n][r]<0||f<goal)throw Error([a,n,m,r,f]);sub.push(f);
   }
 }
 console.log(a,JSON.stringify(bad),sub.join(","));
}

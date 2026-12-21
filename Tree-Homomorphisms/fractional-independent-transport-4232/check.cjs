'use strict';const assert=require('node:assert/strict');let edges=0;
for(let m=3;m<=249;m+=2){
 const a=(m-1)/2, v=Array(m+1).fill(0), e=Array(m).fill(0);
 for(let i=1;i<m;i++){
  const k=i%2?(i+1)/2:(m+1-i)/2, j=i%2?i+2:i-2;
  v[i]+=k;v[j]-=k;e[i%2?i:i-1]-=k;e[i%2?i+1:i-2]+=k;
 }
 assert(v[0]===-a&&v[m]===-a&&v.slice(1,m).every(x=>x===1));
 for(let i=0;i<m;i++){assert(e[i]===(i%2?-a-1:a));edges++}
}
console.log({edges});
'use strict';
const assert=require('node:assert/strict');
// Exact coarsest-level screens over F25 = F5[e]/(e^2-2).
const N=25,mod=x=>(x%5+5)%5,pts=Array.from({length:N},(_,i)=>[i%5,Math.floor(i/5)]);
const c=(a,b)=>mod((a[0]-b[0])**2+3*(a[1]-b[1])**2)-1;
const q=pts.map(a=>pts.map(b=>c(a,b)));
const mul=(a,b)=>mod((a%5)*(b%5)+2*(a/5|0)*(b/5|0))+5*mod((a%5)*(b/5|0)+(a/5|0)*(b%5));
const sub=(a,b)=>mod((a%5)-(b%5))+5*mod((a/5|0)-(b/5|0));
const inv=Array.from({length:N},(_,i)=>pts.findIndex((_,j)=>mul(i,j)===1));
function canon(D){
 let own=D.reduce((x,y)=>x|(1<<y),0);
 for(let a of D)for(let b of D)if(a!==b){
   let sc=inv[sub(b,a)],mask=0;
   for(let v of D)mask|=1<<mul(sc,sub(v,a));
   if(mask<own)return false;
 }
 return true;
}
function scan(k){
 const D=k===1?[0]:[0,1],S=[],E=[0,0,0,0],DD=[0,0,0,0];
 let hist={},n=0,positive=0,squareRestricted=0,maxAfterSquare=0,linePositive=0,canonicalSets=0,deep=17-2*k;
 function scanS(){
  const avail=Array.from({length:N},(_,i)=>i).filter(i=>!D.includes(i));
  const dE=q.map(r=>{let v=[0,0,0,0];for(let a of D)if(r[a]>=0)v[r[a]]+=2;return v;});
  E.fill(0);DD.fill(0);
  for(let i=0;i<k;i++)for(let j=0;j<i;j++){E[q[D[i]][D[j]]]+=4;DD[q[D[i]][D[j]]]++;}
  function rec(pos){
    if(S.length===deep){
       n++;
       const b=(E[0]/18|0)+(E[1]/18|0)+(E[2]/18|0)+(E[3]/18|0);
       hist[b]=(hist[b]||0)+1;
       if(b>=7&&E.every(x=>x===0||x>=18)){
         positive++;
         if(DD.every((v,i)=>v===0||E[i]>=36)){
           squareRestricted++;
           maxAfterSquare=Math.max(maxAfterSquare,...E);
           if(D.every(x=>x<5))linePositive++;
         }
       }
       return;
    }
    for(let z=pos;z<=avail.length-(deep-S.length);z++){
      let j=avail[z],r=q[j],v=dE[j];
      for(const i of S)E[r[i]]++;
      E[0]+=v[0];E[1]+=v[1];E[2]+=v[2];E[3]+=v[3];
      S.push(j);rec(z+1);S.pop();
      E[0]-=v[0];E[1]-=v[1];E[2]-=v[2];E[3]-=v[3];
      for(const i of S)E[r[i]]--;
    }
  }
  rec(0);
 }
 function recD(pos){
  if(D.length===k){if(canon(D)){canonicalSets++;scanS();}return;}
  for(let z=pos;z<=N-(k-D.length);z++){
    D.push(z);recD(z+1);D.pop();
  }
 }
 recD(k===1?1:2);return {k,canonicalSets,n,hist,positive,squareRestricted,maxAfterSquare,linePositive};
}

function complement(triple){
 const T=[],E=[27,27,27,27],hist={};let n=0;
 const len=triple?10:8;
 function rec(pos){
   if(T.length===len){n++;let c=E.reduce((s,a)=>s+Math.floor(a/18),0);hist[c]=(hist[c]||0)+1;return;}
   for(let j=pos;j<=N-(len-T.length);++j){
     const r=q[j];
     for(let i of T)E[r[i]]++;
     if(triple)E[r[0]]-=2;
     T.push(j);rec(j+1);T.pop();
     if(triple)E[r[0]]+=2;
     for(let i of T)E[r[i]]--;
   }
 }
 rec(triple?1:0);return {n,hist};
}
const plain=complement(false),triple=complement(true);
assert.deepEqual(plain,{n:1081575,hist:{4:333375,5:710100,6:38100}});
assert.deepEqual(triple,{n:1961256,hist:{4:364200,5:1346352,6:250704}});
console.log({plain,triple});
const dScan=[1,2,3,4,5,6,7,8].map(scan);
assert.deepEqual(dScan.map(x=>[x.canonicalSets,x.n,x.positive,x.squareRestricted,x.linePositive]),[
 [1,1307504,0,0,0],[1,1144066,0,0,0],[5,3527160,0,0,0],
 [25,7348250,5,5,0],[92,7131840,332,79,0],[307,3569796,441,12,0],
 [813,663408,167,0,0],[1825,31025,47,0,0]
]);
assert(dScan.every(x=>x.maxAfterSquare<54));
console.log({dScan});

// Partition census once at least one frequent color occurs below the root level.
// cap uses the known 2-distance / few-distance / rare-core bounds.
const cap=[1,3,4,7,9,11,12,13,17],C=[];
function census(rem,mx,P){
 if(rem===0){
  if(P.length<2)return;
  const deeper=P.reduce((s,a)=>s+a*(a-1)/2,0);
  for(let k=1;k<=7;++k)for(let d=0;d<=1;++d){
   if(P[0]>cap[k+d]||deeper<18*k+4*d||deeper>18*k+6+4*d)continue;
   C.push([P.slice(),k,d]);
  }
  return;
 }
 for(let j=Math.min(rem,mx);j>=1;--j){P.push(j);census(rem-j,j,P);P.pop();}
}
census(17,17,[]);
assert.deepEqual(C,[
 [[9,8],3,1],[[7,7,3],2,1],[[7,7,2,1],2,1],[[7,7,1,1,1],2,1],
 [[7,6,4],2,1],[[7,5,5],2,1],[[6,6,5],2,1],
 [[4,4,4,4,1],1,1],[[4,4,4,3,2],1,1]
]);
function rootScan([w,k,d]){
 assert.equal(d,1);
 const A=[0,1],hist={};let count=0,valid=0,maxE=0;
 function visit(){
   if(A.length===w.length){
      count++;const E=[0,0,0,0],lo=[0,0,0,0];
      for(let i=0;i<w.length;++i)for(let j=0;j<i;++j){
        let s=q[A[i]][A[j]];E[s]+=w[i]*w[j];
        lo[s]=Math.max(lo[s],w[i]>1&&w[j]>=9?3:w[i]>1&&w[j]>=3?2:1);
      }
      let up=E.map(a=>Math.floor(a/18));
      if(up.some((a,i)=>a<lo[i])||lo.reduce((a,b)=>a+b,0)>7-k||up.reduce((a,b)=>a+b,0)<7-k)return;
      valid++;
      maxE=Math.max(maxE,...E);
      const key=E.slice().sort((a,b)=>a-b).join(',');hist[key]=(hist[key]||0)+1;
      return;
   }
   for(let i=2;i<25;++i)if(!A.includes(i)){A.push(i);visit();A.pop();}
 }
 visit();return {w,k,count,valid,maxE,hist};
}
const high=C.map(rootScan);
assert.deepEqual(high.map(x=>x.valid),[1,2,0,0,2,2,5,54,18]);
assert(high.slice(7).every(x=>x.maxE<72));
console.log({high});

const lattices=[
 [[0,0],[1,0],[0,1],[-1,1],[-1,0],[0,-1],[1,-1],[1,1],[-1,2]],
 [[0,0],[1,0],[0,1],[-1,1],[1,-1],[1,1],[-1,0],[2,-1],[0,2]]
];
function triangles(P){
 let norm={},det={};
 for(let i=0;i<9;++i)for(let j=0;j<i;++j){
   let u=P[i][0]-P[j][0],v=P[i][1]-P[j][1],q=u*u+u*v+v*v;
   norm[q]=(norm[q]||0)+1;
   for(let k=0;k<j;++k){
     let u2=P[k][0]-P[j][0],v2=P[k][1]-P[j][1],d=Math.abs(u*v2-v*u2);
     det[d]=(det[d]||0)+1;
   }
 }
 return {norm,det};
}
const T=lattices.map(triangles);
assert.deepEqual(T,[
 {norm:{1:16,3:9,4:7,7:4},det:{0:7,1:33,2:30,3:5,4:8,5:1}},
 {norm:{1:15,3:9,4:6,7:6},det:{0:6,1:34,2:27,3:6,4:7,5:3,7:1}}
]);
console.log({T});

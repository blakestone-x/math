#!/usr/bin/env node
"use strict";
const assert=require("assert");
const p=7n,M=p**5n,S=p**4n;
function inv(a){
  let [x,y,u,v]=[(a%M+M)%M,M,1n,0n];
  while(y){let q=x/y;[x,y,u,v]=[y,x%y,v,u-q*v];}
  assert.equal(x,1n); return (u%M+M)%M;
}
function mod(x){return (x%M+M)%M;}
function pow(x,n){let r=1n;while(n){if(n%2n)r=mod(r*x);x=mod(x*x);n/=2n;}return r;}
function poly(a,b,s){
  if(s===1) return a*(1n+2n*b+2n*b*b)+a*a*(4n+2n*b+4n*b*b)+a**3n*(1n+3n*b)+a**4n;
  return a*(6n+5n*b+5n*b*b)+a*a*(6n+6n*b+4n*b*b)+a**3n*(2n+3n*b)+a**4n;
}
function evaluate(a,b,s){
  let x=1n;
  for(let t=1n;t<7n*b;t++)if(t%p)x=mod(x*(1n-7n*a*inv(t)));
  let z=0n;
  for(let j=0n;j<7n;j++){
    if(j)x=mod(x*(1n-7n*a*inv(7n*b+j)));
    z=mod(z+(j%2n?-1n:1n)*(s===1?x:inv(x)));
  }
  let gain=pow(2n,6n*a);
  return mod(z-(s===1?gain:inv(gain)));
}
let tests=0;
for(let a=0n;a<7n;a++)for(let b=0n;b<7n;b++)for(let s of [1,-1]){
  assert.equal(evaluate(a,b,s),mod(S*poly(a,b,s))); tests++;
}
function bin(n,k){let x=1n;for(let j=1n;j<=k;j++)x=x*(n-j+1n)/j;return x;}
const table={};
for(let u=1n;u<=6n;u++)for(let e of [1n,3n,5n]){
  let t=[0n,0n,0n];
  for(let j=0n;j<u;j++){
    let w=bin(u-1n,j)**e;
    t[0]+=w;t[1]+=w*poly(u,j,1);t[2]+=w*poly(u,j,-1);
  }
  table[String(u)+":"+String(e)]=t.map(x=>Number(x%p));
}
assert.deepEqual(table["4:3"],[0,1,0]);
console.log("Depth-one exact polynomial grid cells:",tests);
console.log("Local (weight,+1 digit,-1 digit):",JSON.stringify(table));

function fullRow(n,r){
 let x=1n,t=1n;for(let j=1;j<=n;j++){x=x*BigInt(n+1-j)/BigInt(j);t=mod(t+pow(x,r));}return t;
}
let literal=0;
for(const A of [4,11,18,25,32,53,74,102,151]){
 for(const r of [15n,57n,99n,141n]){
  if(r%6n!==3n||r%7n!==1n)continue;
  const a=BigInt(A);
  assert.equal(mod(fullRow(7*A-1,r)-pow(2n,6n*a*r)*fullRow(A-1,r)),
               mod(S*fullRow(Math.floor(A/7),r)));
  literal++;
 }
}
console.log("Independent literal full-row cases:",literal);

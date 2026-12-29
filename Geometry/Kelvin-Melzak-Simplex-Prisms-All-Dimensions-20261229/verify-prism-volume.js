"use strict";
const assert=require("node:assert/strict");
const add=(a,b)=>a.map((x,i)=>x+b[i]),sub=(a,b)=>a.map((x,i)=>x-b[i]),mul=(a,s)=>a.map(x=>x*s);
const cross=(a,b)=>[a[1]*b[2]-a[2]*b[1],a[2]*b[0]-a[0]*b[2],a[0]*b[1]-a[1]*b[0]],dot=(a,b)=>a.reduce((x,v,i)=>x+v*b[i],0n),det=(a,b,c)=>dot(a,cross(b,c)),abs=x=>x<0n?-x:x;
let tests=0,nonparallel=0;
for(let a=1n;a<=4n;a++)for(let b=1n;b<=4n;b++)for(let h=1n;h<=4n;h++)for(let lx=-2n;lx<=2n;lx++)for(let ly=-2n;ly<=2n;ly++)for(let lz=-1n;lz<=1n;lz++){
 let V0=[[0n,0n,0n],[a,0n,0n],[0n,b,0n]],raw=V0.concat(V0.map(v=>add(v,[1n,-1n,h]))),l=[lx,ly,lz],ds=raw.map(v=>40n+dot(l,v));assert(ds.every(x=>x>0n));let C=ds.reduce((x,y)=>x*y,1n),V=raw.map((v,i)=>mul(v,C/ds[i]));
 let center=V.reduce(add,[0n,0n,0n]),faces=[[0,1,2],[3,4,5],[0,1,4,3],[1,2,5,4],[2,0,3,5]],faceSum=0n;
 for(let face of faces){let a0=V[face[0]],u=sub(V[face[1]],a0),v=sub(V[face[2]],a0),normal=cross(u,v),inward=sub(center,mul(a0,6n));let sign=dot(normal,inward)>0n?-1n:1n; for(let i=1;i<face.length-1;i++)faceSum+=sign*det(a0,V[face[i]],V[face[i+1]])}
 let U0=sub(V[1],V[0]),W0=sub(V[2],V[0]),U1=sub(V[4],V[3]),W1=sub(V[5],V[3]),d=add(add(sub(V[3],V[0]),sub(V[4],V[1])),sub(V[5],V[2]));
 let simp=det(U0,W0,d)+det(add(U0,U1),add(W0,W1),d)+det(U1,W1,d);
 assert.equal(abs(simp),6n*abs(faceSum));
 if(cross(cross(U0,W0),cross(U1,W1)).some(x=>x!==0n))nonparallel++;
 tests++;
}
console.log(JSON.stringify({tests,nonparallel,failures:0}));

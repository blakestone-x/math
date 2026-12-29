"use strict";
let count=0,valid=0,regular=0,invalid=0;
for(let d=1;d<=4;d++){const n=1<<d;for(let a=1;a<n;a++)for(let b=1;b<n;b++)for(let c=1;c<n;c++)for(let e=1;e<n;e++){count++; let A=new Set([0,a,b,a^b]),B=new Set([0,c,e,c^e]);let intersection=[...A].filter(x=>B.has(x)).length;let pass=a!==b&&c!==e&&intersection===1;let span=new Set([0]);for(let x of [a,b,c,e])for(let y of [...span])span.add(x^y);let indep=span.size===16;if(pass!==indep)throw Error("bad");if(pass){valid++;if(d!==4)throw Error("bad d");let map=[];for(let m=0;m<16;m++){let x=0,y=0;for(let i=0;i<4;i++)if(m>>i&1){x^=[a,b,c,e][i];y^=[b,a,e,c][i]}map[x]=y}for(let x=0;x<16;x++)for(let s=0;s<2;s++){let adj=[[(x^(s?b:a)),s],[x,s^1],[(x^(s?e:c)),s]];for(let i=0;i<3;i++){let [z,t]=adj[i];let x2=map[x],s2=s^1;let check=i===0?[x2^(s2?b:a),s2]:i===1?[x2,s2^1]:[x2^(s2?e:c),s2];if(map[z]!==check[0]||(t^1)!==check[1])throw Error("not regular");regular++}}}else invalid++;}}
console.log({count,valid,invalid,regular});
let cases=0,flags=0,diams=0,reg=0,nonreg=0;
for(let d=2;d<=6;d++){
 const mod=[0,0,7,11,19,37,67][d],n=1<<d;
 function mul(x,y){let z=0;while(y){if(y&1)z^=x;y>>=1;x<<=1;if(x&n)x^=mod}return z}
 for(let a=2;a<n;a++){
 let pw=[1],x=a;while(x!==1){pw.push(x);x=mul(x,a);if(pw.length>=n)throw Error("not field")}
 let K=new Set([0]);for(let x of pw)for(let y of [...K])K.add(x^y);let k=K.size,t=pw.length;let A=[...K],idx=new Map(A.map((x,i)=>[x,i]));
 const N=2*k*t;
 const id=(b,u,s)=>2*(idx.get(b)*t+u)+s;
 function adj(f,i){let s=f&1,j=f>>1,u=j%t,b=A[(j-u)/t];if(i===0)return id(b^1,u,s);if(i===2)return f^1;let u2=(u+(s?t-1:1))%t;return id(mul(b,s?pw[t-1]:a),u2,s^1)}
 let seen=new Uint8Array(N),Q=[0];seen[0]=1;for(let f of Q)for(let i=0;i<3;i++){let g=adj(f,i);if(adj(g,i)!==f||g===f)throw Error("involution");if(!seen[g]){seen[g]=1;Q.push(g)}}if(Q.length!==N)throw Error("conn")
 function comps(colors){let idv=new Int32Array(N).fill(-1),c=0,sz=[];for(let f=0;f<N;f++)if(idv[f]<0){let Q=[f];idv[f]=c;for(let g of Q)for(let i of colors){let h=adj(g,i);if(idv[h]<0){idv[h]=c;Q.push(h)}}sz.push(Q.length);c++}return [idv,sz]}
 let [V,vs]=comps([1,2]),[E,es]=comps([0,2]),[F,fs]=comps([0,1]);if(vs.length!==k||!vs.every(z=>z===2*t)||es.length!==k*t/2||!es.every(z=>z===4)||fs.length!==k*t/4||!fs.every(z=>z===8))throw Error("sizes")
 let VF=new Map();for(let f=0;f<N;f++){let key=V[f]*fs.length+F[f];VF.set(key,(VF.get(key)||0)+1)}
 for(let z of VF.values()){if(z!==2)throw Error("diamond");diams++}
 let y=a,regular=false;for(let i=0;i<d;i++){if(y===pw[t-1])regular=true;y=mul(y,y)}if(regular)reg++;else nonreg++;
 cases++;flags+=N;
 }
}
console.log({cases,flags,diams,reg,nonreg});

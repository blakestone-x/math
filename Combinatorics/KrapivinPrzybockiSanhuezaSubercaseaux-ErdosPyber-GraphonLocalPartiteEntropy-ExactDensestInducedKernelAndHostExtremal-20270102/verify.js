"use strict";
const A=(x,m)=>{if(!x)throw Error(m||"assert");};
let seed=20270102;function rng(){seed=(Math.imul(seed,1664525)+1013904223)>>>0;return seed;}
function* comb(v,k,s=0,p=[]){if(!k){yield p;return;}for(let i=s;i<=v.length-k;i++)yield* comb(v,k-1,i+1,p.concat(v[i]));}
let flows=0,demands=0,cuts=0,cornerCases=0,gridPoints=0;
for(let d=2;d<=4;d++)for(let q=d;q<=7;q++)for(let rep=0;rep<20;rep++){
 let sizes=Array.from({length:q},()=>1+rng()%4), U=[];
 for(let a of comb(Array.from({length:q},(_,i)=>i),d)){
   let w=BigInt(rng()%4);for(let i of a)w*=BigInt(sizes[i]);U.push({a,w,mask:a.reduce((m,i)=>m|1<<i,0)});}
 let num=0n,den=1n;
 for(let S=1;S<1<<q;S++){let z=U.reduce((x,u)=>x+((u.mask&S)===u.mask?u.w:0n),0n),a=0n;
   for(let i=0;i<q;i++)if(S>>i&1)a+=BigInt(sizes[i]);if(z*den>num*a){num=z;den=a;}cuts++;}
 let n=2+U.length+q,src=0,sink=n-1,cap=Array.from({length:n},()=>Array(n).fill(0n)),total=0n;
 for(let j=0;j<U.length;j++){cap[src][1+j]=U[j].w*den;total+=cap[src][1+j];}
 for(let j=0;j<U.length;j++)for(let i of U[j].a)cap[1+j][1+U.length+i]=total;
 for(let i=0;i<q;i++)cap[1+U.length+i][sink]=num*BigInt(sizes[i]);
 let flow=0n;
 while(true){let pred=Array(n).fill(-1),queue=[src];pred[src]=src;
   for(let k=0;k<queue.length&&pred[sink]<0;k++){let x=queue[k];for(let y=0;y<n;y++)if(cap[x][y]>0n&&pred[y]<0){pred[y]=x;queue.push(y);}}
   if(pred[sink]<0)break;let f=total;for(let y=sink;y!==src;y=pred[y])if(cap[pred[y]][y]<f)f=cap[pred[y]][y];
   for(let y=sink;y!==src;y=pred[y]){cap[pred[y]][y]-=f;cap[y][pred[y]]+=f;}flow+=f;
 }
 A(flow===total,"Hall flow failed");
 for(let j=0;j<U.length;j++){let f=U[j].a.reduce((x,i)=>x+cap[1+U.length+i][1+j],0n);A(f===U[j].w*den);demands++;}
 for(let i=0;i<q;i++)A(cap[sink][1+U.length+i]<=num*BigInt(sizes[i]));
 flows++;
}
for(let d=2;d<=4;d++)for(let t=2;t<=4;t++)for(let rep=0;rep<30;rep++){
 let alpha=Array.from({length:t},()=>1+rng()%4), seq=[];
 function gen(a){if(a.length===d){seq.push(a);return;}for(let i=0;i<t;i++)gen(a.concat(i));}gen([]);
 let coeff=new Map();for(let a of seq){let k=a.slice().sort((x,y)=>x-y).join(",");if(!coeff.has(k))coeff.set(k,BigInt(rng()%5));}
 function value(x){let n=0n;for(let a of seq){let z=coeff.get(a.slice().sort((x,y)=>x-y).join(","));for(let i of a)z*=BigInt(x[i]);n+=z;}return [n,BigInt(x.reduce((s,a)=>s+a,0))];}
 let bn=0n,bd=1n;
 for(let S=1;S<1<<t;S++){let [n,m]=value(alpha.map((a,i)=>S>>i&1?a:0));if(n*bd>bn*m){bn=n;bd=m;}}
 function grid(x){if(x.length===t){let [n,m]=value(x);A(n*bd<=bn*m,"corner maximum");gridPoints++;return;}for(let j=0;j<=alpha[x.length];j++)grid(x.concat(j));}grid([]);cornerCases++;
}
console.log("PASS flow_cases="+flows+" demands="+demands+" subset_cuts="+cuts+" corner_cases="+cornerCases+" grid_points="+gridPoints);

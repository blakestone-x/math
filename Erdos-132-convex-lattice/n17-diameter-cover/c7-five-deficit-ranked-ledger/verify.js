"use strict";
const assert=require("node:assert/strict");
const N=7,D=5;
const canon=w=>{const s=w.join("");return [s,s.split("").reverse().join("")].every(t=>Array.from({length:N},(_,i)=>t.slice(i)+t.slice(0,i)).every(u=>u>=s));};
const dominated=(a,b)=>a[0]<=b[0]&&a[1]<=b[1]&&(a[0]<b[0]||a[1]<b[1]);
const states=[];for(let a=0;a<=2;a++)for(let b=a;b<=2;b++)for(let c=b;c<=2;c++)for(let d=c;d<=2;d++)for(let e=d;e<=2;e++)states.push([a,b,c,d,e]);
const totals=[0,0,0,0], types=new Map(), counts=new Map();
function run(w){
 if(!canon(w))return;
 totals[0]++;
 const wt=Array(D).fill(0);for(const i of w)wt[i]++;
 const hull=states.filter(z=>z.reduce((s,x,i)=>s+x*wt[i],0)<6);
 const pairs=[...new Set(w.map((x,j)=>{const y=w[(j+1)%N];return Math.min(x,y)*D+Math.max(x,y);} ))].sort((a,b)=>a-b).map(k=>[Math.floor(k/D),k%D]);
 const n=pairs.length, pre=new Set(), keep=new Set();
 // H is the largest novel level, necessarily above all old side labels.
 // X is an optional second novel label, inserted in any gap before H.
 for(let gap=0;gap<=D;gap++){
   const levels=Array.from({length:D},(_,k)=>String(k));
   levels.splice(gap,0,"X");levels.push("H");
   const targets=levels.map(x=>x==="H"?D:x==="X"?gap:Number(x));
   const oldIndex=Array.from({length:D},(_,i)=>levels.indexOf(String(i)));
   const labels=Array(n).fill(-1);
   function visit(k,st,hasHigh,hasExtra){
     if(k===n){
       if(!hasHigh)return;
       const key=(hasExtra?gap:"none")+":"+labels.map(x=>levels[x]).join("");
       pre.add(key);if(st.length)keep.add(key);return;
     }
     const [a,b]=pairs[k];
     for(let h=0;h<=D+1;h++){
       if(pairs.slice(0,k).some((p,j)=>(dominated(p,pairs[k])&&labels[j]<=h)||(dominated(pairs[k],p)&&labels[j]>=h)))continue;
       let bad=false;
       for(let j=0;j<k&&!bad;j++){
         const other=pairs[j];
         for(const pivot of [...new Set(pairs[k])]){
           if(!other.includes(pivot))continue;
           const x=a===pivot?b:a, y=other[0]===pivot?other[1]:other[0];
           if(x<y && h>=oldIndex[y] && labels[j]<=oldIndex[x])bad=true;
           if(y<x && labels[j]>=oldIndex[x] && h<=oldIndex[y])bad=true;
         }
       }
       if(bad)continue;
       labels[k]=h;
       const t=targets[h], use=t<D?st.filter(z=>z[a]+z[t]>=2&&z[b]+z[t]>=2):st;
       visit(k+1,use,hasHigh||levels[h]==="H",hasExtra||levels[h]==="X");
     }
   }
   visit(0,hull,false,false);
 }
 if(pre.size)totals[1]++;
 if(keep.size){
   totals[2]++;totals[3]+=keep.size;
   const key=wt.slice().sort((a,b)=>b-a).join("");
   types.set(key,(types.get(key)||0)+keep.size);
   for(const p of keep) {const j=p.split(":")[0];counts.set(j,(counts.get(j)||0)+1);}
 }
}
function words(w,mask){if(w.length===N){if(mask===31)run(w);return;}for(let i=0;i<D;i++)words(w.concat(i),mask|(1<<i));}
words([],0);
assert.deepEqual(totals,[1200,1194,544,4941]);
assert.deepEqual(Object.fromEntries(types),{"22111":3574,"31111":1367});
assert.deepEqual(Object.fromEntries(counts),{"0":8,"1":41,"2":126,"3":1369,"4":1758,"5":1524,"none":115});
console.log("rank words / order-compatible / angular-filtered / placements",...totals);
console.log("placements by multiplicity",JSON.stringify(Object.fromEntries(types)));
console.log("placements by optional level gap",JSON.stringify(Object.fromEntries(counts)));

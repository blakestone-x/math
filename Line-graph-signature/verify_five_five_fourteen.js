"use strict";
const assert=require("node:assert/strict"), n=14;
const bit=x=>1<<x,pc=x=>{let s=0;for(;x;x&=x-1)s++;return s;};
const dist=(a,b)=>Math.min(Math.abs(a-b),n-Math.abs(a-b));
const all=(1<<n)-1,patterns=new Map;
for(let i=0;i<4;i++)for(let j=i;j<4;j++)for(let start=0;start<n;start++){
 let x=start,m=0,own=Array(n).fill(-1);
 for(let k=0;k<4;k++){m|=bit(x%n);own[x%n]=own[(x+1)%n]=k+2;x+=3+Number(i===k)+Number(j===k);}
 patterns.set(m,own);
}
assert.equal(patterns.size,35);
function forest(ed){
 const p=[0,1,2,3,4,5],rt=x=>p[x]===x?x:rt(p[x]);
 for(const [a,b]of ed){let x=rt(a),y=rt(b);if(x===y)return false;p[x]=y;}
 return true;
}
function test(ord,Cs,f,G0,G1){
 for(const own of patterns.values()){
   const e=f?[[0,1]]:[];
   for(const [x,y] of Cs)if(own[x]>=0&&own[y]>=0)e.push([own[x],own[y]]);
   for(let v=0;v<n;v++)if(own[v]>=0){
     if(G0>>v&1)e.push([0,own[v]]);
     if(G1>>v&1)e.push([1,own[v]]);
   }
   if(forest(e))return true;
 }
 return false;
}
const adj=m=>!!(m&((m<<1)|(m>>(n-1))));
const cases=[{count:0,fail:0},{count:0,fail:0},{count:0,fail:0}];
for(let ord=0;ord<=all;ord++)if(pc(ord)===8&&!adj(all^ord)){
 const O=Array.from({length:n},(_,i)=>i).filter(i=>ord>>i&1),links=[];
 for(let u of O)for(let v of O)if(u<v&&dist(u,v)>=4)links.push([u,v]);
 for(let b=1;b<=2;b++){
   function choose(start,free,C){
     if(C.length<b){for(let i=start;i<links.length;i++){
       const [u,v]=links[i],k=bit(u)|bit(v);if((free&k)===k)choose(i+1,free^k,[...C,links[i]]);
     }return;}
     for(const f of[0,1])for(let g0=free;;g0=(g0-1)&free){
       if(pc(g0)<=2-f&&!adj(g0)){
        let left=free^g0;
        for(let g1=left;;g1=(g1-1)&left){
          if(pc(g1)<=2-f&&!adj(g1)){
            cases[b].count++;
            if(!test(ord,C,f,g0,g1)){
             cases[b].fail++;
             if(cases[b].fail<5)console.log("FAIL",{ord,C,f,g0,g1});
            }
          }
          if(g1===0)break;
        }
       }
       if(g0===0)break;
     }
   }
   choose(0,ord,[]);
 }
}
console.log(cases);

assert.deepEqual(cases.slice(1),[{count:241304,fail:0},{count:288372,fail:0}]);

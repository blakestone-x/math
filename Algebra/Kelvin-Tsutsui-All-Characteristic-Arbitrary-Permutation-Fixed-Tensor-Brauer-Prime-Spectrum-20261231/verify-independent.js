
'use strict';
const assert=(x,m)=>{if(!x)throw Error(m)};
function vecs(p,n,exact=false){let sizes=[1];while(sizes[sizes.length-1]*p<=n)sizes.push(sizes[sizes.length-1]*p);let a=Array(sizes.length).fill(0),out=[];
 function rec(i,rem){if(i===sizes.length){if(!exact||rem===0)out.push(a.slice());return}for(let v=0;v*sizes[i]<=rem;v++){a[i]=v;rec(i+1,rem-v*sizes[i])}}
 rec(0,n);return {out,sizes};
}
function cumOK(a,b,sizes){let c=0;for(let i=0;i<sizes.length;i++){c+=(a[i]-b[i])*sizes[i];if(c<0)return false}return true}
function brutePack(a,b,sizes){
 let bins=[];for(let i=0;i<b.length;i++)for(let j=0;j<b[i];j++)bins.push(i);bins.reverse();let memo=new Map();
 function go(j,left){if(j===bins.length)return true;let key=j+':'+left.join(',');if(memo.has(key))return memo.get(key);let bin=bins[j],w=left.slice();
 function assign(i,rem){if(i<0)return rem===0&&go(j+1,w);for(let c=0;c<=left[i]&&c*sizes[i]<=rem;c++){w[i]=left[i]-c;if(assign(i-1,rem-c*sizes[i]))return true}w[i]=left[i];return false}
 let ok=assign(bin,sizes[bin]);memo.set(key,ok);return ok}
 return go(0,a);
}
let cases=0,pairs=0,bijections=0;
for(let p of [2,3,5])for(let n=1;n<=(p===2?14:p===3?17:25);n++){
 let {out,sizes}=vecs(p,n),{out:ms}=vecs(p,n,true);
 let map=new Map();for(let m of ms){let k=Array(m.length);function choose(i){if(i===m.length){let key=k.join(',');map.set(key,(map.get(key)||0)+1);return}for(let u=0;u<p&&u<=m[i];u++){k[i]=m[i]-u;choose(i+1)}}choose(0)}
 assert(map.size===out.length,'bijection count');for(let a of out){assert(map.get(a.join(','))===1,'unique digits');bijections++}
 for(let a of out)for(let b of out){assert(cumOK(a,b,sizes)===brutePack(a,b,sizes),'packing inequality');pairs++}
 cases++;
}
console.log({cases,pairs,bijections,status:'PASS'});


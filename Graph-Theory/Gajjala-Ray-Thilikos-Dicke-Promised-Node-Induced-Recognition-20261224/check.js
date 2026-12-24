let seed=0x12345678;function rnd(){seed=(Math.imul(1664525,seed)+1013904223)>>>0;return seed/2**32}
function pop(s){let c=0;for(;s;s&=s-1)c++;return c}
let count=0,realized=0,disagreements=[],types={};
for(let n of [2,4,6,8,10])for(let mode of ["binary","half","nonbinary","forcedYes"])for(let trial=0;trial<250;trial++){
 let a= mode==="binary"?0:mode==="half"?.5:.25;let p=Array.from({length:n},()=>rnd()<.5?a:1-a);if(mode==="forcedYes"){p=p.map((_,i)=>i<Math.floor(n/2)?1:0)}let k=p.reduce((a,b)=>a+b,0);if(!Number.isInteger(k))continue;
 let E=Array.from({length:n},()=>Array(n).fill(0));for(let i=0;i<n;i++)for(let j=i+1;j<n;j++){for(let x=0;x<2;x++)for(let y=0;y<2;y++)if(x+y===p[i]+p[j]&&rnd()<(mode==="forcedYes"?.95:.53)){E[i][j]|=1<<(2*x+y);E[j][i]|=1<<(2*y+x)}}
 let all=(1<<n)-1;function pm(mask,target){if(!mask)return true;let i=31-Math.clz32(mask&-mask);mask^=1<<i;for(let j=i+1;j<n;j++)if((mask>>j&1)&&(target===-1?E[i][j]:(E[i][j]>>(2*(target>>i&1)+(target>>j&1))&1))&&pm(mask^(1<<j),target))return true;return false}
 if(!pm(all,-1))continue; count++;let actual=true;for(let s=0;s<=all;s++)if(pop(s)===k&&!pm(all,s)){actual=false;break}if(actual)realized++;
 let pred=k===0||k===n;let allBi=true;for(let i=0;i<n;i++)for(let j=0;j<n;j++)if(E[i][j]&9)allBi=false;
 if(allBi){let pass=true;for(let del=0;del<=all;del++)if(pop(del)<n/2){let rem=all^del;for(let i=0;i<n;i++)if(rem>>i&1){let reach=1<<i,last=0;while(last!==reach){last=reach;for(let u=0;u<n;u++)if(reach>>u&1)for(let v=0;v<n;v++)if((rem>>v&1)&&(E[u][v]&4))reach|=1<<v}if(reach!==rem)pass=false}}pred||=pass}
 if(p.every(v=>v===0||v===1)&&k>0&&k<n){let t=k,PP=0;for(let i=0;i<n;i++)if(p[i])PP|=1<<i;let flip=t>n/2;if(flip){t=n-t;PP=all^PP}let Z=all^PP;let pass=true;for(let i=0;i<n;i++)if(PP>>i&1){let normal=0;for(let j=0;j<n;j++)if(Z>>j&1){if(!(E[i][j]&(flip?4:2)))pass=false;if(E[i][j]&(flip?2:4))normal++}if(normal<t)pass=false}
 for(let d=Z;;d=(d-1)&Z){if(pop(d)===t&&!pm(Z^d,-1))pass=false;if(!d)break}pred||=pass}
 types[mode]=(types[mode]??0)+1;if(pred!==actual)disagreements.push({n,mode,p,k,actual,pred,E})
}
const receipt={count,realized,types,disagreements:disagreements.slice(0,3),totalDisagreement:disagreements.length,seed};console.log(JSON.stringify(receipt,null,2));if(disagreements.length)process.exitCode=1;

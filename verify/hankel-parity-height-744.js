"use strict";
const M=441, mod=(a,n=M)=>(a%n+n)%n, ok=(x,s)=>{if(!x)throw Error(s);};
const SetCodes=(u,v,e)=>[e?u:v,u+v,u-v].flatMap(a=>[mod(a),mod(-a)]).sort((x,y)=>x-y);
const E=new Map(),O=new Map();let ec=0,oc=0;
for(let u=1;u<M;u++)if(u%7===0&&u%3!==0)
 for(let v=1;v<M;v++)if(v%3===0&&v%7!==0){
  if(v%9!==0){const a=SetCodes(u,v,true);ok(new Set(a).size===6&&a[0]>0,"E");E.set(a.join(),a);ec++;}
  if(u%49!==0){const a=SetCodes(u,v,false);ok(new Set(a).size===6&&a[0]>0,"O");O.set(a.join(),a);oc++;}
 }
const best={};let pairs=0;
const os=[...O.values()].map(a=>({a,set:new Set(a),height:a.at(-1)}));
for(const a of E.values())for(const b of os){
 let size=12-a.filter(v=>b.set.has(v)).length,h=Math.max(a.at(-1),b.height);pairs++;
 best[size]=Math.min(best[size]??Infinity,h);
}
ok(ec===3528&&oc===4536&&E.size===882&&O.size===1134&&pairs===1000188,"enumeration");
ok(JSON.stringify(best)==='{"8":334,"10":232,"12":229}',"optimum");
const coeffs=[[112,219,112,219],[217,6,7,216],[217,3,7,219]];
const expected=[[107,110,112,219,222,329,331,334],[209,211,216,217,218,223,224,225,230,232],[212,214,215,217,219,220,221,222,224,226,227,229]];
const l=j=>j%2?l((j-1)/2):j%4===0?1:-1;
const c=j=>j%2?((j%4===1?1:-1)*(l((j+1)/2)+l((j+3)/2))/2):j%4===0?1:-1;
function smallDet(a,p){
 const n=a.length,m=p*p;let d=1;
 for(let i=0;i<n;i++){
  let row=-1,col=-1;
  for(let j=i;j<n&&row<0;j++)for(let k=i;k<n;k++)if(a[j][k]%p){row=j;col=k;break;}
  if(row<0)return i===n-1?mod(d*a[i][i],m):0;
  if(row!==i){[a[row],a[i]]=[a[i],a[row]];d=-d;}
  if(col!==i){for(const r of a)[r[col],r[i]]=[r[i],r[col]];d=-d;}
  const z=a[i][i];d=mod(d*z,m);let inv=1;while((inv*z)%m!==1)inv++;
  for(let j=i+1;j<n;j++){
   const f=(a[j][i]*inv)%m;
   for(let k=i+1;k<n;k++)a[j][k]=mod(a[j][k]-f*a[i][k],m);
  }
 }
 return d;
}
function exact(a){
 const n=a.length;let d=1n,s=1n;
 for(let i=0;i<n-1;i++){
  let j=i;while(j<n&&!a[j][i])j++;
  if(j===n)return 0n;
  if(j!==i){[a[i],a[j]]=[a[j],a[i]];s=-s;}
  const p=a[i][i];
  for(let j=i+1;j<n;j++)for(let k=i+1;k<n;k++){
    const z=p*a[j][k]-a[j][i]*a[i][k];ok(z%d===0n,"Bareiss");
    a[j][k]=z/d;
  }
  d=p;
 }
 return s*a[n-1][n-1];
}
let modular=0,checkedInteger=0,lifted=0;
for(let f=0;f<coeffs.length;f++){
 const t=coeffs[f],a=Array.from({length:380},(_,j)=>mod(t[2*(j%2)]*c(j)+t[2*(j%2)+1]*c(j+1)));
 ok(JSON.stringify([...new Set(a)].sort((x,y)=>x-y))===JSON.stringify(expected[f]),"explicit alphabet");
 for(let s=0;s<300;s++)for(let n=1;n<=36;n++){
  const p=s%2?7:3;
  const rows=fn=>Array.from({length:n},(_,i)=>Array.from({length:n},(_,j)=>fn(s+i+j)));
  const h=smallDet(rows(k=>mod(a[k],p*p)),p);
  ok(h!==0,"modular zero "+[f,s,n]);modular++;if(h%p===0)lifted++;
  if(s<30&&n<=14){
   const z=exact(rows(k=>BigInt(a[k]))),q=BigInt(p*p);
   ok(Number((z%q+q)%q)===h,"Bareiss comparison");checkedInteger++;
  }
 }
}
console.log(JSON.stringify({ec,oc,evenSets:E.size,oddSets:O.size,pairs,best,modular,lifted,checkedInteger}));

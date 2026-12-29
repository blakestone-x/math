function decide(k,b=10){
const ds=Array.from({length:k-1},(_,i)=>i+1).filter(d=>k%d==0), target=(1<<ds.length)-1;
const seen=new Map(),queue=[];let branches=0;
function key(u,v,m){return u.join(',')+'|'+v.join(',')+'|'+m}
function add(u,v,m){let s=key(u,v,m);if(!seen.has(s)){seen.set(s,1);queue.push([u,v,m])}}
function transitions(U,V,old,outer){
for(let x0=0;x0<b;x0++)for(let y0=outer?1:0;y0<b;y0++){
let P=[],Q=[];
function rec(j,x,y,m){
if(j===k){if(x===x0&&y===y0)add(P.slice(),Q.slice(),m);return;}
if(outer&&y===0)return;
let bit=ds.indexOf(j); if(bit>=0&&(x!==x0||y!==y0))m|=1<<bit;
let u=outer?-(x%2+y%2):U[j],v=V[j];
for(let p=-1;p<=1;p++){
let nx=(x+y+u-b*p)/2;
if(!Number.isInteger(nx)||nx<0||nx>=b)continue;
for(let q=-1;q<=1;q++){
let ny=(x+y+q-b*v)/2;
if(!Number.isInteger(ny)||ny<0||ny>=b)continue;
branches++;
P[j]=p;Q[j]=q;rec(j+1,nx,ny,m);
}}
}
rec(0,x0,y0,old);
}}
transitions(null,Array(k).fill(0),0,true);
let initial=queue.length;
for(let pos=0;pos<queue.length;pos++){
let [u,v,m]=queue[pos];
if(u.every((x,i)=>x===v[i])&&m===target)return {accept:true,initial,processed:pos+1,states:queue.length,branches};
for(let z0=0;z0<b;z0++){
let z=z0,mask=m,ok=true;
for(let j=0;j<k;j++){
let bit=ds.indexOf(j);if(bit>=0&&z!==z0)mask|=1<<bit;
z+=(u[j]-b*v[j])/2;
if(!Number.isInteger(z)||z<0||z>=b){ok=false;break;}
}
if(ok&&z===z0&&mask===target)return {accept:true,initial,processed:pos+1,states:queue.length,branches};
}
transitions(u,v,m,false);
}
return {accept:false,initial,processed:queue.length,states:queue.length,branches}
}

const expected=[12,68,420,232];
for(let k=2;k<=6;k++){
  const z=decide(k);
  if(k<6 && (z.accept || z.states!==expected[k-2]))
    throw Error('exclusion certificate: '+k);
  if(k===6 && !z.accept)throw Error('period 6');
  console.log(k,z);
}

function f(a) {
  return a/2n + BigInt(String(a).split('').reverse().join(''))/2n;
}
for (const [k,start] of [
  [6,385556105533n],
  [7,31073133360028050838082607n],
  [16,38261228n],[22,49022044n],
  [99,376005073n],[388,3292722928n],
  [8,38n],[17,6946n],[36,299997n]
]) {
  let a=start, seen=new Set();
  for(let j=0;j<k;j++){
    if(seen.has(a)) throw Error("premature repetition: "+k);
    seen.add(a); a=f(a);
  }
  if(a!==start)throw Error("closure: "+k);
  console.log("verified",k,String(start));
}

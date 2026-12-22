// Independent exact arithmetic guard for F5^3 lattice cover obstruction.
const mod=x=>(x%5+5)%5;
let counts=[0,0,0,0,0];
for(let a=0;a<=5;a++)for(let b=0;b<=5-a;b++)
for(let c=0;c<=5;c++)for(let d=0;d<=5-c;d++){
  const M=[[a,b,5-a-b],[c,d,5-c-d],[5-a-c,5-b-d,a+b+c+d-5]];
  if(M.flat().some(x=>x<0||x>5))continue;
  let flat=0;
  for(let s=1;s<=4;s++){
    const n=[0,0,0,0,0];
    for(let x=0;x<3;x++)for(let y=0;y<3;y++)n[(x+s*y)%5]+=M[x][y];
    if(n.every(v=>v===3))flat++;
  }
  counts[flat]++;
}
if(counts.join()!=="226,4,1,0,0")throw Error("matrix guard changed: "+counts);
const pts=[];
for(let a=0;a<5;a++)for(let b=0;b<5;b++)for(let c=0;c<5;c++){
  const first=[a,b,c].find(x=>x!==0);
  if(first===1)pts.push([a,b,c]);
}
if(pts.length!==31)throw Error("projective point count");
const masks=pts.map(a=>pts.reduce((z,b,i)=>mod(a[0]*b[0]+a[1]*b[1]+a[2]*b[2])===0?z|(1<<i):z,0));
const pop=x=>{x=x>>>0;x=x-((x>>>1)&0x55555555);x=(x&0x33333333)+((x>>>2)&0x33333333);return (((x+(x>>>4))&0x0f0f0f0f)*0x01010101)>>>24};
for(let i=0;i<31;i++){
  if(pop(masks[i])!==6)throw Error("line size");
  for(let j=0;j<i;j++)if(pop(masks[i]&masks[j])!==1)throw Error("line intersection");
}
const frame=[[1,0,0],[0,1,0],[0,0,1],[1,1,1]].map(p=>pts.findIndex(x=>x.join()===p.join()));
const base=frame.reduce((a,b)=>a|(1<<b),0), rem=pts.map((_,i)=>i).filter(i=>!frame.includes(i));
let total=0,tangentOk=0,pencilOk=0;
function test(U){
  total++;
  const t=[],cnt=new Uint8Array(31),one=new Int8Array(31);one.fill(-1);
  for(let j=0;j<31;j++){
    const q=U&masks[j];
    if(q&&!(q&(q-1))){const p=31-Math.clz32(q);cnt[p]++;one[p]=j;t.push(j);}
  }
  if(t.length<11||t.length>14)return;
  const uni=[];
  for(let p=0;p<31;p++)if(U&(1<<p)){
    if(!cnt[p])return;
    if(cnt[p]===1)uni.push(one[p]);
  }
  tangentOk++;
  if(uni.length<8)throw Error("unique tangent count");
  const cn=new Uint8Array(31);
  for(const l of t)for(let p=0;p<31;p++)if(masks[l]&(1<<p))cn[p]++;
  for(let j=0;j<uni.length;j++)for(let k=0;k<j;k++){
    const q=masks[uni[j]]&masks[uni[k]], p=31-Math.clz32(q);
    if(cn[p]<4)return;
  }
  pencilOk++;
}
function rec(i,k,U){
 if(k===0){test(U);return;}
 for(let j=i;j<=rem.length-k;j++)rec(j+1,k-1,U|(1<<rem[j]));
}
rec(0,7,base);
if(total!==888030||tangentOk!==678||pencilOk!==0)throw Error("projective guard changed");
console.log({matrixCounts:counts,total,tangentOk,pencilOk});

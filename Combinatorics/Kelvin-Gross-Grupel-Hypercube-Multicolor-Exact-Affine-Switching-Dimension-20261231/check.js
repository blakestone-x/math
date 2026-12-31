// Exact independent check of the syndrome construction; mathematical proof is separate.
function* part(n,cap=n,p=[]) {
 if(n===0){yield p;return;}
 for(let v=Math.min(n,cap);v>=1;v--)yield* part(n-v,v,[...p,v]);
}
let fixtures=0,vertexChecks=0,heteroBlocks=0,tradeIncidences=0;
for(let n=2;n<=12;n+=2)for(let k=1;(1<<k)<=n;k++){
 const s=1<<k;if(n%s)continue;const rep=n/s,m=n/2,g=1<<m;
 for(let b of part(s)){
  if(b.length<2)continue;
  // pairing position j with j+s/2 is h=s/2; contiguous color labels.
  const labels=[];b.forEach((v,i)=>{for(let z=0;z<v;z++)labels.push(i)});
  let col=[];for(let j=0;j<s/2;j++)for(let r=0;r<rep;r++)col.push(j,j+s/2);
  const nV=1<<n, color=new Int32Array(nV), block=new Int32Array(nV),sign=new Int8Array(nV);
  let blocks=Array.from({length:g},()=>[]);let blockColors=Array.from({length:g},()=>new Set());
  for(let x=0;x<nV;x++){
   let a=0,d=0,e=0;
   for(let j=0;j<m;j++){let u=(x>>(2*j))&1,v=(x>>(2*j+1))&1;if(u)a^=col[2*j];if(v)a^=col[2*j+1];d|=(u^v)<<j;e^=u;}
   color[x]=labels[a];block[x]=d;sign[x]=e?-1:1;blocks[d].push(x);blockColors[d].add(color[x]);
  }
  for(let x=0;x<nV;x++){
   let cnt=Array(b.length).fill(0);
   for(let i=0;i<n;i++)cnt[color[x^(1<<i)]]++;
   if(cnt.some((v,i)=>v!==rep*b[i]))throw Error("base");
   vertexChecks++;
  }
  let D=0;
  for(let d=0;d<g;d++)if(blockColors[d].size===2){
   D++;heteroBlocks++;let changes=new Map();let first=blocks[d][0],ci=color[first],si=sign[first];
   for(let x of blocks[d]){
    if((color[x]===ci)!==(sign[x]===si))throw Error("parity");
    for(let i=0;i<n;i++){let y=x^(1<<i);changes.set(y,(changes.get(y)||0)+sign[x]);tradeIncidences++}
   }
   if([...changes.values()].some(v=>v!==0))throw Error("trade");
  }
  if(D!==g*Math.min(1,2*(s-b[0])/s))throw Error("dimension");
  fixtures++;
 }
}
console.log(JSON.stringify({fixtures,vertexChecks,heteroBlocks,tradeIncidences}));

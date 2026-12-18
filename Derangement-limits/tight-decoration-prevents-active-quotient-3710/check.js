// Exact subset labelling for four monotone outer strips and one reversed pin.
const out=[];
for(let n=2;n<=10;n++){
 const all=new Set(), good=new Set();let marked=0;
 for(let l=0;l<=n;l++)for(let k=0;k<=n-l;k++){
   for(let a=0;a<1<<k;a++)for(let b=0;b<1<<(n-l-k);b++){
     const P=[[],[],[],[]];for(let i=0;i<k;i++)P[(a>>i&1)?0:2].push(i+1);
     for(let j=0;j<n-l-k;j++)P[(b>>j&1)?1:3].push(k+l+j+1);
     const pin=Array.from({length:l},(_,i)=>k+l-i);
     const q=[...P[0],...pin,...P[1],...P[2],...P[3]].join(',');
     if(l>=2){marked++;if(P.every(x=>x.length)){if(good.has(q))throw Error('good collision');good.add(q);}}
     all.add(q);
   }
 }
 if(marked!==(n-2)*2**(n-1)+1)throw Error('incorrect marked sum');
 out.push(all.size);
}
if(out.join(',')!=='2,6,19,56,152,386,933,2176,4946')throw Error('unexpected distinct counts');
console.log('PASS',out.join(','));

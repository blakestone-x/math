// Exhaustive profile + nested optimal-prefix reachability in every
// untransposed grid with a<=5, b<=10, ab<=22. Node >=12.
function pc(x){let c=0;while(x){x&=x-1;c++}return c}
let done=0;
for(let a=1;a<=5;a++)for(let b=a;b<=10;b++){
 let n=a*b;if(n>22)continue;
 let C=[];
 for(let i=0;i<n;i++){
  let m=0;
  for(let j=0;j<n;j++){
   let x=[i%b,Math.floor(i/b)],y=[j%b,Math.floor(j/b)];
   if(x.every((v,k)=>v<=y[k])||x.every((v,k)=>v>=y[k]))m|=1<<j;
  }C.push(m)
 }
 let lim=1<<n,masks=new Uint32Array(lim),cnt=new Uint8Array(lim),
 best=Array(n+1).fill(n+1),reach=new Uint8Array(lim);
 best[0]=0;
 for(let m=1;m<lim;m++){
  let bit=m&-m,prev=m-bit;
  cnt[m]=cnt[prev]+1;
  masks[m]=masks[prev]|C[31-Math.clz32(bit)];
  best[cnt[m]]=Math.min(best[cnt[m]],pc(masks[m]))
 }
 reach[0]=1;
 for(let m=1;m<lim;m++){
  if(pc(masks[m])!=best[cnt[m]])continue;
  for(let x=m;x;x&=x-1)if(reach[m-(x&-x)]){reach[m]=1;break}
 }
 let nested=!!reach[lim-1],formula=[0];
 for(let m=1;m<=n;m++){
  let v=n;
  for(let r=1;r<=a;r++)for(let c=1;c<=b;c++)
   if(r*c>=m)v=Math.min(v,r*b+(a-r)*c);
  formula.push(v)
 }
 if(best.some((v,i)=>formula[i]!=v)||nested!=(a<=2||b-a<=1))
  throw Error(`Mismatch ${a} ${b}`);
 console.log(`${a}x${b}: ${nested?"nested":"not nested"}; all profiles match`);
 done++;
}
console.log(`PASS: ${done} grids`);


function inspect(mods,h,terms,split){
 const size=mods.reduce((a,b)=>a*b,1),encode=v=>{let out=0,k=1;for(let i=0;i<v.length;i++){out+=((v[i]%mods[i]+mods[i])%mods[i])*k;k*=mods[i]}return out},decode=g=>mods.map(m=>{let t=g%m;g=Math.floor(g/m);return t}),add=(x,y)=>encode(decode(x).map((v,i)=>v+decode(y)[i])),neg=x=>encode(decode(x).map(v=>-v)),proj=x=>{let p=decode(x);return [p[0],p[1]%2,p[2]]},a=terms.map(encode),H=encode(h),m=mods[split?3:1]/(split?1:2);
 let histogram={},allLiftH=true,union=0,intersection=(1<<a.length)-1;
 for(let mask=1;mask<1<<a.length;mask++){let g=0,k=0;for(let i=0;i<a.length;i++)if(mask&(1<<i)){g=add(g,a[i]);k++}
  if(proj(g).every(x=>x===0)){histogram[k]=(histogram[k]??0)+1;allLiftH&&=g===H;union|=mask;intersection&=mask;}
 }
 let S=new Set([0]),seq=[...Array(m-2).fill(H),...a];for(let t of seq){if(S.has(neg(t)))throw Error("not zero-free");let V=new Set(S);for(let x of S)V.add(add(x,t));S=V}
 let chars=127,omissions=[];for(let g=0;g<size;g++)if(!S.has(g)){omissions.push(decode(g));let p=proj(g);for(let chi=1;chi<=7;chi++)if(p.reduce((s,v,i)=>s+v*((chi>>i)&1),0)%2!==1)chars&=~(1<<(chi-1))}
 if(!allLiftH||chars===0)throw Error("structural fixture mismatch");
 return {mods,histogram,omissions,commonZeroIndices:intersection.toString(2),allowedCharacterMask:chars};
}
const rep=(n,x)=>Array.from({length:n},()=>x);
const result=[
inspect([2,2,6,3],[0,0,0,1],[[1,1,5,0],[0,1,1,2],[0,1,1,2],[1,1,0,2],[0,1,4,2],[0,1,4,2],[1,0,5,0],[1,1,3,2]],true),
inspect([2,6,6],[0,2,0],[...rep(5,[1,1,4]),...rep(3,[1,5,1])],false),
inspect([2,2,6,3],[0,0,0,1],[...rep(5,[1,0,5,2]),[1,1,4,2],[0,1,2,0],[1,0,4,0]],true)
];
if(!result[0].histogram[3]||!result[1].histogram[6]||!result[2].histogram[7]||result[1].commonZeroIndices!=="0")throw Error("long-block fixture");

console.log(JSON.stringify(result,null,2));

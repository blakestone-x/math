function run(m,c,type,mode){
 const b=2*m,n=c/2,enc=(a,j,k)=>(a*b+j)*c+k,dec=g=>[Math.floor(g/(b*c)),Math.floor(g/c)%b,g%c],mod=(x,d)=>(x%d+d)%d;
 const plus=(g,h)=>{const a=dec(g),z=dec(h);return enc((a[0]+z[0])%2,(a[1]+z[1])%b,(a[2]+z[2])%c)};
 const neg=g=>{const a=dec(g);return enc(a[0],mod(-a[1],b),mod(-a[2],c))};
 const h=enc(0,2,0),rep=(k,x)=>Array.from({length:k},()=>x),shapes=[];
 if(type==="a"){
  for(let p=c-1;p>=1;p-=2)for(let q=Math.min(p,c+1-p-1);q>=1;q--)if(q%2===1){let r=c+1-p-q;if(r>=1&&r<=q&&r%2)shapes.push({counts:[p,q,r],terms:[...rep(p,[0,0,1]),...rep(q,[0,1,1]),...rep(r,[1,0,1]),[1,1,c-1]]});}
 }else{
  for(let d0=0;d0<=c;d0++)for(let d1=0;d1<=c-d0;d1++)for(let d2=0;d2<=c-d0-d1;d2++){let d3=c-d0-d1-d2;
   if((d1+d3)%2!==1||(d2+d3)%2!==1)continue;
   let counts=[d0,d1,d2,d3];shapes.push({counts,terms:[...rep(d0,[0,0,1]),...rep(d1,[0,1,1]),...rep(d2,[1,0,1]),...rep(d3,[1,1,1]),[1,0,0],[0,1,0]]});}
 }
 let evaluated=0,omissionCases=0,nonuniform=0,supportCounts={};
 const universe=2*b*c,shiftCount=mode==="all"?m**(c+1):256;
 for(let shape of shapes){
  let support=shape.counts.filter(x=>x>0).length;
  for(let k=0;k<shiftCount;k++){
   let state=mode==="all"?k:(k*1234567+789)%(m**(c+1));
   let seq=[],sum=0;
   for(let i=0;i<shape.terms.length-1;i++){let [u,v,J]=shape.terms[i];let g=enc(u,v+2*(state%m),J);state=Math.floor(state/m);seq.push(g);sum=plus(sum,g);}
   let last=plus(h,neg(sum)),p=dec(last),wanted=shape.terms.at(-1);
   if(p[0]!==wanted[0]||p[1]%2!==wanted[1]||p[2]!==wanted[2])throw Error("lift mismatch");
   seq.push(last);let start=0,nu=false;
   for(let count of shape.counts){if(count&&seq.slice(start,start+count).some(x=>x!==seq[start]))nu=true;start+=count;}if(nu)nonuniform++;
   let S=new Set([0]);for(let g of [...rep(m-2,h),...seq]){if(S.has(neg(g)))throw Error("unexpected zero-sum");let next=new Set(S);for(let v of S)next.add(plus(v,g));S=next;}
   let good=127,om=0;for(let g=0;g<universe;g++)if(!S.has(g)){om++;let [u,v,J]=dec(g),bin=u|((v%2)<<1)|((J%2)<<2);for(let chi=1;chi<8;chi++){let q=bin&chi;if(((q&1)+((q>>1)&1)+((q>>2)&1))%2!==1)good&=~(1<<(chi-1));}if(nu&&c>=6&&J!==0)throw Error("nonuniform middle omitted");}
   if(good===0)throw Error("no odd character");
   evaluated++;if(om)omissionCases++;supportCounts[support]=(supportCounts[support]??0)+1;
  }
 }
 return {m,c,type,mode,shapes:shapes.length,evaluated,nonuniform,omissionCases,supportCounts};
}
const out=[[2,4,"a","all"],[2,4,"f","all"],[2,8,"f","all"],[3,6,"f","sample"]].map(x=>run(...x));
console.log(JSON.stringify(out,null,2));

function evaluate(m,c,type){
  const b=2*m,n=c/2, encode=(a,j,k)=>(a*b+j)*c+k, dec=x=>[Math.floor(x/(b*c)),Math.floor(x/c)%b,x%c];
  const mod=(x,d)=>(x%d+d)%d;
  const add=(x,y)=>{let p=dec(x),q=dec(y);return encode((p[0]+q[0])%2,(p[1]+q[1])%b,(p[2]+q[2])%c)};
  const neg=x=>{let p=dec(x);return encode(p[0],mod(-p[1],b),mod(-p[2],c))};
  const h=encode(0,2,0), shapes=[];
  const rep=(p,term)=>Array.from({length:p},()=>term);
  if(type==="b*")for(let q=1;q<=c/2;q+=2)for(let x=2;x<=n-2;x++)shapes.push({q,x,terms:[...rep(c-q,[0,0,1]),...rep(q,[0,1,1]),[1,0,x],[1,1,mod(-x,c)]],counts:[c-q,q]});
  if(type==="e")for(let x=2;x<=n-1;x++)for(let y=2;y<=x;y++)shapes.push({x,y,terms:[...rep(c-2,[0,0,1]),[0,1,x],[0,1,mod(1-x,c)],[1,0,y],[1,0,mod(1-y,c)]],counts:[c-2]});
  if(type==="d")for(let q=2;q<=c-2;q+=2)for(let x=2;x<=n-1;x++)shapes.push({q,x,terms:[...rep(c-1-q,[0,0,1]),...rep(q,[0,1,1]),[0,1,0],[1,0,x],[1,1,mod(1-x,c)]],counts:[c-1-q,q]});
  let evaluated=0,nonuniform=0,holes=0;
  for(let shape of shapes){let {terms,counts}=shape,len=terms.length,shifts=m**(len-1);
    for(let state=0;state<shifts;state++){let a=state,seq=[],sum=0;
      for(let i=0;i<len-1;i++){let t=terms[i],g=encode(t[0],(t[1]+2*(a%m))%b,t[2]);a=Math.floor(a/m);seq.push(g);sum=add(sum,g)}
      let last=add(h,neg(sum)),p=dec(last),wanted=terms[len-1];if(p[0]!==wanted[0]||p[1]%2!==wanted[1]||p[2]!==wanted[2])throw Error("lift mismatch");seq.push(last);
      let start=0,nu=false;for(let count of counts){if(seq.slice(start,start+count).some(x=>x!==seq[start]))nu=true;start+=count}
      if(nu)nonuniform++;
      let S=new Set([0]);for(let g of [...rep(m-2,h),...seq]){if(S.has(neg(g)))throw Error("nontrivial zero sum");let next=new Set(S);for(let x of S)next.add(add(x,g));S=next}
      let mask=127, count=0;
      for(let g=0;g<2*b*c;g++)if(!S.has(g)){count++;let [u,v,J]=dec(g),v2=v%2, parity=(u)|(v2<<1)|((J%2)<<2);if(nu&&(type==="e"||u!==0||v2!==1||J!==0))throw Error("nonuniform omission failure");for(let chi=1;chi<8;chi++){let t=parity&chi,odd=((t&1)+((t>>1)&1)+((t>>2)&1))%2;if(!odd)mask&=~(1<<(chi-1));}}
      if(mask===0)throw Error("no common character");
      if(count)holes++;evaluated++;
    }
  }
  return {m,c,type,parameter_shapes:shapes.length,evaluated,nonuniform,with_omissions:holes};
}
const output=[[2,8,"b*"],[2,8,"e"],[2,8,"d"],[3,6,"d"]].map(x=>evaluate(...x));
console.log(JSON.stringify(output,null,2));

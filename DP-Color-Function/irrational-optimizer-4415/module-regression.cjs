// Exact direct finite-label regression for paired marked-pentagon modules.
const B=(q,d)=>((q-1n)**BigInt(d)-((-1n)**BigInt(d)))/q;
let checked=0;
for(let q=4;q<=24;q+=2) for(let f=0;f<=q;f+=2){
 const Q=BigInt(q),F=BigInt(f),A=B(Q,5);
 const ta=x=>x<f?x:(x^1),tb=x=>x>=f?x:(x^1);
 function row(s,mark){
  const tau=mark===0?ta:tb,other=mark===0?tb:ta;
  return Array.from({length:q},(_,x)=>Array.from({length:q},(_,y)=>(B(Q,s)+((-1n)**BigInt(s))*BigInt(x===y))*(B(Q,5-s)+((-1n)**BigInt(5-s))*BigInt(tau(x)===y))*(A-BigInt(other(y)===y))).reduce((a,b)=>a+b,0n));
 }
 for(let s=1;s<=4;s++) for(let mark=0;mark<2;mark++){
  const N=row(s,mark);
  let d=-Q*B(Q,s)*B(Q,5-s)*(mark===0?1n:-1n),P=Q*A*(A-1n);
  if(N.reduce((a,b)=>a+b,0n)!==P)throw Error("sum");
  if(f>0&&f<q&&N[0]-N[f]!==d)throw Error("difference");
  for(let s2=1;s2<=4;s2++)for(let mark2=0;mark2<2;mark2++){
    const N2=row(s2,mark2);
    const d2=-Q*B(Q,s2)*B(Q,5-s2)*(mark2===0?1n:-1n);
    for(let h=0;h<=4;h++){
      let actual=0n;
      for(let x=0;x<q;x++)for(let y=0;y<q;y++) actual+=N[x]*N2[y]*(B(Q,h)+((-1n)**BigInt(h))*BigInt(x===y));
      const expectedNumerator=P*P*(Q-1n)**BigInt(h)+((-1n)**BigInt(h))*F*(Q-F)*d*d2;
      if(actual*Q!==expectedNumerator)throw Error("pair");
      checked++;
    }
  }
 }
}
let edges=new Set(["0,4","1,4","0,5","2,5"]);let profiles={};
for(let mask=1;mask<256;mask++){let ss=Array.from({length:8},(_,i)=>i).filter(i=>mask>>i&1);if(ss.some(i=>ss.some(j=>edges.has(`${i},${j}`))))continue;let a=ss.filter(i=>i<4).length,b=ss.length-a;profiles[`${a},${b}`]=(profiles[`${a},${b}`]||0)+1;}
const expected={"2,0":6,"1,1":12,"0,2":6,"3,0":4,"2,1":14,"1,2":13,"0,3":4};
for(const [k,v]of Object.entries(expected))if(profiles[k]!==v)throw Error("profile "+k);
console.log({checked,profiles});
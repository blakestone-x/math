const gcd=(a,b)=>b?gcd(b,a%b):a;
let cases=0,weights=0;
for(let d=5;d<=29;d+=2) for(let q=3;q<=4*d+1;q++){
 const Q=BigInt(q), p=Array.from({length:d},(_,i)=>Q**BigInt(i)), N=(Q**BigInt(d)-1n)/(Q-1n);
 const all=[];
 for(let i=0;i<d;i++)for(let j=i+1;j<d;j++) all.push([p[i]+p[j],i+","+j]);
 for(let i=0;i<d;i++)for(let j=i;j<d;j++)for(let k=j;k<d;k++)if(i!==k)all.push([p[i]+p[j]+p[k],i+","+j+","+k]);
 const expected=d*(d-1)/2+d*(d+1)*(d+2)/6-d;
 if(all.length!==expected)throw Error("enumeration");
 for(let h=1;h<=d;h++)if(d%h===0&&N%BigInt(h)===0n){
  cases++;const M=N/BigInt(h), seen=new Map();
  for(const [w,label] of all){const r=w%M; if(seen.has(r))throw Error(JSON.stringify({d,q,h,label,prior:seen.get(r)}));seen.set(r,label);weights++;}
 }
}
console.log("PASS",cases,"arithmetic cases;",weights,"distinct-weight checks");

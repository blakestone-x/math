// Exact prime-field gcd diagnostic for normalized sparse CA forms.
// Run via node. Mathematical proof applies to arbitrary extension fields.
let counts=[];
for (let p of [3,5,7,11]) for(let e of [1,2]) {
 let q=p**e;
 let mod=x=>(x%p+p)%p;
 let trim=a=>{while(a.length&&a.at(-1)==0)a.pop();return a};
 let inv=x=>{for(let z=1;z<p;z++)if(mod(x*z)==1)return z};
 let rem=(a,b)=>{a=[...a];let k=inv(b.at(-1));while(a.length>=b.length){let s=a.length-b.length,c=mod(a.at(-1)*k);for(let i=0;i<b.length;i++)a[s+i]=mod(a[s+i]-c*b[i]);trim(a)}return a};
 let gcd=(a,b)=>{while(b.length){[a,b]=[b,rem(a,b)]}return a};
 let poly=terms=>{let a=Array(Math.max(...terms.map(x=>x[0]))+1).fill(0);for(let [i,c]of terms)a[i]=mod(a[i]+c);return trim(a)};
 let fixture=0,passA=0,passB=0;
 for(let B=0;B<p;B++)for(let C=0;C<p;C++)for(let D=0;D<p;D++){
  let expect=D===0&&B*C===0;
  let f=poly([[q+2,1],[q,B],[2,C],[1,D]]),g=poly([[2*q+1,1],[1,B],[2*q,C],[q,D]]);
  let A=[poly([[q+1,2],[1,2*C],[0,D]]),poly([[q,1],[0,C]]),poly([[2,1],[0,B]]),poly([[1,2]])].every(h=>gcd(f,h).length>1);
  let BB=[poly([[2*q,1],[0,B]]),poly([[q+1,2],[q,2*C],[0,D]]),poly([[q,2]]),poly([[1,1],[0,C]])].every(h=>gcd(g,h).length>1);
  if(A!==expect||BB!==expect)throw [p,q,B,C,D,A,BB,expect];
  fixture++;passA+=A;passB+=BB;
 }
 counts.push({p,q,fixture,passA,passB});
}
console.log(JSON.stringify(counts));

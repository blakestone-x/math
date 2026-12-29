// Exact rational finite sanity checker. Run node verify.js.
function gcd(a,b){a=a<0n?-a:a;while(b){[a,b]=[b,a%b]}return a}
class F{constructor(n,d=1n){n=BigInt(n);d=BigInt(d);if(d<0){n=-n;d=-d}const g=gcd(n,d);this.n=n/g;this.d=d/g} add(b){return new F(this.n*b.d+this.d*b.n,this.d*b.d)} sub(b){return new F(this.n*b.d-this.d*b.n,this.d*b.d)} mul(b){return new F(this.n*b.n,this.d*b.d)} div(b){return new F(this.n*b.d,this.d*b.n)} lt(b){return this.n*b.d<b.n*this.d} eq(b){return this.n===b.n&&this.d===b.d}}
const z=new F(0),one=new F(1),two=new F(2),three=new F(3),four=new F(4);
const max=(a,b)=>a.lt(b)?b:a,min=(a,b)=>a.lt(b)?a:b;
let checked=0,subsets=0;
for(let test=0;test<32;test++){
 let m=2+test%5,Q=new F(1+test%7),a=[],b=[];
 for(let i=0;i<m;i++){a.push(new F((i*11+test*17)%31,1+(i+test)%5));let d=2+(i*13+test*19)%37;b.push(new F(1+(i*17+test*23)%(d-1),d))}
 let A=a.reduce(max).add(three),d=b.reduce((p,v)=>min(p,min(v,one.sub(v))),one).div(four),alpha=d.mul(d);
 let G=b.map((bi,i)=>{let u=one.sub(bi.div(one.sub(alpha).mul(one.sub(alpha)))),beta=u.add(alpha.mul(one.sub(u))),s=alpha.add(beta),q=one.sub(bi),C=d.sub(two.mul(alpha).mul(one.sub(u))),l=A.sub(a[i]),P=l.add(C).add(q).div(one.sub(s));if(!z.lt(u)||one.lt(d.add(u))||!s.lt(one))throw Error("p");return {u,beta,s,q,C,l,P}});
 let H=G.map(g=>g.P).reduce(max).add(one),item=G.map(g=>H.sub(g.l));
 for(let mask=0;mask<1<<m;mask++){
  let product=one,score=z;
  for(let i=0;i<m;i++)if(mask>>i&1){
   const g=G[i],x=H.sub(g.P);
   let sr2=one,sr1=d.mul(sr2),bv=one.sub(one.sub(d.mul(sr1)).mul(one.sub(g.u.mul(sr2)))),rt=one.sub(one.sub(bv).mul(one.sub(d.mul(sr1))));
   if(!rt.eq(g.q))throw Error("survival");
   let sum=H.sub(x.add(two)).mul(bv).add(H.sub(x.add(one)).mul(d.mul(sr1))).add(d.mul(sr1)).add(two.mul(g.u.mul(sr2))).add(sr1).add(x).add(rt);
   if(!sum.eq(item[i]))throw Error("score");
   score=score.add(sum);product=product.mul(one.sub(rt));
  }
  score=score.add(Q.mul(one.sub(product)));let rhs=z,prod=one;
  for(let i=0;i<m;i++)if(mask>>i&1){rhs=rhs.add(item[i]);prod=prod.mul(b[i])}
  rhs=rhs.add(Q.mul(one.sub(prod)));if(!rhs.eq(score))throw Error("total");
  subsets++;
 }
 checked++;
}
console.log(JSON.stringify({checked,subsets}));


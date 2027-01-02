// Exact rational diagnostic for the projected-normal fixed-radius extremal constructions.
// Run with Node.js. No floating-point arithmetic or trigonometric functions.
function gcd(a,b){a=a<0n?-a:a;b=b<0n?-b:b;while(b){[a,b]=[b,a%b]}return a}
class Q {
 constructor(a,b=1n){a=BigInt(a);b=BigInt(b);if(b<0){a=-a;b=-b}let g=gcd(a,b);this.a=a/g;this.b=b/g}
 add(y){y=as(y);return new Q(this.a*y.b+y.a*this.b,this.b*y.b)}
 sub(y){y=as(y);return this.add(new Q(-y.a,y.b))}
 mul(y){y=as(y);return new Q(this.a*y.a,this.b*y.b)}
 div(y){y=as(y);return new Q(this.a*y.b,this.b*y.a)}
 cmp(y){y=as(y);let d=this.a*y.b-y.a*this.b;return d===0n?0:d>0n?1:-1}
}
function as(x){return x instanceof Q?x:new Q(x)}
let half=new Q(1,2),one=new Q(1),quarter=new Q(1,4), count=0, tests=0
function eq(a,b){tests++;if(a.cmp(b))throw Error("equality")}
function ge(a,b){tests++;if(a.cmp(b)<0)throw Error("inequality")}
for(let m=2;m<=40;m++)for(let den=1;den<=50;den++)for(let num=0;num<=den;num++){
 let q=new Q(num,den)
 if(q.cmp(new Q(m,m+2))>0||q.cmp(0)==0)continue
 let R2=one.add(q).div(4), T, h, f2, c2, wx,wv,wn
 if(q.cmp(half)<=0){h=one.sub(q);f2=q.mul(one.sub(q));c2=q;T=q.div(one.sub(q));wx=one.sub(q).div(2);wv=q.div(2);wn=half.div(m)}
 else{T=new Q(3).sub(one.div(q));h=half;f2=T.div(4);c2=one.div(q.mul(4));wx=one.sub(q).div(2);wv=wx;wn=q.div(m)}
 eq(h.mul(h).add(f2).add(c2),one) // unit normals
 ge(h,half) // dot with horizontal normal
 ge(one.sub(f2.mul(new Q(m,m-1))),half) // pairwise normal dot
 eq(f2.div(h.mul(h)),T) // exact projected tangent radius
 eq(wx.add(wv).add(wn.mul(m)),one) // barycenter weights
 eq(R2,quarter.add(q.div(4))) // norm of x and x-v
 eq(half.sub(wv).sub(wn.mul(m).mul(h)),new Q(0)) // horizontal barycenter
 let cscale=q.cmp(half)<=0?one:one.div(q.mul(2)) // vertical divided by sqrt(q)
 eq(half.sub(wn.mul(m).mul(cscale)),new Q(0)) // vertical barycenter
 eq(half.sub(h).mul(half.sub(h)).add(f2).add(q.mul(half.sub(cscale).mul(half.sub(cscale)))),R2) // norm of x-n
 if(q.cmp(half)>0){
  ge(T,new Q(0))
  ge(new Q(2*(m-1),m),T) // sharp dimension cap not exceeded
  ge(q.div(one.sub(q)),T) // improvement over first branch
  ge(one.add(T).mul(one.add(one.add(T).mul(q))),new Q(4)) // constrained optimizer at half
 }
 count++;
}
console.log(JSON.stringify({count,tests}))

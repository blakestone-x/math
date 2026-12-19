"use strict";
// Independent finite guards for local four-free cap proof. These checks do not prove the asymptotic estimates.
let audits={endpointRoundingCorners:0,thinWidePairs:0,rankTwoBounds:0,rayProductBounds:0,primitiveOrderCases:0};
function assert(c,msg){if(!c)throw Error(msg);}
const gcd=(a,b)=>b?gcd(b,a%b):Math.abs(a);
for(let n=5;n<=26;n++)for(let q=1;q<=n/2;q++)for(let group=1;group<=4;group++)for(let s=0;s<16;s++){
  // All values are scaled by n; compare worst-case endpoint forms on the rounding-error box.
  let z0=(-100+((s&1)?2:-2))*n,sum=z0, f0=z0*q, f1=z0*(n-q);
  for(let j=1;j<4;j++){
    const sideOwn=j<group, zj=(10+((s&(1<<j))?2:-2))*(sideOwn?n:q);
    sum+=zj; f0+=zj*(sideOwn?q:n); f1+=zj*n;
  }
  assert(sum<0&&f0<0&&f1<0,"Endpoint padding fails");
  audits.endpointRoundingCorners++;
}
for(let ell=2;ell<=20;ell++)for(let h=1;h<ell;h++)if(gcd(h,ell)===1)for(let H=1;H<=20;H++){
  let last=null;
  for(let X=0;X<=10;X++){
    const p=[];
    for(let x=-X;x<=X;x++)for(let y=-H;y<=H;y++){
      if((y-h*x)%ell===0&&(x||y))p.push([x,y]);
    }
    const rank=!p.length?0:p.every(v=>p[0][0]*v[1]===p[0][1]*v[0])?1:2;
    const positive=p.filter(v=>v[1]>0);
    const current={X,rank,p,positive};
    if(rank===2){
      assert(p.length<=20*X*H/ell,"Rescaled rank-two rectangle bound");
      audits.rankTwoBounds++;
    }
    if(rank===1&&positive.length){
      const [x,y]=positive.sort((a,b)=>a[1]-b[1])[0];
      const f=gcd(x,ell);
      assert(y%f===0,"Unit multiplier forces divisibility of y");
      if(x!==0)
        assert(positive.length<=Math.min(X/Math.abs(x),H/y),"Rank-one ray length");
      else
        assert(positive.every(v=>v[1]%ell===0),"Vertical coordinate order");
    }
    if(last){
      assert(last.rank<=rank,"Monotone ranks");
      audits.thinWidePairs++;
      if(last.rank===1&&rank===1&&last.positive.length&&positive.length){
        const [x,y]=positive[0];
        if(x!==0){
          assert(last.positive.length**2*positive.length**2 * y*Math.abs(x)**3<= H*last.X*X**2, "Weighted double-ray product");
          audits.rayProductBounds++;
        }
      }
    }
    last=current;
  }
}
for(let n=4;n<=24;n++)for(let ell=2;ell<=n;ell++)if(n%ell===0){
  for(let a=1;a<n;a++)for(let b=a+1;b<n;b++)for(let c=b+1;c<n;c++)for(let d=c+1;d<n;d++){
    if(gcd(gcd(gcd(gcd(a,b),c),d),n)===1){
      assert([a,b,c,d].some(x=>x%ell!==0),"Primitive tuple in trivial scaled witness");
      audits.primitiveOrderCases++;
    }
  }
}
console.log(audits);

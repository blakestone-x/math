// Exact truncated local examples K=Q(2^(1/m)), m odd >=3.
// O_E/2O_E = F2[a,pi]/(a^m, pi^2+a^(k+1)pi+a), k=(m-1)/2.
for(const m of [3,5,7,9,11,13,15]){
 const k=(m-1)/2,M=(1<<m)-1;
 const mulA=(x,y)=>{let z=0;while(y){if(y&1)z^=x;y>>=1;x=(x<<1)&M;}return z;};
 const add=(x,y)=>[x[0]^y[0],x[1]^y[1]];
 const mul=(x,y)=>{let B=mulA(x[1],y[1]);return [mulA(x[0],y[0])^mulA(B,2),mulA(x[0],y[1])^mulA(x[1],y[0])^mulA(B,1<<(k+1))];};
 const one=[1,0],zero=[0,0],pi=[0,1],spi=[1<<(k+1),1],z0=[1,1<<k];
 const key=x=>x.join(",");
 const inv=(x)=>{let n=add(x,one),p=one,s=one;for(let j=1;j<2*m;j++){p=mul(p,n);s=add(s,p);}if(key(mul(s,x))!==key(one))throw Error("inverse");return s;};
 let ex=new Set(),ring=new Set(),arr=[];
 for(let c=0;c<(1<<k);c++){let x=mul(add(one,mul([c,0],pi)),inv(add(one,mul([c,0],spi))));for(const y of [x,mul(z0,x)]){let d=add(y,one);ex.add(key(d));arr.push(d);ring.add(key(d));ring.add(key(add(one,d)));}}
 if(ex.size!==2**(k+1)||ring.size!==2**(k+2))throw Error("size");
 for(let x of arr)for(let y of arr)if(!ex.has(key(add(x,y))))throw Error("subgroup");
 let high=one;for(let j=0;j<2*m-1;j++)high=mul(high,pi);
 if(key(high)===key(zero)||ring.has(key(high))||key(mul(high,pi))!==key(zero))throw Error("conductor");
 console.log(m,ex.size,ring.size,2**(2*m)/ring.size,key(high));
}


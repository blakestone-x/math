function certificate(P,D=1000000n,M=100){
 const S=10n**18n,ceil=(a,b)=>(a+b-1n)/b;
 let W=[];for(let m=2;m<=2*M*M;m++){let u=m,k=0,phi=m;for(let p=2;p*p<=u;p++)if(u%p===0){u/=p;k++;phi=phi/p*(p-1);if(u%p===0){k=-1;break}}if(k<0)continue;if(u>1){k++;phi=phi/u*(u-1)}if(k%2===1&&phi<=M)for(let j=0;j<phi;j++)W.push(phi)}W.sort((a,b)=>a-b);
 let d=[1n];for(let p0 of P){let p=BigInt(p0),next=[];for(let v of d)for(let q=v;q<=D;q*=p)next.push(q);d=next;}
 d.sort((a,b)=>a<b?-1:a>b?1:0);d.shift();if(d.length>W.length)throw Error('weight coverage');
 let upperHead=0n,lowerRecips=0n;for(let i=0;i<d.length;i++){upperHead+=ceil(S,BigInt(W[i])*d[i]);lowerRecips+=S/d[i];}
 let num=P.reduce((a,p)=>a*BigInt(p),1n),den=P.reduce((a,p)=>a*BigInt(p-1),1n);
 let tail=ceil(S*(num-den),den)-lowerRecips;
 let bound=upperHead+tail;
 return {P,D:String(D),M,weights:W.length,used:d.length,head:String(upperHead),tail:String(tail),bound:String(bound),scale:String(S),pass:bound<S}
}
function universalCert(M,excluded,cnum,cden,tailInv){
 // m <= 2M² independent simple bound, exact sieve for φ and squarefreeness.
 let limit=2*M*M,phi=new Uint32Array(limit+1),mu=new Int8Array(limit+1).fill(1);for(let n=0;n<=limit;n++)phi[n]=n;
 for(let p=2;p<=limit;p++)if(phi[p]===p){for(let j=p;j<=limit;j+=p){phi[j]=phi[j]/p*(p-1);mu[j]*=-1;}if(p*p<=limit)for(let j=p*p;j<=limit;j+=p*p)mu[j]=0;}
 let W=[];for(let m=2;m<=limit;m++)if(mu[m]===-1&&phi[m]<=M)for(let j=0;j<phi[m];j++)W.push(phi[m]);W.sort((a,b)=>a-b);
 let S=10n**18n,head=0n,d=1;for(let phi of W){do{d++}while(excluded.some(p=>d%p===0));let den=BigInt(phi)*BigInt(d);head+=(S+den-1n)/den;}
 // d_i >= cnum/cden * i. Tail ≤ (13/6)*(cden/cnum)*(3/L)^(6/13).
 // Prove <= 1/tailInv by raising both sides to power 13.
 let A=13n*BigInt(cden)*BigInt(tailInv),B=6n*BigInt(cnum),L=BigInt(W.length),tailPass=A**13n*3n**6n<=B**13n*L**6n;
 let upper=head+(S+BigInt(tailInv)-1n)/BigInt(tailInv);
 return {M,excluded,L:W.length,lastD:d,head:String(head),tailInv,tailPass,upper:String(upper),pass:tailPass&&upper<S}
}
console.log(JSON.stringify([[2,3],[2,5,7],[2,3,17],[3,5,7]].map(P=>certificate(P))));
console.log(JSON.stringify([[2,5,7,11,13,17],[2,5,7,11,13,17,19],[2,5,7,11,13,17,19,23]].map(P=>certificate(P,1000000n,200))));
console.log(JSON.stringify([universalCert(100,[2],2,1,10),universalCert(600,[3,5],3,2,80),universalCert(1000,[3,5],3,2,100)]));


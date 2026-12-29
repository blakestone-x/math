console.log((()=>{

let seed=773149;function rand(n){seed=(Math.imul(seed,1664525)+1013904223)>>>0;return seed%n}
let cases=0,finite=0,asym=0,imCases=0;
for(let m=3;m<=12;m++)for(let it=0;it<40;it++){
 let v=Array.from({length:m},()=>BigInt(rand(9)-4)),d=v.reduce((s,x)=>s+x*x,0n);if(!d){v[0]=1n;d=1n}
 let H=Array.from({length:m},(_,i)=>Array.from({length:m},(_,j)=>(i===j?d:0n)-2n*v[i]*v[j]));
 let eig=[[2n,0n],...Array.from({length:m-1},()=>[[0n,0n],[1n,0n],[-1n,0n],[0n,1n],[0n,-2n],[2n,0n],[-2n,0n]][rand(7)])];
 let re=Array.from({length:m},(_,i)=>Array.from({length:m},(_,j)=>H[i].reduce((s,h,k)=>s+h*eig[k][0]*H[k][j],0n)));
 let im=Array.from({length:m},(_,i)=>Array.from({length:m},(_,j)=>H[i].reduce((s,h,k)=>s+h*eig[k][1]*H[k][j],0n)));
 if(eig.some(x=>x[1]))imCases++;
 // T equals strictly upper part of A; E=A-T lower triangular. Divide A by 2d^2.
 let ds=4n*d**4n, best=0n;
 for(let j=0;j<m;j++){let c=0n,r=0n;for(let i=j;i<m;i++)c+=re[i][j]**2n+im[i][j]**2n;for(let i=0;i<=j;i++)r+=re[j][i]**2n+im[j][i]**2n;if(c>best)best=c;if(r>best)best=r}
 if(25n*BigInt(m)*best<26n*ds)throw Error('insufficient column/row norm witness finite');
 finite++;let L=BigInt(Math.floor((m-1)/2)),gap=ds-best*(2n+L);if(gap>0n&&gap*gap>8n*L*best*best)throw Error('insufficient witness asym');
 asym++;cases++;
}
return {cases,finite,asym,imCases,seed:773149};

})());
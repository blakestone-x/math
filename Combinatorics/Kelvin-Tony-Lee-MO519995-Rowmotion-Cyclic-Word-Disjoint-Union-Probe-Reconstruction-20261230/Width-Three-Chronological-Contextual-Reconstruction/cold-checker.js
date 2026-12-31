const maxN=350;
let shapes=0, collisions=0, distinct=0, chrono=0, dyn=0;
function info(a,b,c,D){
 let Q=a*b-b*(b+1)/2,N=a+b+c;
 let K=Q+c*(a+b-(D?2:c+1));
 let T=D?c*(Q-a+1):c*(6*Q-3*a*(c+1)+(c+1)*(c+2))/6;
 if(!Number.isInteger(K)||!Number.isInteger(T))throw Error("integrality");
 let d=Math.min(a-2,b-1,c);
 let sh=D?[a,b,...Array(c).fill(1)]:[a,b,c];
 return {a,b,c,D,K,T,d,sh,N};
}
function transpose(sh){return Array.from({length:sh[0]},(_,i)=>sh.filter(x=>x>i).length)}
function equiv(a,b){return String(a.sh)===String(b.sh)||String(transpose(a.sh))===String(b.sh)}
function rec(x,state){let [i,j,l]=state,{a,b,c,D}=x,p=i<a?i+1:0,q=i>j&&j<b?j+1:0,r=(D?j>0:j>l)&&l<c?l+1:0;return [Math.max(p,q,D?+!!r:r),Math.max(q,D?+!!r:r),r]}
function symbol(x,[i,j,l]){return +(i>j)+(x.D?+(j>0&&(j>1||l===0)):+(j>l))+(l>0)}
function shapeIdeal(x,[i,j,l]){return x.D?[i,j,...Array.from({length:x.c},(_,h)=>+(h<l))]:[i,j,l]}
function idealRec(sh,v){
 let M=[];
 for(let i=0;i<sh.length;i++){let j=v[i]+1;if(j<=sh[i]&&(i===0||v[i-1]>=j))M.push([i,j]);}
 return sh.map((_,i)=>Math.max(0,...M.filter(([k])=>k>=i).map(([,j])=>j)))
}
function idealSymbol(v){return v.filter((x,i)=>x>(v[i+1]||0)).length}
function word(x,validate){let v=[0,0,0],w=[];for(let t=0;t<=x.N;t++){w.push(symbol(x,v));let n=rec(x,v);
 if(validate){let z=shapeIdeal(x,v),nz=shapeIdeal(x,n);if(idealSymbol(z)!==w[t]||String(idealRec(x.sh,z))!==String(nz))throw Error("dynamics");dyn++;}
 v=n;}return w.join("");}
for(let N=6;N<=maxN;N++){let map=new Map;for(let a=3;a<=N-3;a++)for(let b=2;b<=a&&b<=N-a-1;b++){let c=N-a-b;for(let D of [false,true]){
 if(D?(a<4||c<2):(c>b))continue;
 let x=info(a,b,c,D);shapes++;
 // Validate independent all-cell ideal recurrence for all small diagrams.
 if(N<=20)word(x,true);
 let key=[x.K,x.T,x.d].join(":");let L=map.get(key)||[];
 for(let y of L){collisions++;if(equiv(x,y))continue;distinct++;let wx=word(x,true),wy=word(y,true);if(wx===wy)throw Error("chronological collision "+JSON.stringify([x,y]));chrono++;}
 L.push(x);map.set(key,L);
}}}
console.log({maxN,shapes,collisions,distinct,chrono,dyn});


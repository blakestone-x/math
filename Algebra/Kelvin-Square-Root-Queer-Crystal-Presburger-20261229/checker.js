// Node >=18. Exact direct parenthesis stack vs class-reflection update, exits on mismatch.
function forms(S,i){let A=1<<i,B=A<<1,tok=[],stack=[],intervals=[];for(let j=0;j<S.length;j++){let a=!!(S[j]&A),b=!!(S[j]&B);let first=tok.length;if(a)tok.push({j,s:-1,m:-1});if(b)tok.push({j,s:1,m:-1});if(a&&b)intervals.push([first,first+1]);}
for(let k=0;k<tok.length;k++){if(tok[k].s==1)stack.push(k);else if(stack.length){let l=stack.pop();tok[k].m=l;tok[l].m=k;intervals.push([l,k]);}}
let reach=Array(tok.length).fill(-1);for(let [l,r] of intervals)reach[l]=Math.max(reach[l],r);
let F=[];for(let l=0;l<tok.length;){let r=Math.max(l,reach[l]);for(let z=l+1;z<=r;z++)r=Math.max(r,reach[z]);let R=tok[l].s==-1&&tok[l].m==-1,L=tok[r].s==1&&tok[r].m==-1;F.push({a:tok[l].j,b:tok[r].j,R,L});l=r+1;}return F;}
function op(S,i,e){let F=forms(S,i),A=1<<i,B=A<<1;let C=F.find(f=>f.R&&f.L),V=S.slice();if(C){if(e)V[C.b]&=~B;else V[C.a]&=~A;return V;}let f=e?F.find(x=>x.L):F.findLast(x=>x.R);if(!f)return null;if(e)V[f.a]|=A;else V[f.b]|=B;return V;}
function reflected(S,i){let F=forms(S,i).filter(f=>f.R||f.L),r=F.filter(f=>f.R&&!f.L).length,l=F.filter(f=>!f.R&&f.L).length,c=F.length-r-l,A=1<<i,B=A<<1,V=S.slice();for(let j=0;j<F.length;j++){let {a,b}=F[j],R=j<l+c,L=j>=l;if(a==b)V[a]=(V[a]&~(A|B))|(R?A:0)|(L?B:0);else{V[a]=(V[a]&~(A|B))|B|(R?A:0);V[b]=(V[b]&~(A|B))|A|(L?B:0);}}return V;}
function same(a,b){return a.join()==b.join();}
let total=0,moves=0,ref=0;
for(let n=2;n<=4;n++){let M=(1<<n)-1;let lim=n==2?9:n==3?6:4;for(let m=1;m<=lim;m++){let S=Array(m).fill(1);for(let x=0;x<M**m;x++){let k=x;for(let j=0;j<m;j++){S[j]=1+(k%M);k=Math.floor(k/M);}for(let i=0;i<n-1;i++){let d=0;for(let a of S)d+=!!(a&(1<<i))-!!(a&(2<<i));let V=S.slice();for(let j=0;j<2*Math.abs(d);j++){V=op(V,i,d<0);if(!V)throw Error("missing");}if(!same(V,reflected(S,i)))throw Error(JSON.stringify({n,m,S,i,V,p:reflected(S,i)}));ref++;let W=op(S,i,true);if(W){let pc=a=>a.toString(2).replaceAll("0","").length,sz=v=>v.reduce((q,x)=>q+pc(x),0);if(sz(W)>sz(S)){let Z=op(W,i,true);if(!Z||sz(Z)!=sz(S))throw Error("bad squared");}moves++;}}total++;}}}
console.log({total,ref,moves});
// Expected {total:221019,ref:466755,moves:360030}


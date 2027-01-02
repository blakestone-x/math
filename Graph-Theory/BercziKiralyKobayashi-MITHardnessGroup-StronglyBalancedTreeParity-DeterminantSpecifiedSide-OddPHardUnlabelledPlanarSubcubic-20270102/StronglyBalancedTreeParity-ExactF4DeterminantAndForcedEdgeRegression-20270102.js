// F_4 = F_2[t]/(t^2+t+1). Direct enumeration versus characteristic-two determinant.
const mul=(a,b)=>{let r=0;for(;b;b>>=1){if(b&1)r^=a;a<<=1;if(a&4)a^=7;}return r;};
function det(A){A=A.map(r=>[...r]);let n=A.length,v=1;for(let j=0;j<n;j++){let i=j;while(i<n&&!A[i][j])i++;if(i===n)return 0;[A[i],A[j]]=[A[j],A[i]];let p=A[j][j],q=mul(p,p);v=mul(v,p);for(let i=j+1;i<n;i++){let c=mul(A[i][j],q);for(let k=j;k<n;k++)A[i][k]^=mul(c,A[j][k]);}}return v;}
function cols(n,E,side){let A=Array.from({length:n},()=>Array(n).fill(0));for(let x=0;x<n;x++){let N=E.filter(e=>e[side]===x).map(e=>[e[1-side],e[2]]);for(let [y,w] of N)A[n-1][x]^=w;for(let i=0;i<N.length;i++)for(let j=i+1;j<N.length;j++){let [y,a]=N[i],[z,b]=N[j],w=mul(a,b);if(y<n-1)A[y][x]^=w;if(z<n-1)A[z][x]^=w;}}return det(A);}
function enumeration(n,E){let L=0,R=0,U=0,P=0,HC=0;for(let mask=0;mask<1<<E.length;mask++){let d=Array(2*n).fill(0),p=Array.from({length:2*n},(_,i)=>i),w=1,count=0;function root(x){while(p[x]!==x)x=p[x];return x;}for(let i=0;i<E.length;i++)if(mask>>i&1){let [x,y,a]=E[i];y+=n;d[x]++;d[y]++;w=mul(w,a);count++;p[root(x)]=root(y);}if(!p.every((_,i)=>root(i)===root(0)))continue;if(count===2*n&&d.every(x=>x===2))HC^=1;if(count!==2*n-1)continue;function good(a){return a.filter(x=>x===1).length===1&&a.every(x=>x===1||x===2);}let l=good(d.slice(0,n)),r=good(d.slice(n));if(l)L^=w;if(r)R^=w;if(l||r)U^=1;if(l&&r)P^=1;}return {L,R,U,P,HC};}
let cases=0,reductions=0;for(let n=1;n<=3;n++)for(let mask=0;mask<1<<(n*n);mask++){
 let E=[];for(let x=0;x<n;x++)for(let y=0;y<n;y++)if(mask>>(x*n+y)&1)E.push([x,y,1+(3*x+2*y+mask)%3]);let C=enumeration(n,E);if(C.L!==cols(n,E,0)||C.R!==cols(n,E,1))throw Error('weighted determinant');
 E=E.map(([x,y])=>[x,y,1]);C=enumeration(n,E);if(C.L!==cols(n,E,0)||C.R!==cols(n,E,1)||C.U!==(C.L^C.R^C.P))throw Error('binary parity');cases++;
 let a=Array.from({length:n},(_,x)=>E.filter(e=>e[0]===x).length),b=Array.from({length:n},(_,y)=>E.filter(e=>e[1]===y).length);
 if(a.some(x=>x<2)||b.some(x=>x<2)||!a.includes(3)||!b.includes(3))continue;
 let i=E.findIndex(e=>a[e[0]]===2||b[e[1]]===2);if(i<0)continue;let [x,y]=E[i],B=E.filter((_,j)=>i!==j).concat([[x,n,1],[n,y,1]]),D=enumeration(n+1,B);
 if(D.L||D.R||D.P!==C.HC||D.U!==C.HC)throw Error('forced cycle edge parity');reductions++;
}
console.log('PASS weighted F4 / binary determinant and union comparisons',cases,'forced edge reductions',reductions);
function len(w,start){w=w.slice();let i=start,t=0;while(i>=0&&i<w.length-1){let d=w[i]<w[i+1]?1:-1;[w[i],w[i+1]]=[w[i+1],w[i]];i+=d;if(++t>w.length*w.length)throw Error('cycle')}return t}
function perm(a,k,f){if(k===a.length){f(a);return;}for(let j=k;j<a.length;j++){[a[k],a[j]]=[a[j],a[k]];perm(a,k+1,f);[a[k],a[j]]=[a[j],a[k]]}}
let checks=0
for(let m=1;m<=8;m++){
 let a=Array.from({length:m+1},(_,i)=>i+1),best=0,bw=null,bi=0
 perm(a,0,w=>{for(let i=0;i<m;i++){checks++;let n=len(w,i);if(n>best){best=n;bw=w.slice();bi=i}}})
 if(best!==m*(m+1)/2)throw Error([m,best])
 console.log('m',m,'max',best,'word',bw.join(','),'marker',bi+1)
}
console.log('distinct initial-state checks',checks)

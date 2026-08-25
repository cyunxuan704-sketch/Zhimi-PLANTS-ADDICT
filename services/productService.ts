import {products} from '@/data/products'; export const productService={list:async()=>products,getBySlug:async(slug:string)=>products.find(p=>p.slug===slug)};

import {articles} from '@/data/journal'; export const journalService={list:async()=>articles,getBySlug:async(slug:string)=>articles.find(a=>a.slug===slug)};

import {plants} from '@/data/plants'; export const plantService={list:async()=>plants,getBySlug:async(slug:string)=>plants.find(p=>p.slug===slug)};

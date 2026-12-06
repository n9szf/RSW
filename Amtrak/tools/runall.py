import csv,json,parse,sys
from concurrent.futures import ProcessPoolExecutor
rows=list(csv.DictReader(open('/mnt/user-data/outputs/cmo/CMO-117 page index.csv')))
def go(r):
    try: a=parse.full(int(r['pdf_page']))
    except Exception as e: a={'page':int(r['pdf_page']),'err':repr(e)}
    a['row']=r; return a
with ProcessPoolExecutor(4) as ex: res=list(ex.map(go,rows))
json.dump(res,open('all.json','w'),default=float)
ok=[a for a in res if 'feats' in a]
print('ok',len(ok),'err',len(res)-len(ok))
import collections; print(collections.Counter(a.get('err') for a in res if 'feats' not in a))

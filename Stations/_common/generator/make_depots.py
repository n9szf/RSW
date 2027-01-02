import sys, json, os, subprocess
sys.path.insert(0, '/tmp/gen'); from stations import S
ROOT = '/mnt/user-data/outputs/stations_lib/Stations'
def lit(v): return json.dumps(v).replace('null', 'undef')
COLS = json.load(open('/tmp/gen/colours.json'))
CUSTOM = {'Racine_Junction', 'Fond_du_Lac', 'Columbus', 'Milton', 'Mayville', 'Corliss', 'Richland_Center',
          'Winona', 'Red_Wing', 'Great_Falls', 'Mitchell', 'Owatonna', 'Ontonagon', 'Channing', 'St_Maries', 'Fargo', 'Prairie_du_Chien',
          'Sanborn', 'Hastings', 'Crivitz', 'Lanark', 'Deerfield', 'Montevideo', 'Merrill', 'Wausau', 'Wabasha', 'Lewistown', 'Beloit',
          'Lake_City', 'Ortonville', 'Charles_City', 'Seymour', 'Wolsey', 'Emmetsburg', 'Wausaukee', 'Tama', 'Postville', 'Freeport', 'Monroe',
          'Spencer', 'Olivia', 'Faribault', 'Oshkosh', 'Hettinger', 'Sagola', 'Ringling', 'Bedford', 'Champion', 'Menominee',
          'Wells', 'Canton', 'Marmarth', 'Lone_Rock', 'Farmington', 'Marengo', 'Mount_Carroll', 'McLaughlin', 'Woonsocket', 'Mapleton',
          'Moravia', 'Clinton', 'Amberg', 'Maxwell', 'Ossian', 'Manning', 'Andover', 'Guttenberg', 'Marquette', 'Hartley', 'Panora',
          'Lohrville', 'Redfield', 'Mauston', 'Lansing', 'Glencoe', 'Jefferson', 'Clear_Lake', 'Racine', 'Inwood',
          'Storm_Lake', 'Marathon', 'Garner', 'Preston', 'Fayette', 'Adel', 'Delmar', 'Yale', 'Leaf_River', 'Coalmont', 'Worley', 'Clarkia',
          'Plummer_Junction', 'Iron_River', 'North_Prairie', 'Avalon', 'Rock_Valley', 'Spirit_Lake', 'Sigourney', 'Algona',
          'Linton', 'Excelsior_Springs', 'Arnolds_Park', 'Fairmont', 'Granite_Falls', 'Williamsburg', 'Choteau', 'Republic', 'Zumbrota', 'Alberton', 'Blakesburg', 'Winnebago', 'Sidnaw', 'Renville', 'Lanesboro', 'Stambaugh', 'McGregor', 'Blooming_Prairie', 'Fonda', 'Washington', 'Grass_Range', 'Lombard', 'Highwood', 'Martinsdale', 'Melstone', 'Coffee_Creek', 'Moore', 'Regent', 'Chamberlain', 'Armour', 'Interior', 'Ruthven', 'Milford', 'Churdan', 'Jackson', 'Pipestone', 'Spring_Valley', 'Lawson', 'Hutchinson', 'Northfield',
          # nightly buildings 2026-12-19
          'Woodward', 'Tekoa', 'Scotland', 'Appleton', 'Superior', 'Hull', 'Parker', 'Chilton', 'Tripp', 'Maquoketa', 'Lemmon', 'Auburn', 'Yankton', 'Sumner', 'Ellendale', 'Hartford', 'Lavina', 'Vermillion', 'Elkhart_Lake', 'Chehalis',
          # nightly buildings 2026-12-19 afternoon (50 run)
          'Council_Bluffs', 'Scranton', 'Tomah', 'Selby', 'Crystal_Falls', 'McFarland', 'Bridgewater', 'Ryegate', 'Akron', 'Rapid_City', 'Sheldon', 'Waupun', 'Waldo', 'Morristown', 'Neola', 'Webster', 'Clive', 'Roundup', 'Cedar_Rapids', 'Sac_City', 'Ripon', 'Coon_Rapids', 'Winnett', 'Madison_SD', 'Lake_Andes', 'Roscoe', 'Baker', 'Port_Angeles', 'Raymond', 'Cresco', 'Mazomanie', 'Granger', 'Decorah', 'Newport', 'Crane', 'Everett', 'Heafford_Junction', 'Camp_Douglas', 'Reeseville', 'White_Bluffs', 'Pewaukee', 'Piedmont', 'Marinette', 'New_England', 'Flandreau', 'Geraldine', 'Mass_City', 'Woodruff', 'Stiles_Junction', 'Genoa',
          # nightly buildings 2026-12-19 evening
          'Redfield_SD', 'Mellette', 'McIntosh', 'Alexandria', 'Britton', 'Terry', 'Mildred', 'Beaver_Dam', 'Elm_Grove', 'Mineral_Point', 'Bellevue', 'LeRoy', 'Kent', 'Enumclaw', 'North_Puyallup', 'Calder', 'Cowgill', 'Chillicothe', 'Libertyville', 'Western_Avenue',
          # Milton Junction hand-built 20 Dec 2026 (no plan; jerkinhead roof drawn in the station file)
          # nightly buildings 2026-12-20 (rerun 21 Dec)
          'Cologne', 'Byron', 'Reno', 'Graceville', 'Russell', 'Britt', 'Keystone', 'Denton', 'Weaver', 'Monona', 'Kellogg', 'Charter_Oak', 'Kirkland', 'Mendota', 'Wauwatosa', 'Davis_Junction', 'Minnesota_City', 'Berlin', 'Rondout', 'Dakota',
          # nightly buildings 2026-12-21
          'Grays_Lake', 'Elk_Point', 'Mina', 'Ipswich', 'Forest_Glen', 'Marion_Junction', 'Jefferson_SD', 'Colman', 'Lamoille', 'Jackson_Junction',
          # batch of 75 stations 2026-12-22
          'Davenport', 'Moline', 'Eau_Claire', 'Bellingham', 'Chicago_Heights', 'Mankato', 'Elmwood_Park', 'East_Moline', 'Albert_Lea', 'Menasha', 'Stillwater', 'Oconto', 'Seymour_IN', 'St_Louis_Park', 'Port_Townsend', 'Mendota_IL', 'Rochelle', 'Hopkins', 'Wahpeton', 'River_Grove', 'Bettendorf', 'Franklin_Park', 'Snohomish', 'Bayport', 'Fulton', 'Sisseton', 'Shakopee', 'Madrid', 'Rockwell_City', 'Nekoosa', 'Morton_Grove', 'Bensenville', 'Dell_Rapids', 'Wheaton', 'Lynden', 'Schofield', 'Waterloo', 'Preston_MN', 'Omro', 'Sauk_City', 'Tyndall', 'Le_Center', 'Strawberry_Point', 'Bird_Island', 'Nora_Springs', 'Shullsburg', 'Rushford', 'Randolph', 'Warren', 'Mapleton_MN', 'Hector', 'Sherburn', 'Spirit_Lake_ID', 'Prairie_du_Sac', 'Eatonville', 'Forreston', 'Houston', 'Bowman', 'Spring_Grove', 'Harmony', 'Le_Claire', 'Poynette', 'Spring_Green', 'North_English', 'Port_Byron', 'Bangor', 'Dana', 'Hopkinton', 'Necedah', 'Rothschild', 'Edgeley', 'Elnora', 'Sabula', 'Soldiers_Grove', 'Albert_City',
          'Rio', 'Norwood', 'Stewart',      # 2026-12-22
          # second batch of 75 stations 2026-12-22
          'Hampshire', 'Bowdle', 'Albany_WI', 'Farley', 'Wood_Dale', 'Edgewood', 'Grand_Meadow', 'Roselle', 'Arlington', 'Adams', 'Springfield_SD', 'Sumas', 'Manhattan', 'North_Bend', 'Westport', 'Milan', 'Belgrade', 'Random_Lake', 'Bartlett', 'Springville', 'Presho', 'Lime_Springs', 'Shannon', 'Pittsville', 'Sussex', 'Hokah', 'Lonsdale', 'Hawkeye', 'Alden', 'Black_Earth', 'Everly', 'Wykoff', 'Wauzeka', 'Timber_Lake', 'Orfordville', 'Artesian', 'Lost_Nation', 'Java', 'Albany_IL', 'Melbourne', 'Hudson', 'Belmont', 'Coon_Valley', 'Delmont', 'Dupree', 'Summit', 'Good_Thunder', 'Wanamingo', 'Alpena', 'Chula', 'Granada', 'Saukville', 'Volga_City', 'Defiance', 'Avoca', 'Princeton', 'Tabor', 'Dickens', 'Wadena', 'Rosemount', 'Chandler', 'Stickney', 'Rathbun', 'Prior_Lake', 'Medford', 'Elk_River', 'Lytton', 'Standard', 'Stillman_Valley', 'Peterson', 'South_Wayne', 'Newhall', 'Selfridge', 'Steuben', 'Elizabethtown',
          # last batch with a 1940 population, 2026-12-22
          'Deary', 'Odessa', 'Miles', 'Adell', 'Pound', 'Wentworth', 'Rembrandt', 'Winifred', 'Linden', 'Farmersburg', 'Everson', 'Hornick', 'Watson', 'Dawson', 'Eldridge', 'Plato', 'Arena', 'Ludlow', 'Bell_Center', 'Reeder', 'Ubet', 'Wakpala', 'Haynes', 'Bearmouth', 'Drummond', 'Gold_Creek', 'Garrison', 'Fairfax', 'Fort_Atkinson', 'Rose_Creek', 'Elberon', 'Panama', 'Waterville', 'Hammond', 'Underwood', 'Waldorf', 'Trent', 'Chancellor', 'Alpha', 'White_Rock', 'Hollandale', 'Reliance', 'Martelle', 'Abercrombie', 'Zumbro_Falls', 'Okabena', 'Spaulding', 'Spring_Grove_IL', 'Luana', 'Oacoma', 'Whalan', 'Draper', 'Belvidere', 'Minneiska', 'Hayward', 'Osgood', 'Ferguson', 'Corona', 'Adeline', 'Cylinder', 'Monango', 'Rockland', 'Nemaha', 'Jolley', 'Birmingham', 'Butler', 'Taopi', 'Green_Island', 'Bassett', 'Luther', 'Toronto', 'Florence', 'Long_Grove', 'Fostoria', 'Truesdale', 'Afton', 'Chanhassen', 'Rodney', 'Pingree_Grove', 'Vining', 'Twin_Brooks', 'Dolton', 'Morley', 'Dante', 'Bucyrus', 'Spragueville', 'Welton', 'Donahue', 'Aspinwall', 'Osterdock', 'Hatfield', 'Donnan', 'Gascoyne',
          # nightly buildings 2026-12-22 (largest cities first)
          'Evanston', 'Joliet', 'De_Kalb', 'Winneconne', 'Grayland', 'Newport_MN', 'Linton_ND', 'Trail_City', 'Babcock', 'Brandon',
          # towns with a 1940 census figure, 2026-12-23 (253 stations)
          'West_Allis', 'Durand', 'New_Holstein', 'Menomonee_Falls', 'Middleton', 'Port_Edwards', 'Grafton_WI', 'New_Glarus', 'Pardeeville', 'Union_Grove', 'Markesan', 'Clinton_WI', 'Viola', 'Monticello', 'Palmyra', 'Cashton', 'Wyocena', 'Cambria', 'Thiensville', 'De_Forest', 'Brokaw', 'Lena', 'Marshall', 'Fall_River', 'Eagle', 'Blue_River', 'Lannon', 'Cross_Plains', 'Fredonia', 'Lyndon', 'Junction_City', 'Gratiot', 'Fairwater', 'Germantown', 'Iron_Ridge', 'Browntown', 'Chaseburg', 'Merton', 'Doylestown', 'Melvina', 'Caledonia', 'Chaska', 'Montgomery', 'Lakefield', 'Cannon_Falls', 'Kenyon', 'Fulda', 'Edgerton_MN', 'La_Crescent', 'Sacred_Heart', 'Mabel', 'Brownton', 'Buffalo_Lake', 'Clinton_MN', 'Welcome', 'Lakeville', 'Mazeppa', 'Minnesota_Lake', 'Carver', 'Lyle', 'Dundas', 'Brownsdale', 'Danube', 'Easton', 'Delavan_MN', 'Cleveland', 'Fountain', 'Dexter', 'Brownsville', 'St_Clair', 'Dumont', 'Millville', 'Correll', 'Kinbrae', 'Oglesby', 'Depue', 'Northbrook', 'Ladd', 'Rockton', 'Fox_Lake_IL', 'Granville', 'Itasca', 'Gurnee', 'Manhattan_IL', 'Cherry', 'Hampton', 'Thomson', 'Seatonville', 'Cordova', 'Round_Lake', 'Davis', 'Cedar_Point', 'Dakota_IL', 'Kingston', 'Steward', 'Golf', 'Rock_City', 'Eureka', 'Wessington_Springs', 'Wagner', 'Parkston', 'Howard', 'Lennox', 'Platte', 'Kimball', 'Freeman', 'Menno', 'Groton', 'Waubay', 'Faulkton', 'Avon', 'Plankinton', 'Big_Stone_City', 'Murdo', 'Bristol', 'Wilmot', 'Geddes', 'Hosmer', 'Faith', 'White_Lake', 'Isabel', 'Emery', 'Kadoka', 'Corsica', 'Langford', 'Frederick', 'Egan', 'Mount_Vernon', 'Kennebec', 'Oldham', 'Eagle_Butte', 'Pierpont', 'Letcher', 'Ethan', 'Vienna', 'Bradley', 'Worthing', 'Gayville', 'Garden_City', 'Peever', 'Baltic', 'Ramona', 'Pukwana', 'Orient', 'Winfred', 'Tulare', 'Harrisburg', 'Lesterville', 'Lane', 'Ortley', 'Erwin', 'Marvin', 'Hillsview', 'Lily', 'Ravinia', 'Fairview', 'Newark', 'Virgil', 'Meckling', 'Glenham', 'Roswell', 'Vilas', 'Loyalton', 'Naples', 'Post_Falls', 'Rathdrum', 'Montesano', 'Monroe_WA', 'Cosmopolis', 'Sequim', 'Rosalia', 'Cusick', 'Moses_Lake', 'DeWitt', 'Elkader', 'Cascade', 'Calmar', 'Camanche', 'Hedrick', 'Olin', 'Oxford_Junction', 'Bayard', 'Whittemore', 'Wyoming', 'Richland_IA', 'Cambridge', 'New_Albin', 'Ute', 'Van_Horne', 'Slater', 'Lawler', 'Collins', 'Grimes', 'Boyden', 'Waukee', 'Wesley', 'Waucoma', 'Bagley', 'Plymouth_IA', 'Delhi', 'Rudd', 'Greeley', 'Persia', 'Dedham', 'Huxley', 'Templeton', 'Rhodes', 'Harpers_Ferry', 'Atkins', 'Worthington', 'Ridgeway', 'Earling', 'Portsmouth', 'Ionia', 'Jamaica', 'Arion', 'Okoboji', 'Parnell', 'Grafton_IA', 'Webb', 'Castalia', 'Chester', 'Dixon', 'Varina', 'Center_Junction', 'North_Buena_Vista', 'Delaware', 'Westfield', 'St_Olaf', 'Webster_IA', 'Bouton', 'Clayton', 'Carpenter', 'Chatsworth', 'Hayesville', 'Zwingle', 'Bernard', 'Plevna', 'Ismay', 'Oolitic', 'Odon', 'Strasburg', 'Fairmount', 'Elgin', 'Zeeland', 'Hague', 'New_Leipzig', 'Rhame', 'Leith', 'Braymer', 'Laredo', 'Newtown', 'Elmira',
          # nightly buildings 2026-12-23 (hand-built)
          'Hubbleton', 'Ixonia', 'Somers', 'Medinah', 'Okauchee', 'Gordons_Ferry', 'Cheneyville', 'Cragin', 'Ontarioville', 'Wadsworth',
          # nightly buildings 2026-12-24 (hand-built)
          'Buffalo_IA', 'Bryant', 'Coeur_d_Alene', 'Freetown', 'Williams_IN', 'Freeborn', 'Huntley', 'Iona', 'Lansing_MN', 'Matawan',
          'Pemberton', 'Rapidan', 'Webster_MN', 'Wegdahl', 'Dawn', 'Carterville', 'Fairfield', 'Ingomar', 'Musselshell', 'Vananda',
          # nightly buildings 2026-12-26 (hand-built)
          'Bentley', 'Christine', 'Havelock', 'Wild_Rice', 'Fedora', 'Greenway', 'La_Plant', 'Okaton', 'Warner', 'Westport_SD',
          'Maple_Valley', 'Mineral_WA', 'Caledonia_WI', 'Dancy', 'Dexterville', 'Franksville', 'Irma', 'Kansasville', 'Knowles_WI', 'Lyons_WI',
          'South_Montesano', 'Sherwood', 'Linwood', 'Ashton', 'Vivian', 'Mayfair', 'Nestoria', 'Beloit_IA', 'Calliope', 'Waukon_Jct',
          # nightly buildings 2026-12-29
          'Fernwood', 'Harvard', 'Potlatch', 'Princeton_ID', 'St_Joe', 'Edgebrook', 'Hanson_Park', 'Hermosa',
          'Long_Lake', 'Mont_Clare', 'Wilkinson', 'Wilton_IL', 'Heltonville', 'West_Clinton', 'Armstrong', 'Biscay', 'Dahlgren', 'Miloma',
          # nightly buildings 2026-12-31
          'Wirock', 'Agawam', 'Danvers', 'Hilger', 'Falls_Yard', 'Gallatin_Gateway',
          'Menard', 'Montague', 'Roy', 'Springhill', 'Teigen', 'Waltham', 'Brisbane', 'Buffalo_Springs', 'Raleigh', 'Shields',
          'Milton_Junction'}   # nightly buildings 18 Dec 2026 (hand-built)   # nightly buildings 17 Dec 2026 (hand-built)   # nightly buildings 16 Dec 2026 evening run (hand-built)   # nightly buildings 16 Dec 2026 second run (hand-built)   # nightly buildings 16 Dec 2026 (hand-built)   # nightly buildings 15 Dec 2026 (hand-built)   # nightly buildings 12 Dec 2026 evening (hand-built)   # nightly buildings 12 Dec 2026 (hand-built)   # nightly buildings 11 Dec 2026 (hand-built)   # Milton hand-built from B-1626/B-1628, 10 Dec 2026   # hand-built files - do not overwrite
for key, d in S.items():
    if key in CUSTOM: continue
    if key in COLS:
        c = COLS[key]; d['coltxt'] = '// COLOURS measured from photos 24 Nov 2026: ' + c['note'] + '\n' + ''.join(f'{k} = "{v}";\n' for k, v in c['set'].items())
    b0=d['blocks'][0]; ridge=max(b[4]+b[5]*min(b[1],b[3])/2 for b in d['blocks'])
    d['chims']=[[c[0],c[1],max(c[2],ridge+3)] for c in d.get('chims',[])]
    folder = os.path.join(ROOT, d['folder']); os.makedirs(folder + '/OpenSCAD', exist_ok=True); os.makedirs(folder + '/Notes', exist_ok=True); os.makedirs(folder + '/Reference', exist_ok=True)
    fn = key + ('_House.scad' if 'freight' in key else '_Depot.scad')
    fn = fn.replace('Walworth_freight_House', 'Walworth_Freight_House')
    d['file'] = fn
    txt = f"""// =====================================================================
//  MILWAUKEE ROAD - {d['title'].upper()}
//  Source: {d['src']}.  Drawings are private reference (in copyright):
//  Research Library / RSW / Stations / Standard depots / Album of Depot Plans 1919.
//  Rib Side Works, 24 Nov 2026. FIRST SHAPE MODEL for review - not cut into print sections.
//  KNOWN (from the sheet): {d['known']}.
//  ESTIMATE: wall and ridge heights where not written, window count and spacing, colours.
//  Built with the shared depot builder ../../../_common/rsw_depot.scad (x along the track,
//  y = 0 town side, track side +y, feet).  SCALE: 29 = G, 48 = O, 87 = HO.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
{d.get('coltxt', '')}
depot(blocks = {lit(d['blocks'])},
      pavs   = {lit(d.get('pavs', []))},
      wins   = {lit(d.get('wins', []))},
      doors  = {lit(d.get('doors', []))},
      bays   = {lit(d.get('bays', []))},
      chims  = {lit(d.get('chims', []))},
      plat   = {lit(d.get('plat', 0))});
"""
    open(os.path.join(folder, 'OpenSCAD', fn), 'w').write(txt)
json.dump({k: {kk: v[kk] for kk in ('folder', 'file', 'title', 'src', 'known', 'miles')} for k, v in S.items()}, open('/tmp/gen/index.json', 'w'), indent=1)
print(len(S), 'stations')

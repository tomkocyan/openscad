# Stojánek na kávové příslušenství

Jednotky jsou milimetry.

- `coffee_stand.scad` — první seriózní verze, rovný kvádr
- `coffee_stand_funky.scad` — hravá verze ve tvaru kávového zrna
- `coffee_stand_lelit.scad` — třetí verze k Lelit Bianca V3 a mlýnku Eureka

## Místo a tisk

| Limit | Hodnota | Poznámka |
| --- | --- | --- |
| Šířka místa | 105 mm | Mezi kávovarem a knock boxem. Stojánek nesmí být širší. |
| Tiskárna | Bambu Lab X2D | |
| Tisková plocha, hlavní tryska | 256 × 256 × 260 mm | Délka stojánku je limitovaná touto plochou. |
| Tisková plocha, obě trysky | 235,5 × 256 × 256 mm | Společný prostor obou trysek. V ose X je kratší. |

Na délku je maximum 256 mm při tisku hlavní tryskou. Při tisku oběma tryskami je v jedné ose jen 235,5 mm.

Tisk dnem na podložce, bez podpěr.

## Rozložení

Zepředu dozadu:

1. Distributor, základnou dolů
2. Dávkovací límec na výšku, na hraně, kruhem dopředu
3. Tamper, základnou dolů
4. Vzadu vlevo štětec, vpravo jehlový distributor

Výchozí vnější rozměr stojánku je 100 mm na šířku, aby se vešel do 105 mm. Délka vychází z rozměrů kusů a mezer, výška je 32 mm.

Tamper i distributor sedí límcem na horní ploše. Základna zapadne do kapsy. Dávkovací límec stojí ve štěrbině. Štětec a jehlový distributor stojí v dírách.

## Tamper

Stojí základnou dolů. Základna vyčnívá pod límcem, límec je širší a v košíku se opírá o okraj.

| Rozměr | Hodnota | Stav |
| --- | --- | --- |
| Průměr základny | 58,4 mm | změřeno |
| Průměr límce | 68,5 mm | změřeno |
| Základna pod límcem | 6 mm | změřeno při současném nastavení. Základna je nastavitelná. |
| Tloušťka límce | 1,6 mm | zatím nezměřeno, jen náhled |
| Průměr rukojeti | | chybí |
| Celková výška | | chybí |

## Distributor

Stejné usazení jako tamper: základnou dolů.

| Rozměr | Hodnota | Stav |
| --- | --- | --- |
| Průměr základny | 58,55 mm | změřeno |
| Průměr límce | 64 mm | změřeno |
| Základna pod límcem | 6,5 mm | změřeno při současném nastavení. Základna je nastavitelná. |
| Tloušťka límce | 1,6 mm | zatím nezměřeno, jen náhled |
| Celková výška | | chybí |

## Dávkovací límec

Rocket Espresso Milano. Na stojánku stojí na výšku, na hraně.

| Rozměr | Hodnota | Stav |
| --- | --- | --- |
| Vnější průměr | 79 mm | změřeno. Na hraně je to výška kusu. |
| Výška | 15,1 mm | změřeno. Na hraně je to tloušťka, kterou drží stojánek. |
| Vnitřní průměr | 58 mm | zatím nezměřeno, jen náhled |

## Štětec

Stojí v díře vzadu vlevo.

| Rozměr | Hodnota | Stav |
| --- | --- | --- |
| Průměr | 21 mm | změřeno |
| Délka | 80 mm | zatím nezměřeno, jen náhled |

## Jehlový distributor

Rukojeť nemá rovný válec. Dole je širší, v pase užší, nahoře u jehel zase trochu širší. Stojí v díře vzadu vpravo, díra se řídí průměrem dole 21,4 mm.

| Rozměr | Hodnota | Stav |
| --- | --- | --- |
| Průměr dole | 21,4 mm | změřeno |
| Průměr v pase | 16 mm | zatím nezměřeno, jen náhled |
| Průměr nahoře | 20 mm | zatím nezměřeno, jen náhled |
| Výška rukojeti | 70 mm | zatím nezměřeno, jen náhled |

## Verze

### Seriózní
Rovný stojánek 100 × 212,2 × 32 mm. Soubor `coffee_stand.scad`.
- vůle kapes 0,7 mm na stranu, děr a štěrbiny 0,8 mm na stranu
- ústí kapes, štěrbiny a děr má zkosení 0,5 mm
- horní obvodová hrana má zkosení 1 mm, spodní 0,6 mm
- kapsy tamperu a distributoru jsou hluboké 20 mm, ať unesou i víc vysunutou základnu

### Funky
Stojánek ve tvaru kávového zrna. Soubor `coffee_stand_funky.scad`.
- šířka 104 mm, délka 251,4 mm
- plošky pro nářadí jsou ve výšce 32 mm, hřbet zrna má 44 mm
- stejné rozložení a stejné kapsy jako u seriózní verze
- oválný obrys, klenutý hřbet a hluboká rýha uprostřed
- stačí jedna barva
- tisk dnem na podložce, bez podpěr

### Lelit
Stojánek k Lelit Bianca V3 a mlýnku Eureka. Soubor `coffee_stand_lelit.scad`.
- šířka 100 mm, délka 211,4 mm, výška včetně nožek 35,2 mm
- stejné rozložení a stejné kapsy jako u seriózní verze
- krémové tělo, světlá dřevěná deska a kulaté dřevěné nožky jako u Biancy
- na X2D dvě barvy: krém a dřevo
- v Customizeru `part` umí vyexportovat jen tělo, jen dřevo, nebo obojí

## Co ještě chybí

- tloušťka límce tamperu a distributoru
- výška tamperu a distributoru, průměr rukojeti tamperu
- vnitřní průměr dávkovacího límce
- délka štětce
- pás, horní průměr a výška jehlového distributoru

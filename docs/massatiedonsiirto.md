---
title: "Retkeilykohteiden massatiedonsiirto Lipakseen"
subtitle: "Ohje kunnille, yhdistyksille ja muille kohteiden ylläpitäjille"
author: "Lauri Koivunen, Turun yliopisto (Digiretki-hanke)"
date: "16.12.2026"
lang: fi
documentclass: article
papersize: a4
geometry: margin=2.3cm
fontsize: 11pt
mainfont: "DejaVu Sans"
monofont: "DejaVu Sans Mono"
colorlinks: true
linkcolor: blue
urlcolor: blue
toc: true
toc-depth: 2
header-includes:
  - \usepackage{float}
  - \floatplacement{figure}{H}
  - \usepackage{longtable}
  - \renewcommand{\contentsname}{Sisällys}
toc-title: "Sisällys"
---

# Kenelle ohje on tarkoitettu?

Tämä ohje on kirjoitettu henkilöille, joilla on hallussaan **useita
retkeilykohteita tai -reittejä** (esim. kymmeniä tai satoja laavuja,
opastauluja, pysäköintipaikkoja tai luontopolkuja) ja jotka haluavat ne
kerralla näkyviin valtakunnalliseen [Lipas](https://www.lipas.fi/)-järjestelmään
ja sitä kautta [Luontoon.fi](https://www.luontoon.fi/)-palveluun.

**Vaatimukset:**

- taulukkolaskentaohjelman (Excel, LibreOffice Calc) perustaidot
- tarvittaessa apua paikkatietoasiantuntijalta (esim. QGIS tai Python).

*Jos kohteita on vain muutama, ne kannattaa lisätä suoraan Lipaksen
käyttöliittymässä (lipas.fi) – massatiedonsiirto on järkevä vasta, kun
käsin syöttäminen olisi liian työlästä.*

# Mitä massatiedonsiirto käytännössä on?

Massatiedonsiirto on [Digiretki-hankkeessa](https://tt.utu.fi/sweng/digiretki-fi/) käytetty ja todettu toimintatapa:

1. Kohteiden ylläpitäjä kokoaa kohteet **yhteen CSV-taulukkoon** sovitulla
   rakenteella. (piste- ja reittikohteet voivat olla kuitenkin erikseen)
2. Taulukko lähetetään **sähköpostilla Lipas-ylläpidolle** (Jyväskylän
   yliopisto, `lipasinfo@jyu.fi`).
3. Lipas-ylläpito tuo kohteet järjestelmään **vedoksina** (ei vielä
   julkisia) ja palauttaa taulukon, jossa jokaisen kohteen oma tunniste on
   yhdistetty uuteen Lipas-tunnisteeseen.
4. Ylläpitäjä **tarkistaa ja viimeistelee** vedokset Lipaksessa ja julkaisee
   ne. Tämän jälkeen kohteita ylläpidetään suoraan Lipaksessa.

Kulku on esitetty kaaviona [kuvassa \ref*{fig-prosessi}](#fig-prosessi).

![Massatiedonsiirron kulku.](kuvat/prosessi.pdf){#fig-prosessi height=66%}

Digiretki-hankkeessa tällä tavalla siirrettiin Varsinais-Suomesta:

| Siirto | Aineisto | Lopputulos Lipaksessa (syksy 2026) |
|---|---|---|
| syys–joulukuu 2025 | Virma-pistekohteet: 1319, joista 277 jo Lipaksessa → n. 1000 riviä lähetetty | yli 400 kohdetta julkaistu |
| maaliskuu 2026 | Virma-reitit: 566, joista n. 320 jo Lipaksessa → yli 200 riviä lähetetty | 232 reittiä vedoksina (epäonnistuneilta puuttui vielä Lipas-tyyppikoodi) |
| kesä–elokuu 2026 | Tammireitit-pistekohteet: 351, joista n. 20 jo Lipaksessa ja 31 kahviloita tai tilamyyntejä (ei Lipas-tyyppiä) → 291 riviä lähetetty | 44 liikuntapaikkaa ja 247 muuta kohdetta vedoksina |

**HUOM:** Jo Lipaksessa olleet kohteet (selvät kopiot) tunnistettiin ja poistettiin
aineistosta ennen lähettämistä automaatiolla. Automaatiota voinee käyttää jälkikäteenkin (**Tarvitaan**: Lipaksen takaisin lähettämä taulukko, python-osaaja tai mahd. tekoäly kuten Claude Code, mutta tätä ei ole kokeiltu). Kysy kuitenkin Lippaalta ensin ennen deduplikoimattoman koosteen tekoa, hyväksyvätkö he luonnoksiksi suuren määrän duplikaatteja.



Tekniset työkalut (deduplikointi, yms.) ja niiden dokumentaatio löytyvät GitHubista:

- **Tiedonsiirtoratkaisu ja kopioiden tunnistus:**
  <https://github.com/Lounaispaikka/digiretki_to_lipas>
- **Lipas → Virma -suunta ja ylläpito-ohjeet:**
  <https://github.com/Lounaispaikka/virma_lipas>

GitHubin työkalut on tarkoitettu paikkatietokehittäjille. Tämä ohje kuvaa,
miten prosessiin osallistutaan aineiston ylläpitäjän näkökulmasta.

# Vaiheittainen ohje

## Vaihe 1: Rekisteröidy Lipakseen ja pyydä oikeudet

- Luo käyttäjätunnus osoitteessa <https://www.lipas.fi/rekisteroidy> ([kuva \ref*{fig-rekisteroidy}](#fig-rekisteroidy)).
  Tarkemmat ohjeet tunnuksista: [Lipaksen käyttöohjeet](https://www.jyu.fi/fi/liikunta/yhteistyo/lipas-liikunnan-paikkatietojarjestelma/ohjeet-palvelun-kayttoon-ja-tietomalli).
- Kerro rekisteröityessä tai sähköpostilla `lipasinfo@jyu.fi`, minkä kunnan
  tai organisaation kohteita aiot ylläpitää. Lipas-ylläpito lisää
  käyttäjällesi tarvittavat muokkausoikeudet.
- Ilman oikeuksia et pysty myöhemmin tarkistamaan ja julkaisemaan
  vedoksia (vaihe 8).
- Saamasi oikeudet näet kirjautuneena kohdasta **Oma sivu →
  Käyttöoikeudet** ([kuva \ref*{fig-kayttooikeudet}](#fig-kayttooikeudet)).

![Lipaksen rekisteröitymissivu. Rekisteröityminen alkaa sähköpostiosoitteella. (Kuvat: Lipaksen testiympäristö test.lipas.fi.)](kuvat/lipas_rekisteroidy.png){#fig-rekisteroidy width=70%}

![Oma sivu → Käyttöoikeudet: esimerkissä käyttäjällä on muokkausoikeudet Inkoon ja Turun kohteisiin sekä ulkoilukohteiden aktiviteetteihin.](kuvat/lipas_kayttooikeudet.png){#fig-kayttooikeudet width=60%}

## Vaihe 2: Kokoa kohteet yhteen taulukkoon

Aloita siitä aineistosta, joka sinulla jo on: Excel-taulukko,
GeoPackage-tiedosto, PostGIS-tietokanta (esim. Virman lähdeaineisto),
karttapalvelun vienti tms. Jokaiselle kohteelle
tarvitaan **vähintään**:

- **yksilöllinen tunniste** (juokseva numero riittää; sama numero ei saa
  esiintyä kahdesti),
- **nimi** (Lipaksessa nimettömälle kohteelle laitetaan nimeksi
  "NIMI PUUTTUU", joten nimi kannattaa antaa itse),
- **sijainti** koordinaatteina (ks. vaihe 5),
- **kunta**,
- **kohteen tyyppi** (laavu, opastaulu, pysäköintialue, luontopolku …).

Lisäksi kannattaa ottaa mukaan kaikki muu olemassa oleva tieto:
lisätiedot/kuvaus, verkkosivu, omistaja, ylläpitäjä, yhteystiedot ja
esteettömyystiedot.

Vinkki esteettömyystiedoista: esteettömyys täytetään Lipaksessa
Ulkoilutietopalvelu-välilehdellä (ks.
[*Erityishuomiot: Luontoon.fi*](#luontoon.fi-ulkoilutietopalvelu-tiedot)).
Alueille ja pistekohteille on yksi *Esteettömyys*-kuvaus. Reiteille on sen
sijaan *Esteettömyysluokittelu* (esteetön / vaativa esteetön / esteellinen)
ja kuvaukset vammaryhmittäin: liikuntavammaiset, kuurot ja
kuulovammaiset, näkövammaiset sekä kehitysvammaiset. Jos omassa
aineistossa reitin esteettömyys on yhtenä tekstinä, se kannattaa jakaa
näihin osiin. Luokista kerrotaan Luontoon.fi:n artikkelissa
[Esteettömyys luontokohteilla](https://www.luontoon.fi/fi/artikkelit/esteettomyys-luontokohteilla).

## Vaihe 3: Tarkista, ettei kohde ole jo Lipaksessa (kopioiden poisto)

Sama laavu ei saa päätyä Lipakseen kahteen kertaan.

- **Pieni aineisto:** etsi kohteet Lipaksen kartalta
  (<https://www.lipas.fi/liikuntapaikat>) kirjoittamalla hakukenttään
  esim. kohteen nimi tai tyyppi (kuten "laavu") ja painamalla **Hae** ([kuva \ref*{fig-haku}](#fig-haku)).
  Kohdasta **Rajaa hakua** voit valita kunnan. Poista taulukosta ne
  kohteet, jotka löytyvät jo. Lisää **Tila**-valintaan myös "Vedos", jotta
  näet aiemmin tuodut, vielä julkaisemattomat kohteet (ks. vaihe 8).
  Huomaa välilehdet **Liikuntapaikat** ja **Muut kohteet**: opastaulut,
  pysäköintialueet ym. löytyvät jälkimmäisestä.
- **Suuri aineisto:** pyydä apua paikkatietoasiantuntijalta. Digiretki-hankkeessa
  kehitetty kopioidentunnistus
  ([digiretki_to_lipas](https://github.com/Lounaispaikka/digiretki_to_lipas))
  vertaa kohteita Lipakseen sijainnin, tyypin ja nimen samankaltaisuuden
  perusteella ja jättää epäselvät tapaukset käsin tarkistettaviksi.

![Haku Lipaksen kartalta: hakusana "laavu", tulokset listana ja kartalla.](kuvat/lipas_haku.png){#fig-haku width=90%}

## Vaihe 4: Luokittele kohteet Lipaksen tyyppeihin

Tämä on siirron **tärkein vaihe**. Kohdetta, jolle ei ole annettu Lipaksen
tyyppiä, ei voida tuoda.

Lipaksessa on kaksi kohdelajia:

- **Liikuntapaikat** – tunnistetaan **tyyppikoodilla** (numero), esim.
  301 "Laavu, kota tai kammi", 302 "Tupa", 204 "Luontotorni". Täytä
  sarakkeet `lipas_type_code` ja `lipas_type_name`.
- **Muut kohteet** (engl. *location of interest*, LOI) – esim.
  opastaulut, pysäköintialueet, tulipaikat, näköalapaikat ja rakennukset.
  Näille täytetään sarake `lipas_loi_type` englanninkielisellä
  tunnisteella, esim. `information-board`, `parking-spot`, `fire-pit`,
  `viewpoint`, `building`, `natural-attraction`.

**Käytä aina ajantasaista tyyppiluetteloa.** Lipaksen ohjesivulla
([Ohjeet LIPAS-järjestelmän käyttöön ja tietomalli](https://www.jyu.fi/fi/liikunta/yhteistyo/lipas-liikunnan-paikkatietojarjestelma/ohjeet-palvelun-kayttoon-ja-tietomalli))
kohdassa *Liikuntapaikkojen tyyppiluokittelu ja tietomallikuvaus* on
ladattavissa:

- **Tyyppikoodit ja määritelmät suomeksi (xlsx)**
  – kaikki tyyppikoodit, nimet ja kuvaukset sekä tieto siitä, onko tyyppi
  piste, reitti vai alue. Valitse `lipas_type_code` tästä luettelosta.
- **Tietokenttien määritelmät ja tietosisällön kuvaukset (tietomalli, xlsx)**
  – mitä lisätietoja kullekin tyypille voi tallentaa.

Tyyppiluokitusta päivitetään, ja osa tyypeistä poistuu käytöstä, joten
lataa luettelo aina uudelleen ohjesivulta ennen luokittelua.

Vinkkejä:

- Tee ensin **muunnostaulukko** omista tyypeistäsi Lipaksen tyyppeihin
  (esim. "Päivälaavu" → 301). Esimerkki Virman muunnostaulukosta löytyy
  GitHubista: [virma_lipas_type_mapping](https://github.com/Lounaispaikka/digiretki_to_lipas/tree/main/Documentation/virma_lipas_type_mapping).
- LOI-tyyppien suomennokset löytyvät Lipaksen
  lähdekoodista ([loi.cljc](https://github.com/lipas-liikuntapaikat/lipas/blob/ae66c1841e0d0aa12ca11451b64f11a388b1cb0b/webapp/src/cljc/lipas/data/loi.cljc#L250)).
- Tarkista luokitus huolella. Digiretki-hankkeessa muutama tupa ja
  taukopaikka päätyi Lipakseen luontotorneiksi, koska ne oli luokiteltu
  väärin jo lähtöaineistossa.
- Lipas saattaa muuttaa poistuvat tyypit (esim. "Rantautumispaikka" →
  "Veneilyn palvelupaikka").
- **Reittityypit** (esim. 4403 Kävelyreitti/ulkoilureitti, 4404 Luontopolku, 4405 Retkeilyreitti)
  ja **aluetyypit** (esim. 1110 Liikuntapuisto) tarvitsevat viiva- tai
  aluegeometrian. Jos sinulla on vain piste, Lipas tekee väliaikaisen
  geometrian, joka pitää korjata käsin.

## Vaihe 5: Täytä sijainnit ja kerro koordinaatisto

Lipas tallentaa sijainnit **WGS84-koordinaatteina (EPSG:4326)**, eli
pituus- ja leveysasteina, ja näyttää ne kartalla
ETRS-TM35FIN-koordinaatistossa (EPSG:3067). Lipas-ylläpito osaa muuntaa kumman
tahansa, joten **älä muunna koordinaatteja itse**, jos ne ovat jo
jommassakummassa:

- **WGS84 (EPSG:4326)** – GPS-laitteiden, karttasovellusten ja Lipaksen
  oma tallennusmuoto (Katso: [GeoJSON](https://en.wikipedia.org/wiki/GeoJSON)). Arvot ovat asteita, esim. `lon = 22.62`,
  `lat = 60.50`.
- **ETRS-TM35FIN (EPSG:3067)** – Maanmittauslaitoksen karttojen ja
  useimpien kuntien paikkatietojen koordinaatisto. Arvot ovat metrejä,
  esim. Paimiossa `x = 265703`, `y = 6710597`. Digiretki-hankkeen
  aineistot lähetettiin tässä muodossa, koska Virma käyttää sitä.

Kerro käytetty koordinaatisto aina lähetysviestissä (vaihe 7). Jos
aineistosi on jossakin muussa koordinaatistossa, pyydä
paikkatietoasiantuntijaa muuntamaan se toiseen näistä.

- Pisteelle riittävät erilliset sarakkeet (esim. `x_eureffin` ja
  `y_eureffin`, tai WGS84:ssä `lon` ja `lat`).
- Reiteille ja alueille geometria annetaan WKT-muodossa (esim.
  `MULTILINESTRING ((222788 6734427, 222820 6734404, ...))`). Tämä vaatii
  yleensä paikkatieto-ohjelman (QGIS) – pyydä tähän apua.

## Vaihe 6: Tallenna taulukko lähetysmuotoon

- Tallenna taulukko muodossa **CSV, merkistö UTF-8**, erottimena pilkku.
- Kysy ensin Lipas-ylläpidolta, jos haluat lähettää aineiston muussa
  muodossa, kuten xlsx-tiedostona, GeoJSONina tai GeoPackagena.
- Ensimmäisellä rivillä sarakkeiden nimet (ks. luku *Sarakkeet*).
- Tyhjä solu = tietoa ei ole. Älä kirjoita soluihin "ei tietoa" tms.
- Avaa tallennettu tiedosto vielä uudelleen ja tarkista, että ääkköset
  (ä, ö, å) näkyvät oikein.

## Vaihe 7: Lähetä aineisto Lipas-ylläpidolle

Lähetä CSV-tiedosto osoitteeseen `lipasinfo@jyu.fi`. Kirjoita viestiin:

- kenen kohteita aineisto sisältää ja montako riviä siinä on,
- **lyhyt kuvaus jokaisesta sarakkeesta** (hankkeessa tämä todettiin
  hyödylliseksi; mallin saat tämän ohjeen sarakelistoista),
- **käytetty koordinaatisto** (EPSG:3067 tai WGS84 / EPSG:4326),
- pyyntö palauttaa **tunnistetaulukko** (oma tunniste → Lipas-tunniste) – näin löydät Lipaksesta oman taulukkosi vastaavuudet ja niiden läpikäynti systemaattisesti helpottuu,
- yhteystietosi kysymyksiä varten.

Varaudu odottamaan: hankkeessa tuonti kesti **viikoista kahteen
kuukauteen** Lipas-ylläpidon työtilanteesta riippuen. Massatuontia ei ole
automatisoitu Lipaksen päässä, vaan Lipas-ylläpito tekee sen käsin.

## Vaihe 8: Tarkista vedokset ja julkaise

Kun Lipas ilmoittaa tuonnin valmistuneen:

1. Avaa <https://www.lipas.fi/liikuntapaikat> ja kirjaudu sisään.
2. Avaa **Rajaa hakua**. Poista **Tila**-kentästä oletusvalinnat
   (Toiminnassa, Poistettu käytöstä väliaikaisesti, Suunniteltu) ja valitse
   tilalle vain **Vedos** ([kuva \ref*{fig-vedos}](#fig-vedos)). Valitse tarvittaessa myös oma kuntasi. Nyt näet
   tuodut kohteet (ja muut vedokset) – liikuntapaikat ja muut kohteet
   omilla välilehdillään.
3. Avaa kohde listasta ja käy tiedot läpi: nimi, tyyppi, **kunta**,
   sijainti, kuvaus ja yhteystiedot.
4. Paina vasemman alakulman **kynäpainiketta** (muokkaa). Täydennä
   puuttuvat tiedot ja kuvat.
5. Kun kohde on kunnossa, vaihda **Liikuntapaikan tila** -kentän arvoksi
   **Toiminnassa** ja paina **Tallenna** ([kuva \ref*{fig-tila}](#fig-tila)). Vasta silloin kohde näkyy
   Lipaksessa julkisesti. Luontoon.fi-palvelu vaatii lisäksi
   Ulkoilutietopalvelu-tietojen täyttämisen (ks.
   [*Erityishuomiot: Luontoon.fi*](#luontoon.fi-ulkoilutietopalvelu-tiedot)). Jos haluat perua
   muutokset, paina X-painiketta ja vahvista.

![Rajaa hakua → Tila: vain "Vedos" valittuna. Kartalla ja listassa näkyvät vain vedokset.](kuvat/lipas_vedos_suodatin.png){#fig-vedos width=90%}

![Kohteen muokkaustila: Liikuntapaikan tila -valikosta valitaan "Toiminnassa" ja tallennetaan.](kuvat/lipas_tila_muokkaus.png){#fig-tila width=70%}

## Vaihe 9: Tallenna Lipas-tunnisteet omaan aineistoosi

Lipaksen palauttamassa taulukossa on jokaiselle riville uusi tunniste.
Tallenna se omaan aineistoosi (esim. uudeksi sarakkeeksi `lipas_id`), niin
tiedät jatkossa, mitkä kohteet on jo viety. **Tämän jälkeen kohteita
ylläpidetään suoraan Lipaksessa**, ei enää omassa taulukossa – näin
tietoja ei tarvitse ylläpitää kahdessa paikassa.

## Ylläpito jatkossa: Lipaksen omat ohjeet ja koulutukset

Kun kohteet ovat Lipaksessa, uusien kohteiden lisääminen ja vanhojen
päivittäminen tehdään Lipaksen omilla työkaluilla. Lipas-projekti
(Jyväskylän yliopisto) tarjoaa tähän valmiit ohjeet ja koulutukset:

- **Käyttöohjeet ja tietomalli:**
  [Ohjeet LIPAS-järjestelmän käyttöön ja tietomalli](https://www.jyu.fi/fi/liikunta/yhteistyo/lipas-liikunnan-paikkatietojarjestelma/ohjeet-palvelun-kayttoon-ja-tietomalli) –
  rekisteröityminen ja tunnukset, tiedon hakeminen, pistemäisten,
  reittimäisten ja aluemaisten kohteiden lisääminen ja muokkaaminen sekä
  liikuntapaikkojen tyyppiluokittelu.
- **Ohjeet palvelun sisällä:** Lipaksen kartalla oikean yläkulman
  **?**-painike (Ohjeet) avaa mm. ohjeet *Tietojen lisääminen ja muokkaaminen*,
  *Kuvailevien tietojen
  syöttäminen ulkoilukohteille* ja *Tietomalli*.
- **Koulutukset:** [LIPAS-koulutukset ja esittelyt](https://www.jyu.fi/fi/liikunta/yhteistyo/lipas-liikunnan-paikkatietojarjestelma/lipas-koulutukset-ja-esittelyt).
  Lipas-projekti järjestää kunnille maksuttomia koulutuksia säännöllisesti
  AVI-alueittain (seuraavat keväällä 2027) sekä erikseen sovittuja
  koulutuksia – pyydä osoitteesta `lipasinfo@jyu.fi`.
- **Videot:** [Lipaksen YouTube-kanava](https://www.youtube.com/channel/UC-QFmRIY1qYPXX79m23JC4g).
- **Käyttäjätuki:** `lipasinfo@jyu.fi`.

# Miten Lipas käsittelee CSV-tiedoston?

Hankkeen kokemusten perusteella Lipas-ylläpito tekee tuonnissa seuraavat
asiat:

- **Tuonti käsin vedoksina.** Kaikki kohteet viedään tilaan "Vedos",
  jolloin ne eivät näy kartalla oletuksena eivätkä siirry Luontoon.fi:hin
  ennen tarkistusta.
- **Jako kahteen kohdelajiin.** Rivit, joilla on `lipas_type_code`,
  tuodaan liikuntapaikkoina; rivit, joilla on vain `lipas_loi_type`,
  tuodaan muina kohteina (LOI).
- **Rivit ilman tyyppiä hylätään.** Esim. reittisiirrossa 8 riviä 240:stä
  jäi pois, koska tyyppikoodi puuttui.
- **Koordinaatit muunnetaan** Lipaksen tallennusmuotoon WGS84:ään
  (Digiretki-hankkeen aineistot lähetettiin ETRS-TM35FIN-koordinaatistossa).
- **Kuntanimet muunnetaan kuntakoodeiksi.** Jos kunta puuttuu, se
  päätellään sijainnista.
- **Poistuvat tyypit korvataan** voimassa olevilla.
- **Puuttuva geometria korvataan väliaikaisella.** Jos reitti- tai
  aluetyypillä on vain piste, sen ympärille tehdään pieni väliaikainen
  viiva tai alue.
- **Puuttuva nimi** korvataan tekstillä "NIMI PUUTTUU".
- **Kuvia ei siirretty** CSV:n mukana. Ne lisätään Lipaksessa jälkikäteen
  (ks. [*Erityishuomiot: Kuvat ja lisenssi*](#kuvat-ja-lisenssi)).
- **Osoitteet** puuttuivat monelta kohteelta. Ne kannattaa täydentää
  aineistoon jo ennen lähettämistä, jos mahdollista.
- **Paluutaulukko.** Lipas palauttaa CSV-tiedoston, jossa oma tunniste on
  yhdistetty Lipas-tunnisteeseen, esim.:

```
source_id,object_type,lipas_id,loi_id,name
1,loi,,62606eef-ad72-46e7-9c46-87d45ec5c650,Pysäköintialue
```

Liikuntapaikoilla tunniste on numero (`lipas_id`, esim. `619553`), muilla
kohteilla pitkä merkkijono (`loi_id`). Reittisiirrossa paluutaulukko oli
yksinkertaisesti muotoa `gid,lipas_id`, jossa `gid` oli lähdedatan
uniikki tunniste (sitä ei tallenneta Lipakseen).

# Sarakkeet

Alla kuvatut sarakkeet ovat **siirtotaulukon** rakenne, eivät Lipaksen
omaa tietomallia. Lipas-ylläpito muuntaa taulukon Lipaksen muotoon
tuonnin yhteydessä.

## Lipaksen oma tietomalli (kehittäjille)

Tämä kohta on tarkoitettu paikkatietoasiantuntijoille ja kehittäjille.
Aineiston lähettämiseksi sitä ei tarvitse ymmärtää – voit siirtyä
suoraan kohtaan [*Pisteaineisto-esimerkki*](#pisteaineisto-esimerkki).

Lipaksen tietomalli on kuvattu seuraavissa lähteissä:

- [LIPAS Data Model Primer for API V2 Users](https://github.com/lipas-liikuntapaikat/lipas/blob/master/docs/api-v2.md)
  (GitHub, englanniksi) – tietomallin pääkäsitteet: liikuntapaikat ja
  muut kohteet (LOI), tyyppikoodit, sijainti ja Ulkoilutietopalvelun
  lisätiedot (`activities`).
- [Lipaksen rajapinnan Swagger-dokumentaatio](https://api.lipas.fi/v2/swagger-ui/index.html)
  – kaikki kentät ja sallitut arvot.
- Lähdekoodin skeemat:
  [sports_sites.cljc](https://github.com/lipas-liikuntapaikat/lipas/blob/master/webapp/src/cljc/lipas/schema/sports_sites.cljc)
  (liikuntapaikat) ja
  [lois.cljc](https://github.com/lipas-liikuntapaikat/lipas/blob/master/webapp/src/cljc/lipas/schema/lois.cljc)
  (muut kohteet).

Esimerkiksi [Juntolan laavu](https://www.lipas.fi/liikuntapaikat/618379)
näyttää rajapinnassa
(<https://api.lipas.fi/v2/sports-sites/618379>) tältä:

```json
{
  "lipas-id": 618379,
  "name": "Juntolan laavu",
  "status": "active",
  "type": { "type-code": 301 },
  "owner": "other",
  "admin": "unknown",
  "www": "http://www.paimio.fi/palvelut/ymparisto_ja_luonto/...",
  "comment": "Laavu Paimionjoen varressa. Saavutettavissa vain vesiteitse.",
  "properties": { "toilet?": false },
  "location": {
    "city": { "city-code": 577 },
    "address": "Osoitteeton",
    "postal-code": "21530",
    "postal-office": "Paimio",
    "geometries": { "type": "FeatureCollection", "features": [
      { "type": "Feature",
        "geometry": { "type": "Point",
                      "coordinates": [22.70345, 60.53581] } } ] }
  },
  "event-date": "2026-02-09T12:28:45.124Z"
}
```

Siirtotaulukon sarakkeet vastaavat Lipaksen kenttiä suunnilleen näin:

| Siirtotaulukon sarake | Lipaksen kenttä | Huomio |
|---|---|---|
| `kohde` | `name` | |
| `lipas_type_code` | `type.type-code` | liikuntapaikat |
| `lipas_loi_type` | `loi-type` | muut kohteet (LOI) |
| `kunta` | `location.city.city-code` | kuntanimi muunnetaan kuntakoodiksi |
| `x_eureffin`, `y_eureffin` | `location.geometries` | muunnetaan WGS84:ään (lon, lat) |
| `lisatieto` | `comment` | |
| `linkki` | `www` | |
| `omistaja`, `yllapitaja` | `owner`, `admin` | Lipaksen omat arvot, esim. `city`, `other`, `unknown` |
| (ei saraketta) | `status` | tuonnissa aina `planning` (käyttöliittymässä *Vedos*) |
| (ei saraketta) | `properties` | tyyppikohtaiset lisätiedot, esim. `toilet?` |
| (ei saraketta) | `lipas-id` | Lipas antaa tuonnissa |

Muilla kohteilla (LOI) rakenne on suppeampi: `id`, `name`, `description`,
`loi-category`, `loi-type`, `status` ja `geometries`.

## Pisteaineisto-esimerkki

Tämä on kesäkuussa 2026 lähetetyn Tammireitit-aineiston rakenne. Se on
helpoin malli, jos käytössä ei ole geodata-analyysiosaamista, ja Lipas sai sen kaikki 291 riviä
tuotua.

| Sarake | Sisältö | Esimerkki |
|---|---|---|
| `source_id` | oma yksilöllinen tunniste | `57` |
| `kohde` | kohteen nimi | Parantolan polun lähtöpiste |
| `tyyppi` | tyyppi omassa luokituksessa | Opastaulu |
| `kunta` | kunta | Paimio |
| `lisatieto` | lisätiedot, esim. millä reitillä kohde on | Polku on n. 2 km … |
| `linkki` | verkkosivu | https://… |
| `lipas_type_name` | Lipas-tyypin nimi (liikuntapaikat) | Laavu, kota tai kammi |
| `lipas_type_code` | Lipas-tyyppikoodi (liikuntapaikat) | `301` |
| `lipas_loi_type` | LOI-tyyppi (muut kohteet) | `information-board` |
| `omistaja` | omistaja | Kunta |
| `yllapitaja` | ylläpitäjä | Yksityinen / yhdistys |
| `sijainti` | sijaintia tarkentava kuvaus | Avaruuspuisto Väisälä |
| `x_eureffin` | itäkoordinaatti, EPSG:3067 | `265703.59` |
| `y_eureffin` | pohjoiskoordinaatti, EPSG:3067 | `6710597.13` |
| `geometry` | piste WKT-muodossa (valinnainen) | `Point (265703.59 6710597.13)` |

Jokaisella rivillä on oltava **joko** `lipas_type_code` **tai**
`lipas_loi_type`.

## Laajempi pisteaineisto (Virma, syyskuu 2025)

Virman pistekohteista lähetettiin laajempi taulukko. Kaikille sarakkeille
ei ole vastaavaa kenttää Lipaksen perustiedoissa (ks.
vastaavuustaulukko yllä), esim. esteettömyys- ja varustetiedoille.
Sovi Lipas-ylläpidon kanssa, mitkä sarakkeet tuodaan. Muut tiedot voi
lisätä jälkikäteen Lipaksen käyttöliittymässä tai yhdistää ennen
lähettämistä lisätietoihin.

| Sarake(t) | Sisältö |
|---|---|
| `id` | oma tunniste |
| `name_fi`, `name_se`, `name_en` | nimi kolmella kielellä |
| `address`, `zip` | osoite ja postinumero |
| `municipali`, `subregion`, `region` | kunta, seutukunta, maakunta |
| `munici_nro`, `subreg_nro`, `region_nro` | edellisten numerotunnukset |
| `info_fi`, `info_se`, `info_en` | lisätiedot |
| `accessibil` | esteettömyystiedot tekstinä |
| `equipment` | varustus tekstinä |
| `www_fi`, `www_se`, `www_en`, `telephone`, `email` | yhteystiedot |
| `ownerclass` | omistajaluokka |
| `lipas_type_name`, `lipas_type_code` | Lipas-tyyppi (liikuntapaikat) |
| `lipas_loi_type` | LOI-tyyppi (muut kohteet) |
| `geom` | sijainti WKT-muodossa (EPSG:3067) |
| `x_eureffin`, `y_eureffin` | sijainti numeroina |
| `timestamp` | viimeisin päivityspäivä |
| `properties` | lisäominaisuudet JSON-muodossa (Lipaksen properties-kentän mukaan) |

## Reittiaineisto (Virma, maaliskuu 2026)

Reiteille lähetettiin pisteaineiston perustietojen lisäksi
reittikohtaiset sarakkeet:

| Sarake | Sisältö |
|---|---|
| `gid` | oma tunniste |
| `geom` | reitin viivageometria WKT-muodossa (EPSG:3067) |
| `length_m` | pituus metreinä |
| `chall_clas` | vaativuus tekstinä |
| `upkeeper` | ylläpitäjä |
| `upkeepclas` | ylläpitoluokka: jatkuva / ajoittainen / satunnainen / ei ylläpitoa / ei tietoa |
| `upkeepinfo` | ylläpidon yhteystiedot |
| `shapeestim` | reitin kunto tekstinä |
| `ski_route` | onko hiihtoreitti (True/False) |
| `properties` | lisäominaisuudet JSON-muodossa (esim. esteettömyys, WC) |

Muut sarakkeet (nimet, kunta, lisätiedot, yhteystiedot, `timestamp`,
Lipas-tyyppi) kuten pisteaineistossa.

# Tarkistuslista

**Ennen lähettämistä**

- [ ] Lipas-tunnus luotu ja muokkausoikeudet pyydetty (`lipasinfo@jyu.fi`)
- [ ] Kaikki kohteet koottu yhteen taulukkoon
- [ ] Jokaisella rivillä on yksilöllinen tunniste
- [ ] Jokaisella kohteella on nimi
- [ ] Kunta on täytetty ja tarkistettu
- [ ] Jo Lipaksessa olevat kohteet poistettu taulukosta (kopiot)
- [ ] Tyypit valittu ajantasaisesta Lipaksen tyyppikoodiluettelosta (xlsx)
- [ ] Jokaisella rivillä on `lipas_type_code` **tai** `lipas_loi_type`
- [ ] Reiteillä ja alueilla on viiva- tai aluegeometria
- [ ] Koordinaatit ovat ETRS-TM35FIN- (EPSG:3067) tai WGS84-koordinaatistossa (EPSG:4326)
- [ ] Tiedosto tallennettu CSV-muodossa, merkistö UTF-8; ääkköset näkyvät oikein

**Lähettäessä**

- [ ] CSV lähetetty `lipasinfo@jyu.fi`-osoitteeseen
- [ ] Viestissä sarakkeiden kuvaukset ja käytetty koordinaatisto
- [ ] Pyydetty paluutaulukko (oma tunniste → Lipas-tunniste)

**Tuonnin jälkeen**

- [ ] Vedokset löytyvät kartalta (Rajaa hakua → Tila → Vedos)
- [ ] Rivimäärä täsmää: kaikki rivit tuotu, puuttuvat selvitetty
- [ ] Kunta, tyyppi ja sijainti tarkistettu jokaiselta kohteelta
- [ ] Väliaikaiset geometriat ja "NIMI PUUTTUU" -nimet korjattu
- [ ] Kuvat ja puuttuvat tiedot lisätty
- [ ] Kohteiden tila muutettu vedoksesta toiminnassa olevaksi
- [ ] Lipas-tunnisteet tallennettu omaan aineistoon
- [ ] Jatkossa kohteita ylläpidetään suoraan Lipaksessa
- [ ] Lipaksen käyttöohjeet luettu; tarvittaessa ilmoittauduttu Lipas-koulutukseen

# Erityishuomiot

## Kaksisuuntainen ylläpito: oma järjestelmä tietolähteenä

Suositus on, että siirron jälkeen kohteita ylläpidetään **vain Lipaksessa**.
Joskus organisaation on kuitenkin pidettävä oma järjestelmänsä (esim.
kunnan paikkatietokanta tai karttapalvelu) ensisijaisena tietolähteenä, ja
tietoja päivitetään usein. Silloin muutoksia voi syntyä kummallakin
puolella: omassa järjestelmässä ja Lipaksessa (esim. Lipas-ylläpito tai
toinen käyttäjä korjaa kohdetta). Tähän tarvitaan aikaleimoihin perustuva
toimintatapa.

Tekniset mahdollisuudet:

- **Lipaksesta omaan järjestelmään (luku):** Lipaksen avoin rajapinta
  (<https://api.lipas.fi>) palauttaa kohteet ja niiden muokkausajan. Sen
  avulla voi hakea vain tietyn ajankohdan jälkeen muuttuneet kohteet.
  Esimerkiksi Virma hakee Lipaksen muutokset automaattisesti joka yö
  ([virma_lipas](https://github.com/Lounaispaikka/virma_lipas)). Vedoksia
  ei tuoda, vaan kohde näkyy vasta, kun se on julkaistu Lipaksessa.
- **Omasta järjestelmästä Lipakseen (kirjoitus):** Lipaksessa **ei ole
  avointa rajapintaa tietojen muuttamiseen** (tilanne 2026). Omassa järjestelmässä tehdyt
  muutokset on vietävä Lipakseen käsin Lipaksen käyttöliittymässä, tai
  suurempina erinä uutena massasiirtona.

Toimintatapa (ks. myös
[digiretki_to_lipas](https://github.com/Lounaispaikka/digiretki_to_lipas)-dokumentaatio):

1. Lisää omaan aineistoon sarakkeet `lipas_id` (vastaava Lipas-tunniste),
   `lipas_checked` (milloin kohde viimeksi tarkistettiin Lipaksen kanssa)
   ja `last_modif` (milloin kohdetta viimeksi muutettiin omassa
   järjestelmässä).
2. Tee säännöllisesti (esim. kuukausittain tai neljännesvuosittain):
    a. **Uudet kohteet:** `lipas_id` on tyhjä → lisää kohde Lipakseen.
    b. **Omat muutokset:** `last_modif` on uudempi kuin `lipas_checked` →
       päivitä kohde käsin Lipaksessa ja päivitä `lipas_checked`.
    c. **Lipaksen muutokset:** hae rajapinnasta edellisen tarkistuksen
       jälkeen muuttuneet kohteet ja päivitä ne omaan järjestelmään.
    d. **Ristiriidat:** jos kohdetta on muutettu molemmissa edellisen
       tarkistuksen jälkeen, ratkaise käsin, kumpi tieto on oikea.
3. Mitä useammin päivityksiä tulee, sitä enemmän käsityötä. Siksi kannattaa
   harkita, voisiko Lipas olla ensisijainen tietolähde ja oma järjestelmä
   lukea tiedot Lipaksesta automaattisesti, kuten Virma nykyään tekee.

Vaikka kohteita ylläpidettäisiin Lipaksessa, voit edelleen pitää omia,
vain sisäiseen käyttöön tarkoitettuja lisätietoja omassa taulukossasi tai
järjestelmässäsi. Kohteet yhdistetään Lipakseen Lipas-tunnisteen avulla,
esimerkiksi:

| Nimi | Sisäisen ylläpidon puhelinnumero | Lipas-tunniste |
|---|---|---|
| [Juntolan laavu](https://www.lipas.fi/liikuntapaikat/618379) | +358 1234678 | 618379 |

Tällöin julkiset tiedot (sijainti, kuvaus, palvelut) pysyvät yhdessä
paikassa Lipaksessa, ja omaan taulukkoon jäävät vain tiedot, joita ei
haluta julkaista, kuten huoltajien yhteystiedot tai huoltohistoria.

## Kunta ja kuntarajat

Jokaisella Lipas-kohteella on **yksi kunta**, ja tavalliset
muokkausoikeudet (*Kuntakäyttäjä*) myönnetään kunnittain. Kunta
kannattaa siksi tarkistaa jokaiselta tuodulta kohteelta.

- **Virheellinen kunta tuonnissa.** Digiretki-hankkeen ensimmäisessä
  siirrossa kolmen kunnan (Marttila, Mynämäki, Oripää) kohteet saivat
  virheellisesti kunnaksi Paraisen, vaikka lähtöaineisto oli oikein.
  Väärään kuntaan merkittyä kohdetta ei näe oman kunnan rajauksella, eikä
  sitä voi muokata oman kunnan oikeuksilla.
- **Kuntarajan ylittävät reitit.** Usean kunnan alueelle ulottuva reitti
  kirjataan Lipaksessa yhdelle kunnalle. Lipaksessa olevia reittejä on
  käsitelty eri tavoin: osa on katkaistu kuntarajalla omiksi kohteikseen,
  osa ei, ja joistakin on tehty kuntien välisiä sopimuksia. Sovi
  naapurikunnan kanssa, kumpi kunta ylläpitää reittiä, ennen kuin lähetät
  aineiston. Toisen kunnan kohteen muokkaamiseen voi pyytää kohdekohtaisen
  oikeuden (*Paikkakäyttäjä*) osoitteesta `lipasinfo@jyu.fi`.
- **Esimerkki: Kuhankuonon retkeilyreitistö.** Usean kunnan alueelle
  ulottuva reitistö on jaettu Lipaksessa yli 20 osareitiksi. Kukin
  osareitti on kirjattu yhdelle kunnalle (mm. Pöytyä, Rusko, Raisio,
  Nousiainen, Masku), ja kaikilla on yhteinen nimen alku, esim.
  [Kuhankuonon retkeilyreitistö – Kangenmiekan kierros](https://www.lipas.fi/liikuntapaikat/619672)
  (Rusko) ja
  [Kuhankuonon retkeilyreitistö – Kullaanpolku](https://www.lipas.fi/liikuntapaikat/96405)
  (Raisio). Reitistön näyttämistä yhtenä kokonaisuutena Luontoon.fi:ssä
  selvitettiin Metsähallituksen kanssa syksyllä 2026. Aluekohteena kartalle
  tulisi tarkoituksettomia viivoja, piilotettu virtuaalikohde vaatisi
  tilapäisiä muutoksia Luontoon.fi-palveluun, ja ilman kokonaisuutta
  reitistö hahmottuu vain nimien kautta. Kokouksessa päätettiin testata
  aluegeometrian piilottamista. Pysyvä ratkaisu olisi reitistö-ominaisuus
  Luontoon.fi-palvelussa; se on Metsähallituksen kehityslistalla, mutta
  aikataulu ei ole tiedossa.

## Kohteiden näyttäminen omilla verkkosivuilla

- Lipakseen julkaistut kohteet näkyvät Luontoon.fi-palvelussa noin parin
  päivän viiveellä.
- Omalta sivulta voi **linkittää** kohteen Luontoon.fi-sivulle,
  esim. <https://www.luontoon.fi/fi/kohteet/kurjenrahkan-kansallispuisto>.
- Oman kartan voi rakentaa Lipaksen avoimen datan varaan (rajapinta tai
  WFS-palvelu). Esimerkiksi Virma-kartta näyttää Lipaksen tiedot. Tämä
  vaatii teknistä osaamista.

## Luontoon.fi: Ulkoilutietopalvelu-tiedot

Lipaksen perustiedot (nimi, tyyppi, sijainti, yhteystiedot) eivät yksin
riitä hyvään Luontoon.fi-sivuun. Luontoon.fi:n esittelyteksti, kuvat,
säännöt ja saapumisohjeet tulevat Lipas-kohteen
**Ulkoilutietopalvelu**-välilehdeltä (UTP). Välilehti näkyy vain
retkeily- ja ulkoilutyypeillä ja vain käyttäjille, joilla on
*UTP-käyttäjä*-oikeus. Lisätietoja oikeuden saamisesta: `lipasinfo@jyu.fi`.
Esimerkki välilehdestä on [kuva \ref*{fig-utp}](#fig-utp).

![Lipas-kohteen Ulkoilutietopalvelu-välilehti (Senatsbergetin laavu, Kemiönsaari). Teksti näkyy Luontoon.fi:ssä sellaisenaan.](kuvat/lipas_utp.png){#fig-utp width=75%}

Ulkoilutietopalvelu-välilehden kentät vaihtelevat lajeittain (retkeily ja
ulkoilu, pyöräily, melonta, kalastus sekä muut kohteet, kuten laavut ja
tulipaikat). Kenttien täyttöön on valmiit ohjeet Lipaksen
[ohjesivulla](https://www.jyu.fi/fi/liikunta/yhteistyo/lipas-liikunnan-paikkatietojarjestelma/ohjeet-palvelun-kayttoon-ja-tietomalli)
kohdassa *LIPAS-tiedonsyöttö kansalliseen ulkoilutietopalveluun
(luontoon.fi)*:

- **Sisällönsyötön yleisohje** (Metsähallituksen sisältöohje
  Lipas-käyttäjille). Ohje näyttää, mikä Lipaksen kenttä vastaa mitäkin
  kohtaa Luontoon.fi-sivulla.
- **Lajikohtaiset ohjeet** pyöräilyyn, melontaan ja vapaa-ajan
  kalastukseen.
- **Ohjevideot** [Lipasinfon YouTube-kanavalla](https://www.youtube.com/channel/UC-QFmRIY1qYPXX79m23JC4g).

Myös esteettömyystiedot täytetään tällä välilehdellä (ks.
[vinkki vaiheessa 2](#vaihe-2-kokoa-kohteet-yhteen-taulukkoon)).

Huomaa erityisesti, että vain *Aktiivinen*-tilaiset UTP-tiedot siirtyvät
eteenpäin. *Luonnos*-tilaiset eivät näy Luontoon.fi:ssä.

Jokainen kohde saa Luontoon.fi:ssä oman sivunsa, ja esimerkiksi laavut
näkyvät lisäksi alueen tai reitin kartalla. Sivun osoite päättyy kohteen
Lipas-tunnisteeseen, joten saman kohteen löytää molemmista palveluista:

| Kohde | Lipas | Luontoon.fi |
|---|---|---|
| Haunisten ulkoilualue (alue, Raisio) | [619903](https://www.lipas.fi/liikuntapaikat/619903) | [Luontoon.fi-sivu](https://www.luontoon.fi/fi/kohteet/haunisten-ulkoilualue-raisio-619903) |
| Senatsbergetin laavu (piste, Kemiönsaari) | [601532](https://www.lipas.fi/liikuntapaikat/601532) | [Luontoon.fi-sivu](https://www.luontoon.fi/fi/palvelut/senatsbergetin-laavu-kemionsaari-601532) |
| Senatsberget hyvinvointipolku (reitti, Kemiönsaari) | [524904](https://www.lipas.fi/liikuntapaikat/524904) | [Luontoon.fi-sivu](https://www.luontoon.fi/fi/reitit/senatsberget-hyvinvointipolku-kemionsaari-524904) |
| Tuorlan esteetön luontopolku (reitti, Kaarina) | [605793](https://www.lipas.fi/liikuntapaikat/605793) | [Luontoon.fi-sivu](https://www.luontoon.fi/fi/reitit/tuorlan-esteeton-luontopolku-kaarina-605793) |

Digiretki-hankkeen massasiirroissa UTP-tietoja ei siirretty. Ne täytetään
Lipaksen käyttöliittymässä kohteiden julkaisun jälkeen.

## Kuvat ja lisenssi

Luontoon.fi:ssä näkyvät kuvat lisätään Lipas-kohteen
Ulkoilutietopalvelu-välilehdellä. Jokaiselle kuvalle annetaan kuvateksti, alt-teksti ja tekijänoikeustiedot
(kuvaaja, lähde, lisenssi ja päivämäärä, jos tiedossa). Tarkemmat ohjeet
ovat edellä mainitussa sisällönsyötön yleisohjeessa. Kuvan
lisäysikkuna näkyy [kuvassa \ref*{fig-utp-valokuva}](#fig-utp-valokuva).

![Ulkoilutietopalvelu-välilehti → Valokuvat → Lisää valokuva. Kuvateksti, alt-teksti ja tekijänoikeustiedot ovat pakollisia.](kuvat/lipas_utp_valokuva.png){#fig-utp-valokuva width=55%}

**Lisenssi.** Lipaksen käyttöehtojen mukaan Lipas-tietokantaan
tallennettu aineisto on avointa ja vapaasti käytettävissä
**CC BY 4.0** (Nimeä) -lisenssillä. Käyttöehdot rajaavat lisenssin
ulkopuolelle vain kolmansien osapuolten julkaisemat kuvat, jotka *eivät
sijaitse* Lipas-järjestelmässä. Lipakseen ladatut kuvatiedostot kuitenkin
sijaitsevat järjestelmässä. Tästä syystä kannattaa varmistua, julkaiseeko Lipas
myös ladatut kuvat CC BY 4.0 -lisenssillä, vaikka kuvan omistaja olisi
antanut kuvalle suppeamman käyttöoikeuden. Lisäksi tiedot lisäävä
käyttäjä vastaa käyttöehtojen mukaan siitä, ettei aineisto loukkaa
kolmannen osapuolen tekijänoikeuksia. Digiretki-projektissa kuvia tiputettiin valitettavasti sen mukaan Lipas-datasta, löytyikö/tavoitettiinko tekijää ja/tai lisenssitietoja alkuperäisestä kuvasta.

Vinkit:

- Lisää vain kuvia, joihin organisaatiollasi on oikeudet, ja merkitse
  kuvaaja ja lähde tekijänoikeustietoihin.
- Jos kuvan käyttöoikeus on rajattu (esim. vain omille verkkosivuille),
  varmista lisenssin vaikutus ensin Lipas-ylläpidolta
  (`lipasinfo@jyu.fi`).
- Digiretki-hankkeen massasiirroissa kuvia ei siirretty. Ne lisätään
  Lipaksessa käsin kohteiden julkaisun jälkeen. Tekoälyn automaatio voi tähän kyetä, mutta käyttäjä on lopuksi edelleen vastuussa kuvien oikeellisuudesta ja lisenssistä.

::: {.loppu}
*Ohje on laadittu Digitaalisen retkeilydatan yhteentoimivuuden kehittäminen
([Digiretki](https://tt.utu.fi/sweng/digiretki-fi/)) -hankkeessa (Turun yliopisto, Lounaistieto / Varsinais-Suomen
liitto). Kiitos Lipas-ylläpidolle (Jyväskylän yliopisto) aineistojen
tuonnista ja Metsähallitukselle ohjauksesta.*

*Tekoälyn käyttö: ohjeen tekstin, kaavion ja kuvien laatimisessa on
käytetty generatiivista tekoälyä (Claude, Anthropic). Tekijä on lukenut
tekoälyn tuottaman tekstin, varmistanut sen oikeellisuuden ja vastaa ohjeen
sisällöstä.*

*Lisenssi: ohjeen teksti ja kaavio [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/deed.fi){rel="license"}.
Kansikuva, logot ja Lipas-kuvakaappaukset eivät kuulu lisenssin piiriin.
Viittausehdotus: Digiretki-hanke, Lauri Koivunen (2026): Retkeilykohteiden
massatiedonsiirto Lipakseen. <https://lounaispaikka.github.io/digiretki_to_lipas/>*

*Anna palautetta ohjeesta: [GitHub-issue](https://github.com/Lounaispaikka/digiretki_to_lipas/issues/new)
tai <info@lounaistieto.fi> / <lauri.koivunen@utu.fi>.*

![Euroopan unionin osarahoittama](kuvat/eu.png){width=45%}\ 
:::

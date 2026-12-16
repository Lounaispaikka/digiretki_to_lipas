# Digiretki — Data Transfer Solution

<a href="https://lounaispaikka.github.io/digiretki_to_lipas/"><img src="docs/kuvat/ohje_painike.png" alt="Ohje: Retkeilykohteiden massatiedonsiirto Lipakseen – avaa ohje" width="100%"></a>

**Ohje kohteiden ylläpitäjille (suomeksi):** Retkeilykohteiden massatiedonsiirto Lipakseen – [**HTML**](https://lounaispaikka.github.io/digiretki_to_lipas/) | [**PDF**](https://lounaispaikka.github.io/digiretki_to_lipas/massatiedonsiirto.pdf) – how municipalities and associations can submit their outdoor sites to Lipas as a bulk transfer.

A reusable geodata point and route information transfer pipeline for submitting new places to the [lipas.fi](https://lipas.fi/) national database (with deduplication) for further inclusion in the [luontoon.fi](https://luontoon.fi/) national outdoor recreation portal.

We have used this solution to transfer the dataset of [Virma](https://virma.fi/) to [Lipas](https://lipas.fi/) semi-automatically. Hopefully it can be of use for your organization. The target audience of this repository are GIS-developers and it is not usable without knowledge about Python programming, NLP, GIS geodata and Jupyter Notebooks. 

**More on the [Digiretki](https://tt.utu.fi/sweng/digiretki/) project [here](https://tt.utu.fi/sweng/digiretki/).**


![](Documentation/banner.png)

## Suomeksi: Digiretki - Tiedonsiirtoratkaisu
Paikkatietojen siirtoratkaisu tiedon lähettämiseksi [lipas.fi](https://lipas.fi/) kansalliseen tietokantaan (*kopioiden/duplikaattien tunnistuksella*).

Olemme käyttäneet tätä ratkaisua Virman-tietoaineiston puoliautomaattiseen siirtämiseen Lipakseen. Toivottavasti ratkaisusta on hyötyä organisaatiollenne.

Tämän ohjelmistoprojektin/repon kohderyhmänä ovat paikkatietokehittäjät, eikä sitä voi käyttää ilman Python-ohjelmoinnin, NLP:n, paikkatietoaineistojen ja Jupyter Notebookien tuntemusta.

**Lisätietoja [Digiretki](https://tt.utu.fi/sweng/digiretki-fi/) -projektista [täällä](https://tt.utu.fi/sweng/digiretki-fi/).**

## Documentation

- [Lipas synchronization solution](Documentation/lipas_synchronization_solution.md)
- [Deduplication](Documentation/point_deduplication.md)
- [Deduplication pipeline](notebooks/point_deduplicator/README.md)
- [Type mapping (Virma–LIPAS example)](Documentation/virma_lipas_type_mapping/README.md)

## Notebooks

- [`point_deduplicator.ipynb`](notebooks/point_deduplicator/point_deduplicator.ipynb) — match point objects across datasets
- [`route_deduplicator.ipynb`](notebooks_not_cleaned/routes/route_deduplication.ipynb) — deduplicate route data

Experimental:
- [`virma_lipas_matched.ipynb`](notebooks_not_cleaned/virma_lipas_matched.ipynb) — experimental point deduplication for Virma–Lipas matching (uses KNN + category/name similarity)
- [`routes/properties.ipynb`](notebooks_not_cleaned/routes/properties.ipynb) — route property extraction and classification using AI
- [`properties/json_properties.ipynb`](notebooks_not_cleaned/properties/json_properties.ipynb) — analyze JSON properties from point data
- [`possible_bool_columns/wc_bool.ipynb`](notebooks_not_cleaned/possible_bool_columns/wc_bool.ipynb) — boolean column analysis for toilets
- [`possible_bool_columns/accesibil.ipynb`](notebooks_not_cleaned/possible_bool_columns/accesibil.ipynb) — accessibility info boolean classification using AI

Launch with [uv](https://docs.astral.sh/uv/):

```bash
uv run jupyter lab
```

## Related
 - https://github.com/Lounaispaikka/virma_backend#point-example-from-virmafi (source system)
 - https://github.com/lipas-liikuntapaikat/lipas (target system)
 - https://github.com/Lounaispaikka/virma_lipas (other direction continuous importing from lipas to you)
 - https://github.com/koivunen/visitfinland-scrape
 - https://virma.fi/
 - https://virma.lounaistieto.fi/
 - https://www.luontoon.fi/en/about-the-service
 
## License

Code: MIT — see [LICENSE](LICENSE.md).

The Finnish guide in [`docs/`](docs/) (text and diagram): [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/) — attribution: *Digiretki-hanke, Lauri Koivunen (2026): Retkeilykohteiden massatiedonsiirto Lipakseen.* The cover photo, logos and Lipas screenshots are not covered by the licence.

## Acknowledgements

Code artifacts produced as part of the [Digiretki](https://tt.utu.fi/sweng/digiretki/) project. Co-funded by the European Union.

*We thank the Lipas staff for their invaluable help in forming this solution. We also thank Metsähallitus for their guidance and support in progressing the project and this solution to the right direction!*

<img width="1536" height="343" alt="EU logo" src="https://github.com/user-attachments/assets/9bf00b51-c1d7-4384-8b4b-1d66ff1f88bd" />

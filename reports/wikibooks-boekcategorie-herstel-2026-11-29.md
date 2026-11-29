# Herstel categorie Boek — 29 november 2026

In de productie-onderdelen `Content/Book` en `Content/Series` is `Categorie:Boek` hersteld voor een voorpagina in de hoofdnaamruimte. Subpagina’s en pagina’s in andere naamruimten worden door deze modules niet als boek gecategoriseerd. De bestaande overige categorieën voor voortgang, printversie en Wikijunior zijn niet inhoudelijk gewijzigd.

Daarnaast is in `Sjabloon:Opmaak` de controle voor `Sjabloon:Boek` gewijzigd. De eerdere controle plakte `IsRootpage` en `NAMESPACENUMBER` aan elkaar, waardoor zowel een boekvoorpagina (`1` en `0`) als een sjabloonsubpagina (leeg en `10`) tot `10` leidde. De controles zijn nu gescheiden: hoofdnaamruimte én voorpagina. Zonder deze aanvullende wijziging zouden de twee testpagina’s via het sjabloon nog steeds in de categorie terechtkomen. De bestaande functie van `Sjabloon:Boek` voor echte boekvoorpagina’s blijft behouden.

## Controle en publicatie

- De [drie wijzigingen zijn gepubliceerd en inhoudelijk geverifieerd](boekcategorie-reparatie-publicatie-2026-11-29.json), met controle van de oorspronkelijke online revisies.
- De werkelijke pagina’s Leertaal en Onderwijs geven `Categorie:Boek`; `Sjabloon:Opmaak/Test/Book` en `Sjabloon:Opmaak/Test/Reeks` niet. Ook expansies op een hoofdstuk en een gebruikerspagina geven de categorie niet.
- `luatex --luaonly modules/Layout/tests/test_boekcategorie.lua` test Book en Series in beide spiegels met negen paginaomstandigheden; de bestaande Pythoncontroles slagen ook. Dit is geen volledige MediaWiki-regressietest voor alle pagina’s.
- De voorbereide toevoegingen van externe bronnen vallen buiten deze reparatie en zijn niet gepubliceerd.

De twee testpagina’s en de voorbeeldvoorpagina’s zijn na publicatie ververst met een geforceerde linkupdate. Daarna bevestigde de categorie-index dat Leertaal en Onderwijs in `Categorie:Boek` staan en de twee testpagina’s niet. Andere door het sjabloon geraakte pagina’s kunnen via de wachtrij nog worden bijgewerkt.

# JV REA — implementatieplan

## Status

Planfase. De lokale map is bij aanvang leeg. De bestaande marketplace heet Built by JV (built-by-jv). Controleer vóór implementatie of TheMisfit68/jv-rea-plugin al op GitHub bestaat en behoud bestaand werk. De lokale README.md in jv-marketplace is niet bijgehouden en valt buiten de wijziging.

## 1. Verpakking en installatie

- Volg jv-ai-plugin en jv-fp-plugin. Gebruik jv-rea-plugin als repo en pakket, JV REA als weergavenaam, jvrea als skill en agentnaam in hun eigen naamruimten. Begin bij 0.1.0 voor een nieuwe repo.
- Valideer plugin.json tegen https://agent-plugins.org/schemas/1.0.0/plugin.schema.json. Gebruik extensions.com.openai.interface voor de presentatie en de Nederlandse voorbeeldprompt. Controleer of .codex-plugin/plugin.json nodig is voor de doelversie en test op dubbele registratie.
- Definieer de workflow één keer in skills/jvrea/SKILL.md. Laat een eigen Codex-agent die skill gebruiken. Verifieer de ondersteunde agentlocatie en ontdekking in de doelversie. Als installatie via de plugin geen agent registreert, lever een apart installeerbare projectagent met installatie-instructies en vermeld die beperking.
- Gebruik de bestaande REA-integratie waar beschikbaar. Controleer de aanwezige tools, vermijd dubbele MCP-registraties. Documenteer de vereiste REA-installatie in README.md. Test zowel met als zonder actieve REA-server.

## 2. Workflow

1. Herken “Reverse Engineer de app <naam>”. Zoek eerst het meegeleverde exemplaar, dan in /Applications en ~/Applications. Controleer naam, bundel-ID en versie. Vraag bij twijfel om een keuze en bij ontbreken om een pad of demo. Gebruik zo nodig een afzonderlijke lokale werkkopie zonder overschrijven. Houd app, help en testgegevens buiten Git.
2. Gebruik een werkende demo of een door de gebruiker geactiveerde versie. Noteer alleen zichtbare functionele beperkingen. Laat afgeschermde functies open. Geen sleutels of inloggegevens achterhalen, activatie wijzigen of licentiecontroles omzeilen.
3. Vraag vóór de eerste computerbesturing expliciet toestemming om de app te openen, Help te raadplegen en beide apps met testdata te bedienen. Respecteer de toegestane handelingen. Ga bij weigering verder met aangeleverde documentatie. Markeer UI-controles als onbevestigd.
4. Inventariseer pdf’s, ingebouwde Help en vanuit de app gekoppelde online Help. Leg versie en leesvolgorde vast. Begin op pagina één, ook bij voorwerk. Vraag bij ontbrekende bronnen om het ontbrekende deel. Verzin geen tussenliggende stappen.
5. Werk per hoofdstuk. Noteer bronlocatie, invoer, handelingen, verwacht resultaat, foutgevallen en waarnemingen. Gebruik REA gericht voor open vragen over toegestane functies, bijvoorbeeld ondersteunde documenttypen. Scheid documentatie, waarneming en hypothese. Meld ontbrekende REA-tools en zet het documentatiewerk voort.
6. Implementeer het beschreven gedrag zelfstandig in een afzonderlijk project. Test beide apps met dezelfde synthetische gegevens. Leg afwijkingen vast, verbeter en hertest. Bewaar per hoofdstuk de status, resterende vragen en eerstvolgende pagina. Markeer een hoofdstuk pas als geverifieerd na een geslaagde vergelijking.

## 3. Acceptatie en publicatie

- Test met een eigen kleine voorbeeldapp en een handleiding in twee delen. Controleer voorrang van de bijlage, meerdere versies, ontbrekende app, geweigerde bediening, ontbrekende REA-server, een geblokkeerde demofunctie en hervatting na hoofdstuk één.
- Controleer schema, relatieve paden, agentselectie, Nederlandse trigger en een bewust afwijkend testresultaat. Een gemiste afwijking blokkeert de release.
- Publiceer de geteste plugin op main in TheMisfit68/jv-rea-plugin. Voeg daarna één item toe in TheMisfit68/jv-marketplace onder .agents/plugins/marketplace.json. Volg jv-ai-plugin met source url, https://github.com/TheMisfit68/jv-rea-plugin.git, main, AVAILABLE, ON_INSTALL en Developer Tools.
- Test installatie vanuit Built by JV in een schoon profiel. Controleer skill, agent en REA afzonderlijk. Noteer geteste versies, commit-ID’s en eventuele handmatige stappen. Werk dit plan bij na elke fase.

## Uitvoering 0.1.0

Manifesten, skill, sjabloon en afzonderlijke projectagent aangemaakt. Lokale installatie via Codex CLI geslaagd. Controleer na publicatie de GitHub-installatie. Praktijktests met een echte app en REA blijven afzonderlijke acceptatiestappen.

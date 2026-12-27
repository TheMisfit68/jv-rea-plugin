# <img src="assets/icon.png" width="48" alt=""> JV REA

Installeer **JV REA** via Built by JV in Codex. Start een nieuwe sessie en vraag “Reverse Engineer de app MijnApp”. Voeg een werkende demo en de handleiding toe indien beschikbaar. Met `$jvrea` selecteer je de skill expliciet.

Installeer Reverse Engineer Anything en Hopper vooraf. Versie 1 vereist beide tools, een werkkopie, toestemming voor computerbesturing en hoofdstukdelegatie. Ook “Reconstrueer de app MijnApp” activeert de skill. De plugin bevat geen REA-server. De referentie en licentie blijven ongewijzigd.

## Installatie via Codex CLI

Voeg de marketplace alleen toe als die nog ontbreekt.

```sh
codex plugin marketplace add TheMisfit68/jv-marketplace
codex plugin add jv-rea-plugin@built-by-jv
```

## Afzonderlijke projectagent

Voor een vertrouwd project kun je de agent toevoegen vanuit de projectmap. De skill werkt ook zelfstandig. Deze stap maakt .codex/agents/jvrea.toml en weigert een bestaand bestand te vervangen.

```sh
sh "${CODEX_HOME:-$HOME/.codex}/plugins/cache/built-by-jv/jv-rea-plugin/1.0.0/skills/jvrea/install-agent.sh" "$PWD"
```

Bewaar bij een upgrade je oude agent buiten .codex/agents voordat je het script uitvoert. Open het project opnieuw en vraag “Gebruik de jvrea-agent om MijnApp te reconstrueren”. Controleer de eerste vergelijking met de originele app voordat je verdergaat.

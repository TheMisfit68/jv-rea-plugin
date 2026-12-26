# <img src="assets/icon.png" width="48" alt=""> JV REA

Installeer **JV REA** via Built by JV in Codex. Start een nieuwe sessie en vraag “Reverse Engineer de app MijnApp”. Voeg een werkende demo en de handleiding toe indien beschikbaar. Met `$jvrea` selecteer je de skill expliciet.

Installeer Reverse Engineer Anything afzonderlijk voor technische inspecties. Zonder REA kan de skill verder met documentatie en toegestane UI-tests. De plugin bevat geen REA-server. De referentie en licentie blijven ongewijzigd.

## Installatie via Codex CLI

Voeg de marketplace alleen toe als die nog ontbreekt.

```sh
codex plugin marketplace add TheMisfit68/jv-marketplace
codex plugin add jv-rea-plugin@built-by-jv
```

## Afzonderlijke projectagent

Voor een vertrouwd project kun je de agent toevoegen vanuit de projectmap. De skill werkt ook zelfstandig. Deze stap maakt .codex/agents/jvrea.toml en weigert een bestaand bestand te vervangen.

```sh
sh "${CODEX_HOME:-$HOME/.codex}/plugins/cache/built-by-jv/jv-rea-plugin/0.1.1/skills/jvrea/install-agent.sh" "$PWD"
```

Open het project opnieuw en vraag “Gebruik de jvrea-agent om MijnApp te reconstrueren”. Controleer de eerste vergelijking met de originele app voordat je verdergaat.

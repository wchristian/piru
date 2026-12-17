# German (de) — register and glossary

The German table is `localization/de_translations.py` (English catalog key → German), applied by
`translate_catalog.py`. Every new line follows these rules.

Mechanism-of-action prose from the substance database is in `localization/de_moa_translations.py`,
keyed by the complete English text, as for Japanese: a changed source text shows in English until its
key is updated. It keeps every hedge, number and qualifier of the source, in the register of a German
Fachinformation.

## Register

- **Du, not Sie.** A sentence that addresses the reader uses informal *du*, lowercase ("Dein Protokoll ist
  unverändert", "Trage ein paar Dosen ein"), as Spanish uses *tú*, French *tu* and Turkish *sen*.
- **Imperatives end in -e** ("Wähle", "Trage … ein", "Importiere", "Tippe auf"), as Apple's and Google's
  German do. It is the only form every verb has: "Öffne", "Atme", "Warte" and "Sammle" have no short
  form, so the long form keeps a screen consistent. Verbs whose imperative has no -e stay as they are
  ("Gib", "Nimm", "Iss", "Sieh", "Lies"), as do "Lass" and "Komm", whose long form reads stiffly.
- **Buttons, menu items, titles and row labels are infinitives or noun phrases** ("Notiz hinzufügen",
  "Dosis eintragen", "Endzeit"), the form Apple's German uses.
- **Sentence case.** Only the first word and nouns are capitalized ("Schnelleintrag", "Neue Dosis
  eintragen", never "Neue Dosis Eintragen"). Proper nouns and Apple's feature names keep their spelling
  (Sperrbildschirm, Home-Bildschirm, Live-Aktivität).
- **No role nouns for the reader, no gender characters.** Address the reader directly instead of
  "Nutzer" or "Benutzer:innen", and recast third parties neutrally ("ärztlicher Rat", "medizinisches
  Fachpersonal") rather than writing "Ärzt*innen".
- **The English voice carries over:** plain, anti-guilt, assumes competence. Piru is a reference, a record
  and a model. A translation never adds advice, a warning or a judgment the English lacks, never drops a
  sentence the English has, and never softens a substance, dose or use term.
- **"Schadensminimierung" and "Safer Use" never appear**, as "harm reduction" never appears in English.
- **Hedges stay hedges.** "commonly reported" is "häufig berichtet", never a bare statement of frequency;
  "may", "likely" and "estimated" keep their uncertainty ("kann", "wahrscheinlich", "geschätzt").
- **Slang where the English is slang** (come-up, comedown, crash, trip, wired), in the words German
  drug-checking and community sources use. Warnings, emergency copy and pharmacology stay plain.
- **Write German, not English in German words.** Rebuild the sentence in German order: the verb goes to
  the end of a subordinate clause, and a long English noun chain becomes a compound or a genitive.
- **A label stays about as short as its English.** German runs about a third longer, and a compound
  cannot wrap, so rows, chips and buttons take the shortest word that is still clear ("Vorrat", not
  "Lagerbestand"), and a narrow label may use the abbreviations below.

## Typography

- Quotation marks are `„ “`; nested quotes are `‚ ‘`. An apostrophe is `’`.
- Ellipsis is `…`, after a no-break space when it follows a word ("Importieren …", "Lädt …"), as in
  Apple's German. A dash between clauses is an en dash with a space on each side
  (` – `), never an em dash.
- Decimal comma and thousands point in numbers written into text ("0,02 g", "1.000"). Placeholders are
  left alone: the app formats those for the locale.
- A no-break space (U+00A0) goes between a number and its unit ("5 mg") and before a percent sign
  ("50 %"). In a format key this is `%lld %%` with U+00A0 before `%%`.
- Times are 24-hour. Narrow labels abbreviate hours, minutes, seconds, days and weeks to `Std.`, `Min.`,
  `Sek.`, `Tg.` and `Wo.`; running text spells them out.

## Format rules

- A translation carries exactly the placeholders of its key (`%@`, `%lld`, `%.1f`, `%%`, …).
- When the German order differs from the English, **every** placeholder in that string takes its position:
  `%1$@`, `%2$lld`, … numbered by the English order. German moves verbs and placeholders more often than
  the Romance languages do, so expect this in many sentences.
- `**bold**` markers, line breaks and links are kept.
- **No article or inflected adjective before a name the app fills in.** A substance's gender and case
  cannot be known (das Ketamin, die Ascorbinsäure, der Alkohol), so never "der %@" or "deinen %@"; recast
  with a preposition that needs no article ("für %@", "von %@") or a colon ("Löschen: %@").
- **No compound with a placeholder.** "%@-Dosis" breaks on a name with spaces, so write "Dosis von %@"
  or "Dosis: %@". Compounds with fixed abbreviations take a hyphen ("MDMA-Dosis", "SSRI-Wechselwirkung").
- Piru, skin names (Tsuki, Yuki, Gatsby, …), brand names, Face ID, Touch ID, iCloud, Dynamic Island,
  chemistry abbreviations (Cmax, LogP, SMILES, CYP2D6, 5-HT2A, NMDA, GABA-A), units and strings already
  in another language (emergency-number labels) are left as they are.
- Substance and class names use the German pharmacological form (Ketamin, Koffein, Paracetamol,
  Benzodiazepin). Code names (MDMA, LSD, 2C-B, THC) stay as they are.

## Counts

The app's own inflection for Android (`Inflection+Android.swift`) knows only English, Spanish, French
and Portuguese plurals, and treats any other language as English, so `^[%lld Dosis](inflect: true)` would
not come out as German there. German plurals are too irregular for rules anyway (Dosis → Dosen,
Eintrag → Einträge, Gerät → Geräte).

- **A key the English counts with `^[…](inflect: true)` goes in `DE_PLURALS`**, as its `one` and `other`
  forms: `("%lld Dosis", "%lld Dosen")`. `translate_catalog.py` writes them as the key's plural
  variation. A key with a second argument is the exception: it goes in `DE` with the count set apart
  (a label before the number, as below), because Android resolves a plural variation only for a single
  argument.
- **Every other count sets its number apart** so no noun has to agree with it: a label before the number
  ("Einträge: %lld", "Mindestens %lld Zeichen" only where the noun is the same in both numbers), or an
  abbreviation that reads the same for every number (`Std.`, `Min.`, `Tg.`, `Tbl.`). A percent is
  `%lld %%` with the no-break space.

## Glossary

| English | German |
|---|---|
| dose | Dosis (plural Dosen) |
| active (a dose, substance, session) | aktiv (“aktiviert” is an enabled setting or source) |
| device | Gerät |
| log (verb) · logged | eintragen (“Dosis eintragen”) · eingetragen |
| log, entry (noun) | Eintrag |
| journal (the tab and everything recorded) · dose log | Protokoll (neuter: „dein Protokoll“, „des Protokolls“) · Dosisprotokoll. The app name „PsychonautWiki Journal“ stays |
| logs (diagnostics for the developer) | Logs („Logs an die Entwicklung senden“), never „Protokolle“, which would read as the journal |
| protocol (a dosing regimen) | Schema („Typisches Schema“, „Peptidschemata“), never „Protokoll“ |
| save · delete · remove · edit · add | speichern · löschen · entfernen · bearbeiten · hinzufügen |
| Done · Cancel · Close | Fertig · Abbrechen · Schließen |
| Quick Log | Schnelleintrag |
| Journal · Library · Tools · Insights · Search | Protokoll · Bibliothek · Werkzeuge · Auswertung · Suchen |
| Settings | Einstellungen |
| substance | Substanz |
| session | Sitzung |
| experience | Erfahrung |
| timeline | Zeitleiste |
| half-life | Halbwertszeit |
| onset | Wirkungseintritt (label: Beginn) |
| come-up · peak · offset | Anfluten · Peak · Abklingen |
| afterglow | Afterglow (a deliberate English borrowing, as the community uses it) |
| trip · bad trip · wired | Trip · Horrortrip · aufgedreht |
| comedown · crash | Comedown · Crash |
| after-effects | Nachwirkungen |
| baseline | Ausgangswert |
| threshold | Schwelle |
| dose tiers: threshold, light, common, strong, heavy | Schwelle, leicht, normal, stark, sehr stark |
| About right (dose rating) | Genau richtig |
| staged (the Quick Log tray) | vorgemerkt |
| confidence (of an estimate) | Sicherheit (“Hohe Sicherheit”) |
| redose | Nachdosis (noun), nachlegen (verb) |
| route (of administration) | Konsumform |
| oral · sublingual · buccal · insufflated · smoked · vaporized · inhaled | oral · sublingual · bukkal · nasal · geraucht · verdampft · inhaliert |
| rectal · transdermal · subcutaneous · intramuscular · intravenous | rektal · transdermal · subkutan · intramuskulär · intravenös |
| tolerance · cross-tolerance | Toleranz · Kreuztoleranz |
| withdrawal | Entzug |
| steady state | Steady State |
| clearance · bioavailability | Clearance · Bioverfügbarkeit |
| receptor · affinity · agonist · antagonist | Rezeptor · Affinität · Agonist · Antagonist |
| reuptake inhibitor · releasing agent | Wiederaufnahmehemmer · Freisetzer |
| stimulant · depressant · psychedelic · dissociative · deliriant · empathogen · opioid | Stimulans · Depressivum · Psychedelikum · Dissoziativum · Delirantium · Empathogen · Opioid |
| SSRI · SNRI · MAOI · CNS | SSRI · SNRI · MAO-Hemmer · ZNS |
| interaction · combination | Wechselwirkung · Kombination |
| med · meds · My Meds | Medikament · Medikamente · Meine Medikamente |
| supplement | Supplement |
| tablet · capsule | Tablette · Kapsel |
| tab · cap · drop · unit (after an amount) | Tbl. · Kps. · Tr. · E. |
| inventory · in stock | Vorrat · vorrätig |
| regimen | Einnahmeplan (narrow label: Plan) |
| due · taken · skipped | fällig · genommen · ausgelassen |
| reminder · check-in | Erinnerung · Check-in |
| skin (UI theme) | Design |
| favorite · profile · tab (UI) | Favorit · Profil · Tab |
| tag · note | Schlagwort (“Tag” is also a day) · Notiz |
| backup · back up · restore | Backup · sichern (Apple: „Jetzt sichern“) · wiederherstellen |
| Feeling · Energy (curves and lenses) | Befinden · Energie |
| Usage (Insights) · adherence | Konsum · Einnahmetreue |
| pair · unpair · pairing code | koppeln · entkoppeln · Kopplungscode |
| phone · this phone | Handy · dieses Handy |
| notifications · paste | Mitteilungen · einsetzen (Apple's words) |
| Quiet (med) · Together · Apart | Lautlos · Zusammen · Getrennt |
| drink (alcohol unit) · standard drink | Drink · Standarddrink |
| common doses (unit) | Normaldosen |
| extended-release (label) | retard (as on German packs: „Methylphenidat retard“); "retardiert" only in running text, since alone it reads as Duden's other sense |
| Injection Levels (tool) · course (peptide) | Depotspiegel · Anwendungsdauer |
| Scheduled Summary · Time Sensitive | „Geplante Übersicht“ · „Dringliche Mitteilungen“ (Apple's labels) |
| crisis lines | a service's own name stays („Crisis Text Line“, „Samaritans“); a generic description is translated („Krisentelefon“, „SADAG-Krisentelefon“) |
| passphrase (backups) · passcode (app lock) | Passphrase · Code |
| decoy (journal, passcode) | Tarn- (Tarnprotokoll, Tarncode) |
| model · modeled · estimate | Modell · modelliert · Schätzung |
| In Your Body · body load | In deinem Körper · Körperlast |
| Live Activity · Lock Screen · Home Screen | Live-Aktivität · Sperrbildschirm · Home-Bildschirm |
| Apple Health | Health (the app's name on German iPhones) |
| overdose | Überdosis |
| emergency services | Rettungsdienst (never “Notaufnahme”, a hospital’s ER) |
| grapefruit | Grapefruit |
| Not medical advice | Keine medizinische Beratung |

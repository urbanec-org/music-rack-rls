# Music Rack

**Katalog hudebních nosičů v telefonu** – gramofonové desky (LP), CD a kazety (MC). Naskenuješ čárový kód
nebo vyfotíš katalogové číslo a Music Rack doplní interpreta, název, vydání, žánr a obálku z Discogs
nebo MusicBrainz. Bez registrace, bez reklam a bez cloudu: všechno zůstává v tvém telefonu.

[**⬇ Stáhnout nejnovější verzi**](https://github.com/urbanec-org/music-rack-rls/releases/latest)

Aplikace je pro Android 12 a novější a je v češtině. Má stejný vzhled a ovládání jako
[Knihovna](https://github.com/urbanec-org/book-shelf-rls).

---

## Co umí

- **Skenování čárových kódů** deska po desce i hromadně, s umístěním a žánrem pro celé kolo.
- **Katalogové číslo** ze štítku nebo hřbetu (hlavně starší desky bez čárového kódu).
- **Dohledání údajů** z Discogs (s vlastním tokenem z tvého Discogs účtu) a MusicBrainz, výběr konkrétního vydání (pressingu).
- **Médium** LP, CD nebo MC, obálka v poměru podle média, kazetu jde otočit.
- **Sbírka:** mřížka nebo seznam, řazení, filtry, hledání, umístění (regál, přihrádka…), poslech, hodnocení a statistiky.
- **Půjčené desky** s připomínkou, **seznam přání** s cenami v obchodech.
- **Záloha a export:** záloha celé aplikace do jednoho souboru (i automaticky jednou týdně), export do CSV a JSON.

## Soukromí

- Žádný účet, žádný server autora, žádné reklamy ani sledování.
- Aplikace se připojuje jen ke katalogům (Discogs, MusicBrainz, Cover Art Archive) a jednou denně ke GitHubu kvůli nové verzi.
- Discogs token zůstává jen v telefonu a není v záloze.

Údaje o deskách poskytují [Discogs](https://www.discogs.com) a [MusicBrainz](https://musicbrainz.org).

## Instalace

1. V telefonu otevři [nejnovější vydání](https://github.com/urbanec-org/music-rack-rls/releases/latest).
2. V části **Assets** stáhni soubor `MusicRack-….apk` a otevři ho.
3. Povol instalaci z prohlížeče (nebo Souborů) a potvrď ji.
4. Spusť **Music Rack** a povol přístup ke kameře.

Aplikace není na Google Play, proto se instaluje ze souboru. Google Play Protect může upozornit na neznámou aplikaci.

## Aktualizace

Music Rack se jednou denně podívá, jestli je nová verze, a nabídne ji. Ručně v **Nastavení → O aplikaci**.
Čísla verzí mají tvar `rok.měsíc.pořadí`, například `2026.12.1`.

## Ověření souboru

Vedle každého APK je soubor `.sha256` s kontrolním součtem. Všechna vydání jsou podepsaná stejným klíčem.

---

Když se ti aplikace líbí, můžeš autora podpořit přes [Revolut](https://revolut.me/scorpio256).

Zdrojový kód není veřejný. Tento repozitář slouží jen ke zveřejňování instalačních souborů.

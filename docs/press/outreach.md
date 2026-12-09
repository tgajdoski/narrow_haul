# Press outreach drafts (December 2026)

Drafts only. Nothing here has been sent. Written 2026-11-26.
Contacts and their status: `docs/press_contacts.csv` (checked 2026-11-26).

## Send checklist

1. **Make the codes first.** The game is free, so a code unlocks the
   **Full Game** (every Expedition, no ads between missions).
   - iOS: **done 2026-11-26.** Offer *Press - Full Game free* on
     `nh_full_game`: 500 one-time codes, valid to 2027-03-31. Download the CSV
     from App Store Connect → In-App Purchases → Full Game → Offer Codes →
     Download. Send each as a one-tap link:
     `https://apps.apple.com/redeem?ctx=offercodes&id=6820095954&code=CODE`.
     Redeem one yourself first to check the game unlocks the Full Game.
   - Android: Play Console → Narrow Haul → Promo codes → `nh_full_game`.
   - One iOS and one Android code per email (Android only for the Android
     sites). Note which code went to whom in the CSV `notes` column.
2. **Send from `contact@zafrk.com`**, the address on the website and press
   kit, so replies match what writers see on the site.
3. **Before sending:** open https://zafrk.com/narrow-haul/press and check the
   trailer, zip and screenshots load. The fact sheet there still says
   *Release: Late 2026* on the live site; the fix is committed (2026-11-26), so
   run `website/deploy.sh` first.
4. **Space the sends out:** one or two a day, news desks first (the Salvage
   Chaos weekend is Sat 5 – Sun 6 December; news needs a few days' lead).
   Suggested order: Pocket Gamer news (Mon 30 Nov), Android Authority +
   Android Police (Tue 1 Dec), Pocket Gamer reviews (Wed 2 Dec), Gamezebo
   (Thu 3 Dec), Droid Gamers (Fri 4 Dec).
5. **One email per outlet, personal, plain text.** Gamezebo says outright that
   mass mail and press-release services go to spam.
6. **Log everything** in `docs/press_contacts.csv`: date sent, code used, reply,
   coverage link. Follow up once after 7 days (template at the bottom), then
   stop.
7. Salvage Chaos facts, if a writer asks: it runs on the two dispatch days,
   Sat 5 Dec 08:00 UTC to Mon 7 Dec 08:00 UTC. Pilots still in the Training
   Grounds (Cadet tier) get a standard daily that weekend; everyone past it
   gets the three caches.
8. Fill every `[BRACKET]` before sending. Don't promise dates for future
   updates (seasonal events, share cards).

Links used below:
- App Store: https://apps.apple.com/app/narrow-haul/id6820095954
- Google Play: https://play.google.com/store/apps/details?id=com.zafrk.narrowhaul
- Press kit: https://zafrk.com/narrow-haul/press (trailer, 8 screenshots, logo, fact sheet, zip)
- Trailer: https://youtu.be/Qzr7kQMdvJg
- Website: https://zafrk.com/narrow-haul/

---

## 1. Pocket Gamer, news desk (news angle)

**To:** news@pocketgamer.co.uk
**Subject:** Narrow Haul: Thrust-style cave hauler, Salvage Chaos weekend 5–6 Dec

> Hi Pocket Gamer news team,
>
> Narrow Haul is out now on iOS and Android: a physics cave flyer in the line
> of Thrust and Gravitar. You fly a small cargo tug through narrow caves, hook a
> heavy pod on a line and land both on the pad while it swings.
>
> Saturday 5 and Sunday 6 December are a Salvage Chaos
> weekend: the Daily Dispatch, the mission every pilot at the same stage flies
> that day, drops three mystery "?" caches. Each relic is a boon or a curse:
> an overshield, slowed time, or a bee in the engine and a fuel leak. It
> repeats on the first weekend of every month.
>
> 68 missions, six ships, plays offline. Made by one developer, signed off by
> young test pilots. Free with light ads; one Full Game purchase.
>
> Codes: iOS [PROMO CODE], Android [PROMO CODE].
>
> Thanks,
> [Your name], Zafrk

**Links/attachments:** press kit, trailer, both store links. No attachments
(the press kit has everything).

## 2. Pocket Gamer, reviews desk (review angle)

**To:** reviews@pocketgamer.co.uk (for Catherine Dellosa, Reviews Editor)
**Subject:** Review code: Narrow Haul, a Thrust-style cave tow game (iOS + Android)

> Hi Catherine,
>
> I'd love Narrow Haul to be considered for review. It's a physics cave flyer
> in the line of Thrust and Gravitar, rebuilt for touch: thrust, a turn stick,
> and a heavy pod on a line that swings with every burn. Land the ship and the
> pod on the pad to deliver.
>
> There are 60 missions across seven worlds (low gravity, mine machinery, ice
> and wind, lava, gravity wells and zero-g, a fortress that shoots back), plus
> 8 long multi-leg Expeditions. Six ships fly differently, and the story plays
> out over the radio.
>
> It's made by one developer, and young test pilots sign off every build. It
> plays fully offline. No ads during a flight, and one purchase unlocks
> everything.
>
> Codes (Full Game): iOS [PROMO CODE], Android [PROMO CODE].
>
> Thanks,
> [Your name], Zafrk

**Links/attachments:** press kit, trailer, both store links.

## 3. Gamezebo (review angle)

Their *Get Reviewed* page asks for: description, screenshots, video, codes,
a title and a short pitch on what makes it unique. Personal email only.

**To:** editor@gamezebo.com
**Subject:** Narrow Haul: tow a swinging cargo pod through tight caves (iOS + Android)

> Hi Gamezebo team,
>
> The short pitch: Thrust meets a tow truck. You fly a tiny cargo tug through
> narrow caves, hook a heavy pod on a line and bring both home while the pod
> swings behind you, every drop of fuel counting.
>
> Narrow Haul is out now on iOS and Android. 68 missions: 60 in seven worlds,
> from low-gravity crystal caverns to a fortress that shoots back, plus 8 long
> convoy Expeditions. Six ships, each with its own handling. Mystery "?" caches
> hold 19 alien relics, half luck, half curse. A route guide and demo flights
> help when you're stuck.
>
> One developer made it; young test pilots approve every build (they're
> credited on the first screen). Offline, light ads, one Full Game purchase.
>
> Codes: iOS [PROMO CODE], Android [PROMO CODE].
>
> Thanks,
> [Your name], Zafrk

**Links/attachments:** trailer, press kit (screenshots + description), both
store links.

## 4. Droid Gamers (review angle, Android)

Their contact page asks for trailer, screenshots and info in the email, and
says to send an APK or code without asking first. They don't reply to
everything.

**To:** editor@droidgamers.com
**Subject:** Narrow Haul for Android: cave-flying cargo tug with real rope physics

> Hi Droid Gamers team,
>
> Narrow Haul is out now on Google Play. It's a physics cave flyer in the
> spirit of Thrust and Gravitar: fly a small cargo tug through narrow caves,
> hook a heavy pod on a line and land both on the pad. The pod swings, drags
> and bounces, and a hard knock ends the run.
>
> 68 missions across seven worlds plus 8 long Expeditions, six ships, a story
> told by radio, Play Games achievements and cloud save. It plays fully
> offline. No ads during a flight; one purchase unlocks everything.
>
> Made by one developer, with young test pilots signing off every build.
>
> Play code for the Full Game: [PROMO CODE]. Happy to send an APK instead.
>
> Thanks,
> [Your name], Zafrk

**Links/attachments:** Google Play link, trailer, press kit (screenshots).

## 5. Android Authority, news desk (news tip, Android)

Low odds: they rarely cover small games. Keep it a short tip.

**To:** news@androidauthority.com
**Subject:** Tip: solo-dev Thrust-style game Narrow Haul runs a Salvage Chaos weekend 5–6 Dec

> Hi,
>
> A small tip in case it fits a games roundup. Narrow Haul is a new physics
> cave flyer on Google Play, in the spirit of Thrust and Gravitar: you tow a
> swinging cargo pod on a line through tight caves and land both on the pad.
>
> On Saturday 5 and Sunday 6 December the shared daily mission gets three
> mystery caches, each a boon or a curse (slowed time, or a bee in the engine).
> It comes back on the first weekend of every month.
>
> 68 missions, six ships, fully offline, made by one developer. Free with
> light ads, one Full Game purchase.
>
> Play code: [PROMO CODE].
>
> Thanks,
> [Your name], Zafrk

**Links/attachments:** Google Play link, trailer, press kit.

## 6. Android Police (news tip, Android)

Their contact page lists editorial@ for topic ideas. Low odds, short tip.

**To:** editorial@androidpolice.com
**Subject:** Topic idea: Narrow Haul, a Thrust-style cave hauler from a solo dev

> Hi,
>
> A topic idea for a games roundup: Narrow Haul, a physics cave flyer now on
> Google Play. You fly a small cargo tug through narrow caves, hook a heavy pod
> on a line and land both on the pad while it swings behind you.
>
> It's made by one developer, plays fully offline, and has no ads during a
> flight; one purchase unlocks everything. 68 missions, six ships, Play Games
> achievements and cloud save. On 5–6 December the daily mission drops three
> mystery caches, each a boon or a curse, as it will on the first weekend of
> every month.
>
> Play code for the Full Game: [PROMO CODE].
>
> Thanks,
> [Your name], Zafrk

**Links/attachments:** Google Play link, trailer, press kit.

---

## 7. Short pitch for small YouTube / TikTok creators

Find channels with 5k–100k subscribers that cover mobile indies; the business
email is on the channel's About tab. Send to one creator at a time and name a
video of theirs you watched.

**Subject:** Narrow Haul: a cave-flying game made for crash clips (free code)

> Hi [NAME],
>
> I liked your [VIDEO]. I made Narrow Haul, a physics cave flyer for iOS and
> Android in the spirit of Thrust: you tow a heavy cargo pod on a line through
> tight caves and try to land both on the pad.
>
> Things that make good clips:
> - crashes, and near-misses with a pod swinging inches from the rock
> - the tractor beam tow, with the pod swinging on the beam
> - mystery "?" caches: Spore Trip turns the screen psychedelic, a bee in the
>   engine swells the ship
> - the Salvage Chaos daily on the first weekend of every month
>
> If you'd like to play, here's a code for the Full Game: [PROMO CODE]
> (iOS or Android, say which). No strings, no script; honest takes welcome.
> Trailer and clips: https://zafrk.com/narrow-haul/press
>
> Thanks,
> [Your name], Zafrk (one developer, plus young test pilots)

---

## 8. Big Indie Pitch (Pocket Gamer Connects London 2027, Mobile edition)

Status (checked 2026-11-26): open. Mobile edition on Mon 18 Jan 2027,
14:00–17:00, in person in London. **Entry deadline 23:59 Tue 5 Jan 2027.**
No entry fee is listed, but you must be registered for PG Connects London (a
conference ticket, needed by the deadline). They prefer unreleased games but
accept released ones. Every entrant gets a mention in Pocket Gamer's round-up.
Apply: https://forms.gle/bxLoq2pyH46RCS876 (page 1 asks Mobile vs PC/Console
and whether you have a ticket; the later fields and their limits aren't
visible without starting the form). Only worth it if a London trip in January
works.

**One-line pitch** (≤ 25 words):
Narrow Haul is Thrust meets a tow truck: fly a cargo tug through tight caves
and land it with a heavy pod swinging on a line.

**Short description** (~60 words):
Narrow Haul is a physics cave flyer for iOS and Android. You fly a small cargo
tug through narrow caves, hook a heavy pod on a line and land both on the pad
while the pod swings behind you. 68 missions, six ships, a story told by radio,
fully offline. Made by one developer and signed off by young test pilots.

**Longer description** (~130 words, if the form has a big text field):
Narrow Haul brings the Thrust and Gravitar cave flyer to touch screens, with
one twist: you're hauling cargo. Hook a heavy pod on a line and every burn
swings it, so the skill is flying two bodies at once and landing both on the
pad. There are 60 missions across seven worlds (low gravity, mine machinery,
ice and wind, lava, gravity wells and zero-g, and a fortress that shoots back)
plus 8 long multi-leg Expeditions. Six ships fly differently. Mystery caches
hold 19 relics, boons and curses. A route guide and demo flights help when
you're stuck. It plays fully offline, with no ads during a flight and one
purchase that unlocks everything. Made by one developer; young test pilots
sign off every build. Out now on the App Store and Google Play.

**Studio:** Zafrk, 1 person, self-funded. **Platforms:** iOS, Android.
**Links:** press kit, trailer, both store links.

## 9. distribute()

Not available: dodistribute.com is now an unrelated site (checked
2026-11-26). Marked `inactive` in the CSV. Nothing to paste.

---

## 10. Follow-up (send once, 7 days after the first email, same thread)

**Subject:** Re: [ORIGINAL SUBJECT]

> Hi [NAME / team],
>
> A quick follow-up on Narrow Haul, the cave-flying cargo game I sent last
> week. The codes still work: iOS [PROMO CODE], Android [PROMO CODE]. The press
> kit has the trailer and screenshots: https://zafrk.com/narrow-haul/press
>
> If it's not a fit, no problem, and thanks for reading.
>
> [Your name], Zafrk

After this one follow-up, don't write again unless they reply.

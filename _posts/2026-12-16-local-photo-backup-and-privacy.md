---
title: "Local backup and privacy: what \"Data Not Collected\" means"
seo_title: "Photo backup privacy: what Data Not Collected means · Gallerya"
description: >-
  What an App Store label of Data Not Collected promises and what it does not, and why a photo backup with no account and no server has less to leak.
summary: >-
  A backup app reads every photo you have ever taken. Where those photos go afterwards, and who
  else can reach them, is the privacy question that matters. A local backup answers it with a
  drive you can hold.
last_modified_at: 2026-12-16
keywords: [photo backup privacy, Data Not Collected meaning, App Store privacy label, offline photo backup, private photo backup without cloud, no account photo backup]
tint: azure
kicker: Privacy
---

## What the label says

Every app on the App Store has a privacy section, filled in by its developer, listing the data the
app collects. The strongest answer it can give is **Data Not Collected**.

In Apple's terms, to "collect" data is to send it off the device in a way that lets the developer,
or the developer's partners, keep it longer than it takes to answer the request. [Apple's own
definitions](https://developer.apple.com/app-store/app-privacy-details/) cover the details. So
"Data Not Collected" means the developer is stating that nothing about you, or from your photos,
is sent anywhere it is kept.

Two honest caveats:

- **The label is the developer's declaration.** Apple reviews apps, but the label is what the
  developer says. It is worth more when the app's design makes it easy to believe: no account,
  no server, nothing to sign in to.
- **It covers the developer, not Apple.** Downloading the app, buying something in it and Apple's
  own services are covered by Apple's privacy policy, not the app's label.

## Why "no account, no server" matters

Most photo backup is a service: your photos go to someone's computers and stay there. That can be
done carefully, and some services encrypt so that even they cannot read the files. But every
service has an account, and every account is a door:

- **Something to breach.** A server holding millions of libraries is worth attacking. A drive in
  your drawer holds one, and nobody can reach it over the internet.
- **Something to lock.** A forgotten password, a lost second factor, a payment that lapses, a rule
  you did not know you broke: each can stand between you and your own photos.
- **Something to change.** Prices rise, free tiers shrink, terms are rewritten, services close.
  An archive made of plain files on your own drive is not subject to any of that.
- **Something to scan.** Photos on a server can be analysed on that server. Photos on your drive
  are analysed by nobody unless you choose to.

A local backup removes the door rather than guarding it. The copy goes from your phone, down a
cable, onto a drive you own. The copy itself needs no connection; only originals still in iCloud
have to download first. Once they are on the phone, it works in airplane mode or in a hotel with
no Wi-Fi.

## What it leaves to you

To be straight about it, owning the copy means owning its risks:

- **The drive is a physical thing.** Anyone who has it can plug it into a computer and open your
  photos, as they could with a photo album. Keep it where you would keep one.
- **Your photos carry their metadata.** Originals include the date, the camera and, usually, where
  each photo was taken. A good backup keeps all of that, which is what you want, and it means a
  file shared from the drive carries it too.
- **Off-site is your job.** A drive at home is not protected against what happens to your home.
  [The 3-2-1 rule, for a phone](/blog/3-2-1-backup-rule-for-iphone-photos/) covers the second copy.

## Photo access on iOS

One more thing people notice. When a backup app asks for access to Photos, iOS offers **Full
Access** or **Limited Access**. There is no read-only option: iOS's levels are "add only" and
"read and write". So the prompt asks for more than a backup uses. What matters is what the app
does with it, which is another reason to prefer apps that say exactly what they do.

## Where Gallerya fits

Gallerya's App Store label is Data Not Collected. It has no account, no sign-in and no server, and
the backup has no upload path of any kind: your photos go from the phone to your drive and nowhere
else. It uses no analytics and no third-party SDKs. Its [privacy policy](/privacy/) lists the three
times anything at all leaves the phone: asking the App Store whether there is an update, buying
something through Apple, and Apple's SKAdNetwork crediting an ad, which Apple sends itself, without
anything that identifies you. A backup never changes your photo library; the only times it writes
to it are when you ask, from Cleanup or by copying a photo back from the drive.

{% include app-link.html ct="blog_privacy" %}

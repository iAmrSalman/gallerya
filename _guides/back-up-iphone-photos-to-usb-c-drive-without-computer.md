---
title: How to back up iPhone photos to a USB-C drive, without a computer
seo_title: "Back up iPhone photos to a USB-C drive, no computer · Gallerya"
description: >-
  Back up iPhone or iPad photos straight to a USB-C flash drive or SSD, with no Mac or PC: two ways to do it, what speed to expect, and how to know it worked.
summary: >-
  An iPhone with a USB-C port can write to a flash drive, an SSD or a card reader directly. No Mac,
  no PC, no cloud. Here are the two ways to do it, and what each one leaves out.
date: 2026-12-16
last_modified_at: 2026-12-16
order: 2
keywords: [back up iPhone photos to external drive without computer, iPhone photos to flash drive, back up iPhone to USB-C drive, backup iPhone photos to SSD, transfer photos from iPhone to flash drive without computer]
tint: azure
kicker: USB-C backup
---

## What you need

- **An iPhone or iPad with a USB-C port.** Every iPhone from iPhone 15 on has one, as do recent
  iPads. Older iPhones use Lightning; the ideas below still apply, but you need an adapter, and
  Lightning runs at USB 2 speed.
- **A USB-C drive.** A flash drive, a portable SSD, or a USB-C card reader with an SD card in it.
  It should be formatted exFAT or APFS. If it came formatted for Windows (NTFS), iOS cannot write
  to it. [Drive formats and power](/guides/iphone-external-drive-format-and-power/) covers this,
  and what to do when a drive keeps disconnecting.
- **Enough space.** At least the size of your library, plus room for the next year of photos.
  If you use iCloud Photos, Settings › your name › iCloud shows the library's full size; with
  Optimize iPhone Storage on, the figure in iPhone Storage is only what is on the phone.

Plug the drive in and open the **Files** app. Under **Browse › Locations** you should see the drive
by name. If it is not there, iOS cannot see it, and no app can either: try another cable or port,
or reformat it.

## Way one: Save to Files, built into iOS

For an album, a trip or a few hundred photos, iOS can do it on its own:

1. In **Photos**, tap **Select** and choose the photos and videos.
2. Tap the **Share** button, then **Save to Files**.
3. Choose the drive under Locations, pick or make a folder, and tap **Save**.

It costs nothing and needs no app. It is also hard work for a whole library:

- **Nothing remembers what you copied.** Next month you either select everything again and wait
  for duplicates, or pick out what is new by eye.
- **Large selections are slow to make and can stop part-way**, with no clear record of where.
- **Nothing checks the copies.** If a file was cut short, you find out when you open it, years
  later.
- **Originals in iCloud.** With Optimize iPhone Storage on, many full-size originals are only in
  iCloud, and each has to download before it can be saved. See
  [stopping iCloud without losing photos](/guides/stop-paying-for-icloud-without-losing-photos/).

## Way two: a backup app

An app built for this keeps a record of what is already on the drive and copies only what is new,
so the second backup takes minutes rather than hours. What to look for in one, whichever you
choose:

- **Originals, not re-encodes.** Full-resolution HEIC, JPEG and RAW, original-quality video, and
  Live Photos with their video half. Some apps export JPEG copies, which are smaller and not the
  same.
- **Only what is new.** A second run straight after the first should copy nothing.
- **Verification.** A checksum for every file, recorded when it is written, that can be checked
  again later. [What "verified" means](/guides/what-verified-backup-means-checksums/).
- **A format you can read without the app.** Plain folders and files, so the archive outlives the
  app that made it.
- **It downloads iCloud-only originals** rather than skipping them or saving a preview.

## How long it takes

The drive sets the pace, and so does the port:

| | Typical write speed | 50 GB takes about |
|---|---|---|
| Inexpensive USB-C flash drive | 10–30 MB/s | 30–85 minutes |
| A decent USB-C SSD | 200 MB/s or more | About 5 minutes of writing at best; a library of small photos takes longer |

The port matters on an iPhone. The Pro models from iPhone 15 Pro on support USB 3 speeds with a USB
3 cable; the other models have run at USB 2 speed, which is at most 60 MB/s in theory and less in
practice. Apple lists it in each model's tech specs. The cable in the box is a charging cable,
so for a fast SSD on a Pro, use a USB 3 cable or a drive that plugs straight in.

Two things are slower than the drive: originals that must download from iCloud first, which are
bound by your internet connection, and video. A minute of 4K at 60 frames a second is roughly
400 MB.

## Keep it plugged in, and the app open

- **iOS suspends apps in the background**, and can drop access to an external drive when it does.
  A backup to a drive runs with the app open. Plug the phone into a charger if the run is long.
- **Power.** The phone powers the drive. Flash drives and most SSDs are fine; portable hard drives
  with spinning disks often want more than a phone supplies. If a drive disconnects part-way, a
  USB-C hub with a charger plugged into it usually fixes it.

## Check it worked

Unplug the drive, plug it into a computer if you have one, and open a few photos from different
years, a long video, and a Live Photo. Better still, use something that checks every file against
its recorded checksum, because a sample only proves the sample.

Then keep the drive somewhere sensible. One drive is one copy: if you clear photos from your phone
afterwards, the drive may be the only place they exist. [The 3-2-1 rule, for a
phone](/blog/3-2-1-backup-rule-for-iphone-photos/) is the short version of what is enough.

## Where Gallerya fits

Gallerya is way two, on the phone itself. Plug in a USB-C drive, choose a folder, and tap Back Up:
it copies the originals of everything new, including the ones only in iCloud, hashes every file
with SHA-256 as it is written, and writes ordinary dated folders and a plain-text catalog any
computer can read. The next run copies only what the drive does not already hold. It shows a
figure and an estimate before it starts, and backs up while it is open, as above.

{% include app-link.html ct="guides_usb_c" %}

---
title: "Which drive works with an iPhone: formats, power and disconnects"
seo_title: "iPhone external drive: exFAT, APFS, power · Gallerya"
description: >-
  Which USB-C drives an iPhone can write to: exFAT, APFS, FAT32's 4 GB limit and NTFS, how much power a phone supplies, and how to stop a drive disconnecting.
summary: >-
  Most problems with a drive on an iPhone come down to two things: a format iOS cannot write, or a
  drive that wants more power than the phone gives it. Both are easy to fix once you know which.
date: 2026-12-16
last_modified_at: 2026-12-16
order: 3
keywords: [iPhone external drive format, exFAT vs APFS iPhone, FAT32 4GB limit, NTFS iPhone, USB-C flash drive iPhone, does iPhone support external SSD, iPhone drive keeps disconnecting]
---

## Formats: which ones an iPhone can write

A new drive comes formatted for whoever the maker expected to plug it in. An iPhone can use four
formats, and not the fifth common one:

| Format | iPhone writes it | Mac | Windows | Largest single file | Notes |
|---|---|---|---|---|---|
| **exFAT** | Yes | Yes | Yes | No practical limit | The one that works everywhere. Not journaled: unplugging mid-write can damage the file system, so eject or stop before you pull it. |
| **APFS** | Yes | Yes | Not without extra software | No practical limit | Apple's own. Journaled and robust. The right choice if the drive only ever meets Apple devices. |
| **Mac OS Extended (HFS+)** | Yes | Yes | Not without extra software | No practical limit | Older Apple format. Works, but APFS is the modern one. |
| **FAT32 (MS-DOS)** | Yes | Yes | Yes | **4 GB** | Many small flash drives ship with it. A file over 4 GB cannot be written at all. |
| **NTFS** | **No** | Read only | Yes | — | The usual format for Windows drives. iOS cannot write to it, so it cannot be a backup destination. |

### The FAT32 4 GB limit, in practice

Photos are nowhere near 4 GB. Video is: a minute of 4K at 60 frames a second is roughly 400 MB, so
a ten-minute clip passes the limit. On FAT32 that video fails to copy while everything else
succeeds, which is exactly the kind of gap you do not notice until you need the file. Reformat as
exFAT or APFS before the first backup.

### Which to choose

- **exFAT** if you want to plug the drive into a Windows PC, or any computer you do not own, one
  day. That is most people's reason for a drive in a drawer: it should open anywhere.
- **APFS** if every computer you will use is a Mac, and you value the file system's own
  resilience over Windows compatibility.

### How to reformat

Reformatting **erases everything on the drive**. Copy off anything you want first.

- **On a Mac:** Disk Utility, select the drive (choose View › Show All Devices to see the device
  itself, not just its volume), Erase, then pick ExFAT or APFS. For exFAT, choose the GUID
  Partition Map scheme.
- **On Windows:** File Explorer, right-click the drive, Format, then exFAT.
- **On the iPhone itself:** recent versions of iOS can erase a drive in the Files app. Touch and
  hold the drive under Browse › Locations and choose Erase, if your version offers it.

## Power: what a phone can and cannot run

Your iPhone powers whatever you plug into it, and it supplies less than a computer's port does.
Roughly:

- **USB-C flash drives** draw little and are fine.
- **Card readers** are fine; the card draws almost nothing.
- **Portable SSDs** are usually fine. Some large or very fast ones peak above what a phone
  supplies, most often at the start of a long write.
- **Portable hard drives with spinning disks** often want more than a phone gives, especially to
  spin up. Expect trouble without external power.

When a drive asks for too much, iOS may say the accessory needs too much power, or the drive may
simply disappear from Files part-way through a copy. Low battery and Low Power Mode make it more
likely.

### The fix: a hub with power

A USB-C hub with **power delivery pass-through** sits between the phone and the drive, with a
charger plugged into the hub. The charger powers the drive and charges the phone at the same time.
It is the standard answer to "my drive keeps disconnecting", and it also means a long first backup
does not end with a flat battery.

Plug the charger in before the drive, and use a short, decent cable between hub and drive.

## Speed: drive, port and cable

| | Typical write speed |
|---|---|
| Inexpensive flash drive | 10–30 MB/s |
| A decent USB-C SSD | 200 MB/s or more |

Then the iPhone's port caps it. The Pro models from iPhone 15 Pro on support USB 3 speeds with a
USB 3 cable; the other models have run at USB 2 speed, at most 60 MB/s in theory. Apple lists the
speed in each model's tech specs. A fast SSD on a USB 2 port is no faster than a good flash drive,
so on those models a flash drive is the sensible buy.

Many small files are slower than one large one, because each file has to be flushed to the drive
on its own. A thousand photos can take longer than their size suggests.

## Things that look like drive faults and are not

- **The drive does not appear in Files.** iOS only lists a drive while it is mounted. Unplug it,
  wait a few seconds, plug it back in. If it still does not show, try it on a computer: a drive no
  computer can read needs reformatting, and one no computer can see may have failed.
- **Free space shows wrong, or not at all.** iOS asks a drive for its free space in a few different
  ways, and not every file system answers all of them. It is a reporting gap, not a fault in the
  drive.
- **It worked yesterday and not today.** Often power: a lower battery than yesterday, or Low Power
  Mode on.

## Where Gallerya fits

Gallerya writes to any drive the Files app can write to: APFS, HFS+, exFAT and FAT32, on a flash
drive, an SSD or a card reader. The first time a drive is connected it measures how fast it writes
and how long it takes to flush one file, and uses both to estimate how long a backup will take. If
the drive is unplugged or loses power mid-run, the backup stops cleanly rather than failing item
by item, half-written files are cleaned up, and the next run picks up from the first item that did
not complete. If a drive does not report
its free space, the app says so rather than guessing.

{% include app-link.html ct="guides_drives" %}

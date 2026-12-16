---
title: How to stop paying for iCloud without losing your photos
seo_title: "Stop paying for iCloud without losing photos · Gallerya"
description: >-
  What happens when you stop paying for iCloud, why Optimize iPhone Storage may leave your originals only in iCloud, and the safe order to leave.
summary: >-
  Leaving iCloud+ is safe if you do it in the right order. The one trap is Optimize iPhone
  Storage: with it on, the full-size originals of many photos are only in iCloud, and the phone
  holds smaller copies.
date: 2026-12-16
last_modified_at: 2026-12-16
order: 1
keywords: [stop paying for iCloud, what happens if I stop paying for iCloud, backup photos without iCloud, Optimize iPhone Storage, iCloud alternative for photos]
tint: azure
kicker: Leaving iCloud
---

The plans are not expensive month to month, which is why people keep paying. In the US, iCloud+
is $0.99 a month for 50 GB, $2.99 for 200 GB and $9.99 for 2 TB, according to [Apple's price
list](https://support.apple.com/en-us/108047) as of December 2026. The 2 TB plan is $119.88 a year,
every year.

You can stop. The work is in getting your originals out first, and in doing the steps in an
order that never leaves a photo with no copy.

## What happens when you stop paying

When the plan ends you drop to the free 5 GB. If your iCloud content is larger than that, new
photos stop uploading to iCloud Photos and iCloud Backup stops backing your phone up. Apple
describes the details, and what it keeps for how long, in [Manage your iCloud
storage](https://support.apple.com/en-us/108922); read it before you change anything, because it is
Apple's account of Apple's service and it changes from time to time.

What matters for your photos is simpler: once iCloud is no longer the place they live, they need
to live somewhere else, in full size, before you turn anything off.

## The trap: Optimize iPhone Storage

With iCloud Photos on, Settings › Photos offers two choices:

- **Download and Keep Originals.** Every photo and video is on the phone at full size, and iCloud
  holds a copy too.
- **Optimize iPhone Storage.** When the phone runs short of space, iOS replaces full-size
  originals on the phone with smaller versions and keeps the originals only in iCloud. A photo is
  downloaded again when you open it.

Optimize is common, because it is what makes a full phone stop warning about storage. It also
means that, for a large library, **many of your originals exist in one place:
Apple's servers.** The photos look as if they are on your phone. Open one with no signal and it
is soft, or it shows a spinner.

So "I'll just turn iCloud Photos off" is the step to leave until last. When you turn it off, iOS
asks whether to download your photos and videos or remove them from the phone. If the library is
larger than the phone's free space, downloading everything back cannot finish. If you remove
them, the phone keeps only what was fully downloaded, and the rest exists only in iCloud, in the
account you are about to stop paying for.

### How to tell whether it applies to you

1. Open **Settings › Photos** and see which of the two options is ticked.
2. Compare the size of your library with your phone's free space. **Settings › your name ›
   iCloud** shows how much your photos take in iCloud, which is the whole library. **Settings ›
   General › iPhone Storage** shows the phone's free space. With Optimize on, the Photos figure
   there is only what is on the phone, so use the iCloud one.

If Optimize is on and your library is larger than the free space, your originals cannot all come
back to the phone. They have to go somewhere else: a computer, or a drive.

## The safe order to leave iCloud

The rule underneath every step: **never remove a copy until another full-size copy exists and has
been checked.**

1. **Copy the originals out.** To a drive or a computer, in full resolution, including the ones
   that are only in iCloud. A copy of what is on the phone is not enough if Optimize was on; the
   copying has to fetch the iCloud-only originals as it goes. Expect that part to be bound by
   your internet connection rather than the drive.
2. **Check the copy.** Open a sample from different years, including videos. Better, use a tool
   that compares every file against a checksum. ([What "verified" means](/guides/what-verified-backup-means-checksums/) explains why that is worth the time.)
3. **Make a second copy if you can.** One drive is one copy. Once iCloud is gone, the drive may be
   the only place some photos exist. [The 3-2-1 rule, for a phone](/blog/3-2-1-backup-rule-for-iphone-photos/) covers what is enough.
4. **Free up the phone, if you want to.** Remember that while iCloud Photos is on, deleting a
   photo on the phone deletes it from iCloud and from every other device signed in to it. That is
   sync, not a backup ([why that distinction matters](/blog/sync-is-not-a-backup/)). Delete only
   what your drive verifiably holds.
5. **Empty Recently Deleted.** Photos keeps deleted items there for 30 days, and they still count
   against your storage. In Photos, open Recently Deleted, under Utilities, and delete them all
   when you are sure.
6. **Turn iCloud Photos off.** Settings › Photos. If you want local copies of what you kept, choose
   to download them, and only if they fit.
7. **Downgrade the plan last.** In Settings, tap your name, then iCloud, and change the storage
   plan there. Doing it last means there is no point at which your only copy is
   in an account that has just shrunk.

Do steps 6 and 7 only after step 2 comes back clean. Done the other way round, with Optimize on,
your only full-size copies can end up in an account you have just shrunk.

## What you give up

To be straight about it, iCloud does things a drive does not:

- **It is off-site.** A drive at home is in the same fire, flood or burglary as the phone. Keep a
  second drive somewhere else, or keep a small cloud plan for the photos you would least want to
  lose.
- **It is automatic.** A drive is only as current as your last backup. Plugging it in once a week
  or once a month has to become a habit.
- **It syncs between devices.** A drive does not put your iPhone's photos on your Mac by itself.

If those matter more than $119.88 a year, a smaller plan for some photos plus a drive for all of
them is a reasonable middle.

## Where Gallerya fits

Gallerya does step 1 and step 2 on the iPhone itself. It copies the originals onto a USB-C drive,
downloading the ones that are only in iCloud as it goes, hashes every file with SHA-256 while it is
written, and records nothing in its catalog until it has been verified. The drive holds ordinary
dated folders any computer can open. Its Cleanup tab handles step 4: every item says whether the
drive holds it, items that are not backed up are left out of Select All, and by default each copy
is re-read and checked before anything is deleted.

{% include app-link.html ct="guides_icloud" %}

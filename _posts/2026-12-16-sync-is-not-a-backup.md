---
title: "Sync is not a backup: what iCloud Photos does when you delete"
seo_title: "Sync is not a backup: iCloud Photos and deletes · Gallerya"
description: >-
  iCloud Photos keeps every device the same, including your mistakes. Why a synced library is not a backup, and how to keep both.
summary: >-
  iCloud Photos is very good at one job: making every device show the same library. That includes
  the photo you deleted by mistake, on every device, as soon as it syncs.
last_modified_at: 2026-12-16
keywords: [sync is not backup, iCloud Photos backup, is iCloud a backup, iCloud Photos delete from all devices, backup photos without iCloud]
tint: violet
kicker: iCloud Photos
---

## What sync is for

With iCloud Photos on, your iPhone, iPad and Mac show one library. Take a photo on the phone and it
appears on the Mac. Edit it on the iPad and the edit appears everywhere. That is the job, and it
does it well.

The same rule applies to everything else you do. **Delete a photo on any device and it is deleted
on all of them, and from iCloud.** Crop one badly and the bad crop is what every device shows.
Sync has no opinion about whether a change was a mistake. It makes everything match.

## The safety net, and its limit

Photos does keep a net: deleted items wait in **Recently Deleted** for 30 days before they go for
good. That catches a mistake you notice within a month. It does not catch one you notice in a
year, and it is emptied by anyone who taps Delete All, or by iOS once the 30 days are up.

There is a second, quieter limit. When iCloud Photos is on, your iPhone's iCloud Backup does not
include your photos, because they are already in iCloud Photos. So the library in iCloud is not
backed up by iCloud Backup. It is one copy, and a deletion on any device reaches it.

## What a backup has to be

A backup is a copy that a mistake on the phone cannot reach. It has three properties sync lacks:

- **It is independent.** Deleting a photo on the phone does not delete the backup's copy.
- **It is a point in time.** It holds what you had when you made it, so a change made since can be
  undone by going back to it.
- **It survives the account.** A locked account, a forgotten password, a lapsed payment or a
  service that changes its terms do not take it with them.

A drive in a drawer has all three. So, mostly, does a second cloud service you copy to on
purpose, though it has an account of its own. A synced library has none of them, which is not a fault: it was never meant to.

## You can have both

None of this is an argument against iCloud Photos. Sync is the convenient part: photos on every
device, without thinking. A backup is the safe part: a copy that stays put when something goes
wrong. Plenty of people keep both, and the backup is what lets them use sync without worrying.

What sync makes risky is **freeing up space**. If you delete photos from a synced phone to make
room, you are deleting them from iCloud too. Before you do, make sure the copy you are relying on
is a backup in the sense above, and that it is complete. [What "verified"
means](/guides/what-verified-backup-means-checksums/) covers how to know. If you are leaving iCloud
altogether, the order of the steps matters: see [stopping iCloud without losing
photos](/guides/stop-paying-for-icloud-without-losing-photos/).

To be straight about the other side: a backup on a drive is only as current as the last time you
plugged it in. Sync is up to date by the minute. That is the trade, and why a reminder to back up
is worth setting.

## Where Gallerya fits

Gallerya makes the independent kind of copy. A backup never changes your photo library: it only
reads it, and copies what is new onto a USB-C drive you own. Deleting a photo from your phone
leaves the drive's copy where it is, and the photo stays in the app's Archive tab. Removing
something from the drive is a separate action, in a separate place, that leaves your library
alone. Optional reminders, weekly, fortnightly or monthly, nudge you when it has been a while.

{% include app-link.html ct="blog_sync" %}

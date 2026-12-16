---
title: "The 3-2-1 backup rule, for the photos on your phone"
seo_title: "The 3-2-1 backup rule for iPhone photos · Gallerya"
description: >-
  Three copies, two kinds of storage, one somewhere else: what the 3-2-1 rule means for iPhone photos, why one drive is one copy, and setups that meet it.
summary: >-
  The standard rule in backups fits in one line: three copies, on two kinds of storage, with one
  somewhere else. Here is what it means when the library lives on a phone.
last_modified_at: 2026-12-16
keywords: [3-2-1 backup rule, 3-2-1 backup iPhone photos, how many backups of photos, off-site backup photos, one drive is one copy]
tint: jade
kicker: Backup basics
---

## The rule

- **3 copies** of everything you care about.
- **2 kinds of storage**, so one failure of one kind does not take everything.
- **1 copy somewhere else**, so one fire, flood, burglary or lost bag does not either.

It has outlasted the technology it was written for, because it is not about technology. It is about how many separate things have to go wrong at once
before you lose a photo.

## Counting copies honestly

The rule is easy to meet on paper by counting things that are not copies:

- **Your phone is one copy.** It counts, until you delete from it to free up space. Then it does
  not.
- **iCloud Photos is the same library, kept in step.** It does keep your photos somewhere else,
  which is worth something, but a deletion on the phone reaches it too. ([Sync is not a
  backup](/blog/sync-is-not-a-backup/) explains why.)
- **One drive is one copy.** However good the drive, however verified the files on it. If it is
  dropped, lost or fails, that copy is gone.
- **Two folders on one drive are one copy.** The drive is the thing that fails.

The common trap is the order of events. You back up to a drive, then delete from the phone to make
room. You now have one copy, on one drive, at home. You started at two and went down to one
without noticing.

## Setups that meet it

**Phone, a drive at home, and a drive somewhere else.** The second drive lives at work, with
family, or anywhere that is not your home. Refresh the one away now and then, for example by
copying the backup folder across on a computer, so it is never too old. Nothing to pay monthly.
The cost is remembering to do it.

**Phone, a drive at home, and a cloud plan.** The cloud is the somewhere else. It can be a smaller
plan than you would need for everything, kept for the photos you would least like to lose.

**A drive at home and a drive elsewhere, after clearing the phone.** If you free up space, the
phone stops being a copy for what you deleted, so the two drives are the two copies. That is two,
not three. Fine for many people; just know which it is.

If you have a computer, a second drive is quick to make from the first: a backup made of plain
files in folders can be copied onto another drive like any other folder, and the copy is just as
readable.

## Two kinds of storage, in practice

For a phone library, the two kinds are usually the phone and a drive, or a drive and a cloud. Two
identical flash drives from the same batch, bought the same day, are better than one, but they
share a weakness. Where you can, make the second copy a different type: an SSD and a flash drive,
or a drive and a cloud.

## Keep checking

A copy you have not looked at in three years is a copy you hope is there. Plug each drive in now
and then, let new photos copy across, and re-check the files against their checksums. [What
"verified" means](/guides/what-verified-backup-means-checksums/) covers why that is the check that
counts. A drive that starts failing checks should be replaced while the other copies are still
good.

## Where Gallerya fits

Gallerya makes one of the copies: your photos, on a USB-C drive you own, as originals, every file
hashed with SHA-256 as it is written, and re-verifiable whenever you like. One drive is still one
copy. The drive holds ordinary dated folders, so copying the
Gallerya folder onto a second drive on a computer gives you another full, readable copy. Before
Cleanup deletes anything from your phone, it checks the drive's copy first by default, so the step
that takes you from two copies to one is at least a step onto a copy that is known to be good.

{% include app-link.html ct="blog_321" %}

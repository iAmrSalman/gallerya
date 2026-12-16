---
layout: default
layout_kind: prose
title: Support
seo_title: "Gallerya support: drives, backups, Cleanup, restore, Memories"
description: >-
  Help with Gallerya: choosing a USB-C drive, several drives, Cleanup, putting photos back with
  Restore to Photos, Memories, and restoring purchases.
last_modified_at: 2026-12-16
# The common questions live here, not in the page body, so the page and its FAQPage markup are
# built from one list and cannot disagree. Answers are Markdown.
faq:
  - q: The app says my drive is not connected.
    a: >-
      iOS only reports a drive while it is mounted. Unplug and replug it, then pull down on the
      Backup screen to refresh. Nothing is lost: Gallerya finds the existing archive and carries on.
  - q: Which drives work?
    a: >-
      Any drive the Files app can write to: a USB-C flash drive, an SSD, or a card reader, formatted
      APFS, Mac OS Extended, exFAT or FAT32. NTFS, the usual Windows format, does not work, because
      iOS cannot write to it. FAT32 cannot hold a file over 4 GB, such as a long 4K video, so exFAT
      or APFS is better. More in [which drive works with an iPhone](/guides/iphone-external-drive-format-and-power/).
  - q: Can I use a folder on my iPhone instead of a drive?
    a: >-
      You can, and Gallerya will warn you that it is not a backup. A copy on the same device
      disappears with the device.
  - q: Does it re-encode my photos?
    a: >-
      No. It copies the original resource bytes: full-resolution HEIC, JPEG and RAW,
      original-quality video, Live Photo pairs, and both edited and unedited versions.
  - q: Is my archive readable without the app?
    a: >-
      Yes. It is ordinary folders and files on your drive, organised by date, with a plain-text
      catalog. Any computer can read it.
  - q: Backing up stopped part-way through.
    a: >-
      A backup copies while Gallerya is open. If you switch to another app, Gallerya finishes the
      item it was copying, pauses there, and sends a reminder. Coming back carries on from where it
      stopped, and nothing half-copied is left on the drive.
  - q: What does Cleanup delete?
    a: >-
      Only what you select, and only after you confirm. Deleting from Photos frees space on your
      phone and leaves the archive untouched. Removing from the archive frees space on the drive and
      leaves your photo library untouched. Every item carries a badge saying whether the archive
      already holds it.
  - q: I bought a bigger drive. How do I move to it?
    a: >-
      Either copy the Gallerya folder onto the new drive on a Mac, unplug the old drive, and choose
      the new one with **Change** on the Backup screen: Gallerya recognises its archive and carries
      on with nothing copied again. Or choose the new drive and tap **Use This Drive Instead** (with
      the full version both drives are kept, and you can forget the old one from its screen): the
      new one is backed up from your photo library like a first backup. Moving is free either way,
      and nothing on the old drive is deleted. If Cleanup has deleted photos from your phone, copy
      the folder across, because only the old drive still has those.
  - q: Why does a second drive ask me to pay?
    a: >-
      Keeping more than one drive at once, one at home and one somewhere else, say, is part of the
      full version, a one-time purchase. The free version keeps one drive, and moving to a new drive
      in place of the old one stays free. If you already had several drives before, you keep them
      all; only adding another asks.
  - q: Cleanup says a drive isn't connected.
    a: >-
      With **Verify first** on, Cleanup re-checks a photo's copy on the drive before deleting it
      from your phone, and it can only do that with the drive plugged in. The message names the
      drive that holds the copy: plug it in and try again. If you keep two copies before deleting,
      items on only one drive are marked and need DELETE typed.
  - q: I have two drives with the same name.
    a: >-
      Gallerya tells them apart by what the drive list shows beside each, "(connected)" or "(last
      seen 3 Nov)", but giving each its own name is clearer: tap the drive in the Drives list and
      choose **Rename**. The name is written to the drive, so every device sees it.
  - q: Can Gallerya copy from one drive to the other?
    a: >-
      Not yet. Each drive is backed up from your photo library. Photos that are now only on one
      drive, because Cleanup deleted them from your phone after that drive had them, are listed, so
      you know which drive to keep safe.
  - q: How do I put everything back on a new iPhone?
    a: >-
      Backup › Settings › **Restore to Photos** puts the whole archive, or one year of it, back
      into Photos. Before anything is copied it shows how many items, how much space, and what is
      already in Photos, and nothing already there is added twice. It needs Full Access to Photos.
      If iCloud Photos is on, everything restored uploads to iCloud and counts against your iCloud
      storage. Keep the app open while it works, as for a backup.
  - q: Where do Memories come from, and can I turn the photo names off?
    a: >-
      Memories are worked out on your iPhone from when and where your photos were taken, and
      places are named from a list of cities built into the app, so no location is sent anywhere.
      Days can also be named after what their photos show, such as "Beach day", by Apple's image
      recognition running on the phone; nothing about people is ever named. Turn that off in
      Settings › Memories › **Name days from photos**, which also deletes what it worked out. More on
      the [Memories page](/memories/).
  - q: I paid for the full version and it is asking again.
    a: >-
      Open Settings inside the app and tap **Restore Purchases**. The full version is a one-time
      purchase tied to your Apple Account.
---

# Support

## What Gallerya is

Gallerya backs up the new photos and videos in your Photos library onto a USB-C drive you plug into
your iPhone or iPad. No iCloud, no subscription for storage, no account. The drive is the archive;
the app is a window onto it.

## Getting started

1. Plug a USB-C drive into your iPhone or iPad.
2. Open Gallerya and tap **Choose Backup Drive**, then pick a folder on the drive. Gallerya creates
   a single folder inside it and never touches anything else.
3. Grant access to your photo library when asked.
4. Tap **Back Up Now**.

The first run copies everything new. Every run after that copies only what the drive does not
already have.

## Common questions

<div class="faq">
{%- for item in page.faq %}
<h3>{{ item.q }}</h3>
{{ item.a | markdownify }}
{%- endfor %}
</div>

## Guides

Longer answers, written to be useful whether or not you use Gallerya:

- [How to back up iPhone photos to a USB-C drive, without a computer](/guides/back-up-iphone-photos-to-usb-c-drive-without-computer/)
- [How to stop paying for iCloud without losing your photos](/guides/stop-paying-for-icloud-without-losing-photos/)
- [Which drive works with an iPhone: formats, power and disconnects](/guides/iphone-external-drive-format-and-power/)
- [What a "verified" backup means: checksums in plain words](/guides/what-verified-backup-means-checksums/)

## Still stuck?

Email **iamrsalman@gmail.com** with your device model, iOS version, and what you were doing. If it
is a backup problem, the Backup History screen inside the app shows what happened on each run.

## Privacy

Gallerya collects nothing. See the [privacy policy](/privacy/).

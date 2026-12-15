---
layout: default
layout_kind: prose
title: Support
seo_title: "Gallerya support: USB-C drives, backups, Cleanup, purchases"
description: >-
  Help with Gallerya: choosing a USB-C drive, what gets backed up, verifying an archive, using
  Cleanup safely, and restoring purchases.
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
      A backup only copies while Gallerya is open. If you switch to another app, iOS suspends the
      copying. You will get a reminder, and the next run picks up exactly where it stopped.
  - q: What does Cleanup delete?
    a: >-
      Only what you select, and only after you confirm. Deleting from Photos frees space on your
      phone and leaves the archive untouched. Removing from the archive frees space on the drive and
      leaves your photo library untouched. Every item carries a badge saying whether the archive
      already holds it.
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

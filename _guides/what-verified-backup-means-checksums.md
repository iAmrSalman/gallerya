---
title: "What a \"verified\" backup means: checksums in plain words"
seo_title: "Verified backups: SHA-256 checksums explained · Gallerya"
description: >-
  A finished copy is not always a correct one. What a SHA-256 checksum is, what verifying a photo backup proves, and how to check one on a Mac or PC.
summary: >-
  "Copied" means the computer did not report an error. "Verified" means somebody checked that the
  bytes on the drive are the bytes that were meant to be there. For photos you may delete from
  your phone, the difference is the whole point.
date: 2026-12-16
last_modified_at: 2026-12-16
order: 4
keywords: [verified backup, checksum, SHA-256, how to check a backup is complete, verify photo backup, shasum, certutil]
tint: jade
kicker: Verification
---

## Copied is not the same as correct

Most copies are fine. The ones that are not rarely announce it. A cable that drops out for a
moment, a cheap flash drive with failing memory cells, a drive that is quietly smaller than it
claims, a phone that runs out of battery in the middle of a large video: each can leave a file
that has the right name and roughly the right size and does not open, or opens with a grey band
across it.

You find out when you go looking for that photo, which is usually years later, and usually after
the phone's copy is gone.

## A checksum is a fingerprint of the file

A checksum is a short value worked out from every byte of a file. A common one is **SHA-256**, which produces 64 characters, like this:

```
9f86d081884c7d659a2feaa0c55ad015a3bf4f1b2b0b822cd15d6c15b0f00a08
```

Three properties make it useful:

- **The same bytes always give the same value.** On any computer, with any program, today or in
  twenty years.
- **Change one bit and the value changes completely.** Not slightly: completely. There is no
  "nearly the same" checksum that hides a small fault.
- **Two different files do not share one in practice.** Nobody has ever found two different files
  with the same SHA-256. For checking photos, a match means the file is the file.

So if you record a photo's checksum when you copy it, you can prove later, without the original,
that the copy is still exactly what was copied.

## Three levels of "it worked"

Backups mean different things by "done":

1. **Copied.** The operating system did not report an error. This is what most copying gives you.
2. **Size-checked.** The file on the drive is as long as the original. That catches a copy cut
   short, but not a file that is the right length with the wrong bytes in it.
3. **Hashed.** A checksum was recorded from the bytes as they were written, and can be compared
   with the file later. This is what "verified" should mean.

Then there is checking again. A checksum recorded on the day of the backup proves the copy was
right then. Re-reading the drive and comparing every file with its recorded checksum proves it is
still right now, which is what you want to know before deleting anything from your phone, and
once in a while after that. Flash memory and disks do fail, slowly and quietly, and re-reading is
how you notice.

## Check a file yourself

You do not need special software. Every Mac and PC can compute a SHA-256.

**On a Mac**, in Terminal:

```
shasum -a 256 /Volumes/YOUR_DRIVE/path/to/IMG_4821.HEIC
```

**On Windows**, in PowerShell:

```
Get-FileHash D:\path\to\IMG_4821.HEIC -Algorithm SHA256
```

or in Command Prompt:

```
certutil -hashfile D:\path\to\IMG_4821.HEIC SHA256
```

Run it on the original and on the copy. If the two values match, the copy is exact. If you have a
list of checksums from when the backup was made, check against the list instead, and you need
neither the phone nor the original.

## What verification does not do

To be straight about it:

- **It does not make a second copy.** A verified file on one drive is still one copy. If the drive
  is lost, verification tells you nothing. See [the 3-2-1 rule, for a
  phone](/blog/3-2-1-backup-rule-for-iphone-photos/).
- **It does not repair anything.** It tells you a file is wrong; the fix is a good copy from
  somewhere else, which is another reason for a second one.
- **It checks the copy against what was copied.** If a photo was already damaged on the phone, the
  backup is a faithful copy of a damaged photo.

## Where Gallerya fits

Gallerya records each file's SHA-256 from the bytes as they stream to the drive, checks the file's
size afterwards, and adds nothing to its catalog until that check passes. The catalog is a plain-text file on the drive, so
the checksums travel with the photos. Verify Archive, in the app's settings, re-reads every file
and compares it with the catalog; it reports as it goes and can be stopped and resumed. Before
Cleanup deletes anything from your phone it re-reads the copies of what you selected, by default,
and a single mismatch cancels the whole deletion.

The same check runs on a Mac without the app, from the drive's own catalog:

```
cd /Volumes/YOUR_DRIVE/Gallerya
jq -r 'select(.type=="asset") | .files[] | "\(.sha256)  \(.path)"' \
  .localcloud/catalog.ndjson | shasum -a 256 -c - | grep -v ': OK$'
```

Silence means everything matched. ([`jq`](https://jqlang.org/) is a small free tool; `shasum`
comes with macOS.)

{% include app-link.html ct="guides_verified" %}

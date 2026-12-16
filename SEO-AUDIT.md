# SEO audit: getgallerya.com

16 December 2026. Done from this repository and the live site (fetched the same day). Ahrefs,
Similarweb and Search Console were not available, so there are **no measured rankings, volumes or
backlink counts** here; demand comes from the autocomplete and view-count research in LocalCloud's
`docs/marketing/research/market.md` §4 and `docs/marketing/PLAN.md` §7. This file is excluded from
the build (`_config.yml` → `exclude`).

## Summary

The technical base was sound: HTTPS, one canonical host (www and http both 301 to
`https://getgallerya.com/`), canonical tags, a generated sitemap, a clean robots.txt, Open Graph
and X cards, image dimensions set, the film loading lazily. Its strength is honest, specific copy.
What held it back was size and targeting: **three indexable pages**, none of which answered a
question anyone searches for, titles that carried the slogan but not the search terms, structured
data on the home page only, and one broken link on the support page. The fixes on branch
`seo-and-guides` address all of that; the remaining work is the owner's (Search Console, links
from elsewhere) and time.

**Top 5 findings**

1. **Nothing to rank for the searched phrases.** The site had 3 pages; every phrase in PLAN.md §7
   is a how-to question (*back up iPhone photos to external drive without computer*, *stop paying
   for iCloud*, *what happens if I stop paying for iCloud*). Fixed: 4 guides and 3 blog posts, one
   per phrase cluster.
2. **Titles carried the brand line, not the keywords.** Home was "Gallerya — Your photos, on a
   drive you own". Fixed: "Gallerya: back up iPhone photos to a USB-C drive, no iCloud", and a
   keyword-led `<title>` on every page, all ≤ 62 characters.
3. **Search Console is not verified for this domain.** The meta token in `_config.yml` was issued
   for the old `iamrsalman.github.io/gallerya` property. Without a property there is no index
   coverage, no query data, and no way to submit the sitemap. **Owner action**, below.
4. **Structured data on one page, and incomplete there.** Only the home page had JSON-LD, with no
   App Store link, one price of four, and "iOS 26" as the OS. Fixed: a `@graph` on every page
   (WebSite, Organization, BreadcrumbList; MobileApplication with all prices on the home page;
   Article/BlogPosting on articles; FAQPage on support).
5. **A broken internal link, and a 404 with no way back.** Support linked `privacy.md`, which is
   a 404 on the live site, and the 404 page was GitHub's. Fixed: `/privacy/`, and a custom 404
   (noindex) linking every section.

## Keyword opportunities

Difficulty is a judgement from who holds the results (Apple Support, drive makers, large tech
sites, YouTube), not a tool score. "Ranking" is not measured: there is no Search Console data yet.

| Keyword | Est. difficulty | Opportunity | Intent | Target page |
|---|---|---|---|---|
| back up iPhone photos to external drive without computer | Moderate | High | Informational | /guides/back-up-iphone-photos-to-usb-c-drive-without-computer/ |
| transfer photos from iPhone to flash drive without computer | Moderate | High | Informational | same guide |
| what happens if I stop paying for iCloud (photos) | Moderate | High | Informational | /guides/stop-paying-for-icloud-without-losing-photos/ |
| stop paying for iCloud storage | Moderate | High | Informational / commercial | same guide |
| backup photos without iCloud | Hard | High | Informational | same guide, plus home |
| Optimize iPhone Storage originals in iCloud | Easy | High | Informational | same guide |
| exFAT vs APFS iPhone | Easy | High | Informational | /guides/iphone-external-drive-format-and-power/ |
| iPhone external drive keeps disconnecting | Easy | High | Informational | same guide |
| does iPhone 15 support external SSD | Moderate | Medium | Informational | same guide |
| FAT32 4GB limit video | Moderate | Medium | Informational | same guide |
| backup iPhone photos to SSD | Moderate | Medium | Informational | USB-C guide |
| USB-C flash drive iPhone photos | Hard | Medium | Commercial | USB-C guide (a drive guide with affiliate links is PLAN.md D6) |
| iCloud alternative for photos | Hard | Medium | Commercial | home, iCloud guide |
| is iCloud a backup / sync is not backup | Easy | Medium | Informational | /blog/sync-is-not-a-backup/ |
| iCloud Photos deleted from all devices | Moderate | Medium | Informational | same post |
| 3-2-1 backup rule photos | Moderate | Medium | Informational | /blog/3-2-1-backup-rule-for-iphone-photos/ |
| verify backup checksum SHA-256 | Easy | Medium | Informational | /guides/what-verified-backup-means-checksums/ |
| photo backup app no account / offline | Easy | Medium | Commercial | home, /blog/local-photo-backup-and-privacy/ |
| App Store "Data Not Collected" meaning | Easy | Low | Informational | privacy post |
| iPhone storage full but I have iCloud | Hard | Medium | Informational | not yet written (next guide) |
| free up iPhone storage without deleting photos | Hard | Medium | Informational | not yet written (next guide) |
| USB photo backup iPhone app | Moderate | High | Transactional | home page |

## On-page issues found

| Page | Issue | Severity | Fix | Status |
|---|---|---|---|---|
| All | Only 3 indexable pages; no content for any searched question | Critical | Guides and blog | **Fixed** |
| /support/ | `privacy.md` link returns 404 on the live site | High | Link `/privacy/` | **Fixed** |
| / | Title has no search terms | High | Keyword title via `seo_title` | **Fixed** |
| /privacy/, /support/ | Titles "Privacy Policy · Gallerya", "Support · Gallerya" | Medium | Descriptive titles | **Fixed** |
| /privacy/ | Description said "no network access", which contradicts the policy's own three exceptions | Medium | Rewritten | **Fixed** |
| / | Site description lacked "no computer" and "iPhone" | Medium | Rewritten, 156 characters | **Fixed** |
| / | Cleanup priced "$0.99 a month" only; the listing also offers $7.99 a year | Medium | Both prices | **Fixed** |
| / | "Freeing space never means losing a photo" is the absolutism the voice rules forbid | Medium | "You see which items the drive already holds before you delete anything." | **Fixed** |
| All | Internal linking: nav and footer reached only Support and Privacy | Medium | Guides and Blog in nav and footer; guide cards on home; guide links on support; "more" links at the foot of every article | **Fixed** |
| / | H1 is the slogan ("Your photos, on a drive you own.") with no keyword | Low | Left as is: the label above it says "USB-C backup for iPhone and iPad", the title now carries the keywords, and the slogan is the brand. Owner's call. | Not changed |
| / | Images: both shots have descriptive alt text, width/height, lazy loading | — | — | Pass |
| /assets/ | `og.png` is 652 KB; `icon-512.png` 225 KB | Low | Could be a ~100 KB JPEG / a smaller PNG. Not changed: share cards are fetched by crawlers, not visitors. | Not changed |
| /assets/ | `shots/ready.jpg`, `shots/viewer.jpg` are not used by any page | Low | Harmless; delete or use | Not changed |

## Technical checklist

| Check | Status | Details |
|---|---|---|
| HTTPS, one host | Pass | www → apex and http → https, both 301 |
| Canonical tags | Pass | Every page, absolute |
| robots.txt | Pass | Allows all, points at the sitemap |
| XML sitemap | Pass (fixed) | Now includes guides and posts; `lastmod` from each page's `last_modified_at` instead of the build time on every URL (Google ignores lastmod that is always "now"); dropped `changefreq`/`priority`, which Google ignores |
| noindex where intended | Pass | /ph/ (expired offer) and the 404 are noindex and out of the sitemap |
| Structured data | Pass (fixed) | See finding 4. Note: Google shows Software App rich results only with ratings, and the app has 0 US ratings (7 Dec); the markup is still read. FAQ rich results are limited to government and health sites since 2023, so the FAQPage is for understanding, not a snippet. |
| Open Graph / X cards | Pass (fixed) | `og:type` is `article` on articles, with published/modified times; `twitter:site` @GetGallerya added |
| RSS | Pass (new) | `/feed.xml`, RSS 2.0, linked from the head and footer |
| Custom 404 | Pass (new) | `/404.html`, noindex |
| Search Console | **Fail** | Not verified for getgallerya.com. Owner action |
| Mobile | Pass | Viewport set, responsive layout; nav now has five links, so it tightens below 430 px and drops Privacy (still in the footer) below 360 px |
| Core Web Vitals (by inspection) | Pass | LCP is text and CSS in the hero; images have dimensions (no CLS); the 10.8 MB film is `preload="metadata"`; CSS 30 KB, JS small and deferred |
| hreflang | n/a | English only. The app is in 5 languages; localized guides are a later option |

## Competitors (by inspection, 16 Dec)

| Dimension | getgallerya.com (after) | PhotoSync | Ente | Sandisk |
|---|---|---|---|---|
| How-to content on the target phrases | 7 articles | None by title; a support knowledge base | None found | Two "solutions" pages (Back Up iPhone to USB, External Storage for iPhone) |
| Structured data | Full @graph | Not seen | Organization + MobileApplication with AggregateRating | Unknown |
| Domain strength | New, few links | Established | Established | Very strong |
| Winner | Topic depth | Brand | Ratings in markup | Authority |

The gap is real: the people who own "back up iPhone photos to a USB drive" in search are Apple
Support, drive makers and YouTube, and none of them explains Optimize iPhone Storage, formats and
power, and verification in one place without selling a drive.

## What changed on `seo-and-guides`

- `_config.yml`: new description, author, X handle, App Store URL, the `guides` collection, defaults
  for guides and posts, `SEO-AUDIT.md` excluded, and a corrected Search Console comment.
- `_layouts/default.html`: `seo_title`, article Open Graph tags, `twitter:site`, RSS link, the
  JSON-LD include, Guides and Blog in nav and footer, and `guides`/`blog` tokens (with an
  optional `_suffix`) in the `ct` whitelist.
- `_includes/structured-data.html`, `_includes/app-link.html`, `_layouts/article.html`: new.
- `sitemap.xml`, `feed.xml`, `404.html`, `guides/index.html`, `blog/index.html`: new or rewritten.
- `_guides/` (4) and `_posts/` (3): the articles. Each ends with a short Gallerya note and an App
  Store link with its own token: `guides_icloud`, `guides_usb_c`, `guides_drives`,
  `guides_verified`, `blog_sync`, `blog_321`, `blog_privacy`.
- `index.html`: keyword title, guide cards, Cleanup's yearly price, one sentence replaced.
- `support/index.md`: FAQ in front matter (rendered and marked up from one list), a drives
  question, links to the guides, the privacy link fixed.
- `privacy/index.md`: title and description.

## Action plan

**Owner, this week**

1. **Search Console.** Add a *Domain* property for `getgallerya.com`, verify it with the DNS TXT
   record at the registrar, then submit `https://getgallerya.com/sitemap.xml`. Once verified, the
   old meta token in `_config.yml` can go. (15 minutes, plus DNS propagation.)
2. **Publish the branch** when you are happy with it, then use URL Inspection → Request indexing
   for `/guides/` and the four guides.
3. **Set the blog dates** to the day you publish (they are 16 December 2026 now); Jekyll does not
   build future-dated posts.
4. **Link to the guides from where people already are**: the YouTube tutorial's description, the
   pinned comment, and answers in r/iphone or Apple Support Communities where a guide answers the
   question. Links from elsewhere are what a new domain lacks most.

**Next quarter**

- Two more guides for the remaining clusters: *iPhone storage full but I have iCloud*, and
  *free up iPhone storage without deleting photos*. (Half a day each.)
- A drive guide with named USB-C drives (PLAN.md D6), with the Amazon disclosure. (A day.)
- A `VideoObject` for the film, once its upload date is settled, and a transcript page.
- Per-article share images instead of the site-wide `og.png`.
- Ask for ratings: they are what unlocks the app's rich result.

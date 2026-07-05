# FishyTales Storybooks - Migration Guide

Moving fishytalesstorybooks.com.au from Square Online (paid) to GitHub Pages (free).
The only ongoing cost after this migration is the domain name renewal, roughly $15-30 per year.

## What's in this folder

The `fishytales-site` folder is the complete rebuilt website: home page, shop page, 15 product pages, stylesheet, plus helper files (`images-manifest.csv`, `download-images.ps1`, `CNAME`).

## Step 0 - Before anything else (important)

1. Confirm with Cinz that she is happy to proceed and keep her Square Online account active until the very last step. Nothing gets cancelled until the new site is live and tested.
2. Find out where the domain fishytalesstorybooks.com.au is registered. Log in to her Square account, go to Settings > Domains. If the domain was purchased through Square/Weebly, it must be transferred to an independent registrar (for example VentraIP or Crazy Domains, both Australian) before the Square subscription is cancelled, or she risks losing the domain. Domain transfers for .com.au are free at most registrars and take a few days. If the domain was bought elsewhere (e.g. GoDaddy, Netregistry), no transfer is needed - she just keeps paying that registrar's renewal.

## Step 1 - Download her images

The rebuilt pages point at local files in `images/`. The originals are still on Square's CDN and will disappear when the plan is cancelled, so grab them now:

1. Open the `fishytales-site` folder.
2. Right-click `download-images.ps1` and choose "Run with PowerShell".
3. It downloads all 47 images listed in `images-manifest.csv` into `images/`. Check there are no red FAIL lines.
4. Even better: ask Cinz for her original artwork files (full resolution) and replace any low-quality versions over time.

Then open `index.html` in your browser - the whole site should now work locally.

## Step 2 - Put it on GitHub

1. Log in to github.com and create a new repository called `fishytales-site` (public).
2. Easiest upload method: on the repo page choose "uploading an existing file" and drag the entire contents of the `fishytales-site` folder in (GitHub's web uploader keeps the folder structure if you drag folders in Chrome/Edge). Commit.
3. Go to the repo's Settings > Pages. Under "Build and deployment", set Source to "Deploy from a branch", branch `main`, folder `/ (root)`. Save.
4. After a minute or two the site is live at `https://YOUR-USERNAME.github.io/fishytales-site/`. Test it.

## Step 3 - Connect the domain

1. In the repo Settings > Pages, enter `www.fishytalesstorybooks.com.au` as the custom domain (the included `CNAME` file already matches this).
2. At the domain registrar, edit DNS records:
   - CNAME record: host `www` pointing to `YOUR-USERNAME.github.io`
   - Four A records for the bare domain (@) pointing to GitHub Pages' IPs: `185.199.108.153`, `185.199.109.153`, `185.199.110.153`, `185.199.111.153`
   (Check these IPs are still current at https://docs.github.com/en/pages/configuring-a-custom-domain-for-your-github-pages-site/managing-a-custom-domain-for-your-github-pages-site)
3. Back in GitHub Pages settings, tick "Enforce HTTPS" once the domain verifies (can take up to 24 hours).

## Step 4 - Set up selling with Square payment links (free)

Square Online (the website) costs money; Square payment links do not - they use the same free Square account she already takes face-to-face payments with, and the same card fees apply per sale only.

1. In the Square Dashboard (squareup.com) or the Square app: Payment Links (also reachable via Items > Payment Links) > Create link > Sell an item. Create one link per product (9 books/journals at $20, 6 card types at $3). She can set postage as a fixed add-on or build it into the price.
2. Copy each link. In each file in the `product/` folder there is a line marked `TODO: replace # with this product's Square payment link`. Replace the `#` in `href="#"` with the payment link. Fifteen small edits, doable straight in the GitHub web editor (open file > pencil icon > commit).
3. Until the links are added, the "Buy now" buttons do nothing but "Order by email" works as a fallback.

## Step 5 - Test, then cancel

1. Check every page at the new address: all images load, buy buttons open Square checkout, email links work, looks right on a phone.
2. Known placeholders to fix: the five card-category pages (Easter, Christmas, Still Life, Portraits, Book Illustrations) currently reuse photos from the general card gallery because the originals could not be captured - swap in Cinz's correct photos for each category.
3. Only when everything works: cancel the Square Online subscription (Square Dashboard > Settings > Pricing & Subscriptions). Keep the free Square payments account - that stays for face-to-face sales and the payment links.

## Ongoing

- Cost: domain renewal only. Hosting is free on GitHub Pages (public repos, soft limits of 1 GB site / 100 GB monthly bandwidth - this site is nowhere near them).
- Updates: edit the HTML files in the GitHub web editor; the site republishes automatically in about a minute. Adding a new book means copying an existing product file, changing the text/images/link, and adding a card to `shop.html` and `index.html` - or ask Claude to do it.
- When Cinz is ready to self-edit, options are the GitHub web editor (simplest) or adding a free CMS like Decap CMS later.
- The newsletter signup and reCAPTCHA-protected contact form from the old site were replaced with direct email links (static hosting cannot process forms). A free option later: Formspree (formspree.io) for a real contact form.

## What was improved over the original

- Faster loading (no Square Online scripts), mobile-responsive layout, lazy-loaded images, proper alt text on all images for accessibility and SEO, and the empty "Story Books" page was folded into the shop page.

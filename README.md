# UnitUp redesign concept

An owner-first redesign concept for [unitup.my](https://unitup.my), the site of UnitUp Property Solutions Sdn. Bhd. (they rent units from owners, prepare them and sublet the rooms).

**Live:** https://unitup-concept.bobwork-ai.workers.dev

> This is a concept, not UnitUp's official site. The page says so in a strip pinned to the top, sends a `noindex` header, and its form doesn't send anything. Photos and the logo load from unitup.my; the copy is based on UnitUp's own FAQ.

## What's in it

One page, [`index.html`](index.html), plain HTML and CSS with a little JavaScript, no build step:

- Hero with the actual deal ("Rent your unit to us. We run the rooms.") and a key tag reading *Your tenant: UnitUp* on a real finished room.
- Owners' four main questions answered up front (tenant, rent, who pays for work, which units).
- Real finished rooms and a drag-to-compare before/after slider.
- Five-step process, a short assessment form with visible labels, a band for tenants, and a mobile action bar.
- Palette from UnitUp's logo and rooms (navy `#0E3354`, teal `#0B7564`, sage `#DCE6DF`, oak `#C99D6B`, charcoal `#1E2326`); type is Archivo.

Two gaps are marked **Content needed** on the page: the areas UnitUp covers, and an office address.

## Preview locally

```bash
python3 -m http.server 8821 --directory .
```

Then open http://localhost:8821. Opening the file directly works too, but needs a network connection for the photos and font.

## Deploy

```bash
./deploy.sh
```

Publishes `index.html` (and nothing else) as the Cloudflare Worker `unitup-concept` with static assets. It builds in a fresh temp folder with its own `wrangler.jsonc`, keeps preview URLs off, and adds the `noindex` header. It needs the Cloudflare API token at `~/keys/cloudflare.token`.

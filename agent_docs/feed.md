# Portal feeds (OLX / ZAP / VivaReal, Chaves na Mão, Imovelweb)

Code map for the three XML feeds. Portal field rules live in the skills — load
`olx-zap-feed` (VrSync), `chaves-na-mao-feed` or `imovelweb-feed` (OpenNavent)
for anything about what a portal accepts.

## Flow

All feeds share the published-only query; each has its own builder and route.

```
src/app/api/feed/olx.xml/route.ts         → getFeedProperties → buildVrSyncFeed      → XML
src/app/api/feed/chavesnamao.xml/route.ts → getFeedProperties → buildChavesNaMaoFeed → XML
src/app/api/feed/imovelweb.xml/route.ts   → getFeedProperties → buildImovelwebFeed   → XML
```

Routes are `force-dynamic`, cached by `s-maxage`.

| File | Role |
| --- | --- |
| `queries.ts` | Reads every `published` property (not `PUBLIC_STATUSES` — sold/rented stay off the portals). Uses `createStaticClient()` so the routes stay cacheable; selects `FEED_RULE_FIELDS` from `features/properties/queries.ts` plus each portal's mappings. |
| `rules.ts` | OLX and Imovelweb rules — the ones the admin enforces: `olxFeedIssues`, `imovelwebFeedIssues`, `publishIssues` (both combined, used by the admin form), `olxExclusionReason` / `imovelwebExclusionReason` (used by the builders) and `portalExclusions` (admin list badges). |
| `limits.ts` | `OLX_LIMITS`, `IMOVELWEB_LIMITS`, `PUBLISH_LIMITS` (the strictest of both — what the admin enforces), the per-type sets and the Imovelweb tour-provider prefixes. |
| `vrsync.ts` | Pure VrSync builder; returns `{ xml, included, excluded }`. |
| `xml.ts` | `escapeXml`, `cdata`, `countInt`, `tag`, shared by the builders. |
| `types.ts` | `FeedProperty`, `FeedFeature`, `FeedBuildResult`, … |

A published property that fails a portal's rules is **omitted from that feed
and logged** (`logWarn`), never emitted invalid. On error a route returns a
plain-text 500 rather than an empty XML, which the portal could read as "zero
listings". Chaves na Mão and Imovelweb also return 500 when **no** listing
qualifies. Admin-side enforcement of the OLX and Imovelweb rules is in
`admin.md`.

Mappings live in the DB, because portals use closed catalogs (migrations
`20260922000000_olx_feed_fields.sql`, `20261202000000_chaves_na_mao_feed_fields.sql`,
`20261202000001_imovelweb_feed_fields.sql`):

| Table | OLX | Chaves na Mão | Imovelweb |
| --- | --- | --- | --- |
| `property_types` | `olx_property_type`, `olx_usage_type` | `cnm_tipo`, `cnm_finalidade` | `imovelweb_type_id/_name`, `imovelweb_subtype_id/_name` |
| `features` | `olx_code` | `cnm_area_comum`, `cnm_area_privativa` | table `feature_imovelweb_codes (feature_id, imovelweb_type_id, characteristic_id)` |
| `cities`, `neighborhoods` | — | — | `imovelweb_location_id` (`idLocalidade`) |

A type with no mapping keeps the property out of that feed (and, for OLX and
Imovelweb, blocks publishing). A feature with no code is just omitted.

## Catalog

The admin only offers rows with `in_catalog = true` in `property_types`, `cities`,
`neighborhoods` and `features`. Those tables are read-only to the app; they change
by SQL. Source and generator (no DB access):

- `supabase/catalog/property-types.json`, `features.json` — curated; `schema.sql` —
  DDL. `scripts/build-portal-catalog.ts` validates every code against the skills'
  catalogs and writes `20261207000000_portal_catalog.sql` and its copy in
  `setup-complete.sql`. Don't edit those by hand.
- A feature needs ≥ 2 portals, per type (`property_type_slugs`); OLX has no
  per-type list, so it counts for every type. `scope` is `unit` or `condo`, so only
  one of `cnm_area_*` is filled. `cnm_tipos` limits it in the Chaves na Mão feed.
- `scripts/build-portal-catalog.ts --locations` writes `locations-*.sql` from the
  Imovelweb `localidades-<uf>.json` files.

## Chaves na Mão

**Own format** (`<Document>/<imoveis>/<imovel>`, 53 Portuguese tags) — not
VrSync. Portal rules live in the `chaves-na-mao-feed` skill.

| File | Role |
| --- | --- |
| `chavesnamao-limits.ts` | Closed `tipo` lists per finalidade, UFs, `CNM_CONDO_TIPOS`, photo/text limits. |
| `chavesnamao-rules.ts` | `cnmExclusionReason` — **feed-only**: the admin panel does not enforce it (the OLX rules it does enforce are stricter; the realistic gap is an unmapped type). |
| `chavesnamao.ts` | Pure XML builder; throws when zero properties qualify, so the route answers 500 instead of an empty `<imoveis>`. |

`cnm_tipo` + `cnm_finalidade` (`RE`/`CO`) map the type;
`cnm_area_comum` / `cnm_area_privativa` hold exact names from the official
lists, which spell items differently. A feature mapped in both goes to
`area_comum` for `CNM_CONDO_TIPOS` and `area_privativa` otherwise.

Adopted defaults (unconfirmed by the portal): `destaque` always 0; IPTU sent
annual; `display_address` Street → street without number/complement,
Neighborhood → `esconder_endereco_imovel=1` and no street/coordinates.

## Imovelweb

**OpenNavent** format (`<OpenNavent>/<Imoveis>/<Imovel>`), with catalog IDs
required. `imovelweb.ts` is the pure builder (same return shape as VrSync). Its
rules live in `rules.ts` and **are** enforced by the admin. The file is a full
snapshot (absent = offline) and the XSD requires at least one `<Imovel>`, so
the route answers 500 when none passes.

Features are a **join table**, not a column, because the characteristic
catalog is per `idTipo`: Apartamento has "Churrasqueira" in Áreas Comuns
(`10048`), Casa only in Área Privativa (`20048`), Terreno has neither. Rule
used: Áreas Comuns when the type has it, else Área Privativa. Type and subtype
names must match the catalog exactly.

Location: `idLocalidade` of the neighborhood, else of the city; only when
neither has an ID does the feed send the text `localidade`
("Bairro,Cidade,Estado,Brasil"), so a missing ID never blocks publishing. The
migration fills IDs by accent-insensitive name match against the catalog (PR
cities + neighborhoods of Curitiba and RMC). Catalog IDs came from the
Imovelweb **sandbox** (skill `data/`, 2026-12-02); fixing one is an `UPDATE`,
not a deploy.

- `codigoImobiliaria` is `IMOVELWEB.agencyCode` in `src/lib/site.ts`.
  `<publicador>` sends only that — any contact field there overrides the
  Imovelweb panel.
- `tipoPublicacao`: `featured` → `DESTACADO`, otherwise `SIMPLE`.
- `mostrarMapa`: `display_address = 'All'` → `EXACTO`, otherwise `APROXIMADO`.
- Condominium and IPTU are characteristics (`CFT6`, `CFT400`); IPTU is sent
  annual (monthly × 12).
- Tours go out only for providers in the catalog; others are omitted.
- Validate a generated file with
  `npx tsx .claude/skills/imovelweb-feed/scripts/validar-feed.ts <file>`.

# Portal feeds (OLX / ZAP / VivaReal and Imovelweb)

Code map for the two XML feeds. Portal field rules live in the skills — load
`olx-zap-feed` for VrSync (OLX/ZAP/VivaReal) and `imovelweb-feed` for
OpenNavent (Imovelweb) for anything about what a portal accepts.

## Flow

Both feeds share the query and the rules module; each has its own builder and
route.

```
src/app/api/feed/olx.xml/route.ts       → getFeedProperties → buildVrSyncFeed    → XML
src/app/api/feed/imovelweb.xml/route.ts → getFeedProperties → buildImovelwebFeed → XML
```

Routes are `force-dynamic`, cached by `s-maxage`.

| File | Role |
| --- | --- |
| `queries.ts` | Reads every `published` property (not `PUBLIC_STATUSES` — sold/rented stay off the portals). Uses `createStaticClient()` so the routes stay cacheable; selects `FEED_RULE_FIELDS` from `features/properties/queries.ts` plus each portal's mappings. |
| `rules.ts` | The **single source** of portal rules: `olxFeedIssues`, `imovelwebFeedIssues`, `publishIssues` (both combined, used by the admin form), `olxExclusionReason` / `imovelwebExclusionReason` (used by the builders) and `portalExclusions` (admin list badges). |
| `limits.ts` | `OLX_LIMITS`, `IMOVELWEB_LIMITS`, `PUBLISH_LIMITS` (the strictest of both — what the admin enforces), the per-type sets and the Imovelweb tour-provider prefixes. |
| `vrsync.ts` | Pure VrSync builder; returns `{ xml, included, excluded }`. |
| `imovelweb.ts` | Pure OpenNavent builder; same return shape. |
| `xml.ts` | `escapeXml`, `cdata`, `tag`, shared by both builders. |
| `types.ts` | `FeedProperty`, `FeedFeature`, `FeedBuildResult`, … |

A published property that fails a portal's rules is **omitted from that feed
and logged** (`logWarn`), never emitted invalid. On error a route returns a
plain-text 500 rather than an empty XML, which the portal could read as "zero
listings". The Imovelweb route also returns 500 when **no** listing passes: its
XSD requires at least one `<Imovel>`, and the file is a full snapshot (absent =
offline). Admin-side enforcement of the same rules is in `admin.md`.

## Mappings (DB)

Portals use closed catalogs, our tables are free-form, so each portal has
mapping columns (migrations `20260922000000_olx_feed_fields.sql` and
`20261202000000_imovelweb_feed_fields.sql`):

| Table | OLX | Imovelweb |
| --- | --- | --- |
| `property_types` | `olx_property_type`, `olx_usage_type` | `imovelweb_type_id/_name`, `imovelweb_subtype_id/_name` (names must match the catalog exactly) |
| `features` | `olx_code` | table `feature_imovelweb_codes (feature_id, imovelweb_type_id, characteristic_id)` |
| `cities`, `neighborhoods` | — | `imovelweb_location_id` (`idLocalidade`) |

A type with no mapping blocks publishing (and is omitted from that feed). A
feature with no code for the property's type is just omitted.

Imovelweb features are a **join table**, not a column, because its
characteristic catalog is per `idTipo`: Apartamento has "Churrasqueira" in
Áreas Comuns (`10048`), Casa only in Área Privativa (`20048`), Terreno has
neither. Rule used: Áreas Comuns when the type has it, else Área Privativa.

Location: `idLocalidade` of the neighborhood, else of the city; only when
neither has an ID does the feed send the text `localidade`
("Bairro,Cidade,Estado,Brasil"), so a missing ID never blocks publishing. The
migration fills IDs by accent-insensitive name match against the catalog (PR
cities + neighborhoods of Curitiba and RMC).

Catalog IDs came from the Imovelweb **sandbox** (skill `data/`, 2026-12-02);
fixing one is an `UPDATE`, not a deploy.

## Imovelweb specifics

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

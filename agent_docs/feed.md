# Portal feeds (OLX / ZAP / VivaReal, Chaves na Mão)

Code map for the VrSync XML feed. Portal field rules, XML structure and error
reports live in the `olx-zap-feed` skill — load it for anything about what the
portal accepts.

## Flow

`src/app/api/feed/olx.xml/route.ts` (`force-dynamic`, cached by `s-maxage`)
→ `queries.ts::getFeedProperties` → `vrsync.ts::buildVrSyncFeed` → XML.

| File | Role |
| --- | --- |
| `queries.ts` | Reads every `published` property (not `PUBLIC_STATUSES` — sold/rented stay off the portal). Uses `createStaticClient()` so the route stays cacheable; selects `FEED_RULE_FIELDS` from `features/properties/queries.ts`. |
| `rules.ts` | `feedIssues` / `feedExclusionReason` — the **single source** of portal rules, shared by the feed, the admin form schema and the admin list badge. |
| `limits.ts` | `FEED_LIMITS` and the per-type sets the rules read. |
| `vrsync.ts` | Pure XML builder; returns `{ xml, included, excluded }`. |
| `types.ts` | `FeedProperty`, `FeedBuildResult`, … |

A published property that fails the rules is **omitted and logged**
(`logWarn`), never emitted invalid. On error the route returns a plain-text 500
rather than an empty XML, which the portal could read as "zero listings".
Admin-side enforcement of the same rules is in `admin.md`.

`xml.ts` holds the escaping helpers (`escapeXml`, `cdata`, `countInt`) shared by
both builders.

## Chaves na Mão

Second feed, **own format** (`<Document>/<imoveis>/<imovel>`, 53 Portuguese
tags) — not VrSync. Portal rules live in the `chaves-na-mao-feed` skill.

`src/app/api/feed/chavesnamao.xml/route.ts` (same caching/500 behaviour as
OLX) → the same `getFeedProperties` → `chavesnamao.ts::buildChavesNaMaoFeed`.

| File | Role |
| --- | --- |
| `chavesnamao-limits.ts` | Closed `tipo` lists per finalidade, UFs, `CNM_CONDO_TIPOS`, photo/text limits. |
| `chavesnamao-rules.ts` | `cnmExclusionReason` — **feed-only**: the admin panel does not enforce it (the OLX rules it does enforce are stricter; the realistic gap is an unmapped type). |
| `chavesnamao.ts` | Pure XML builder; throws when zero properties qualify, so the route answers 500 instead of an empty `<imoveis>`. |

Mapping lives in the DB (migration `20261202000000`):
`property_types.cnm_tipo` + `cnm_finalidade` (`RE`/`CO`), and
`features.cnm_area_comum` / `cnm_area_privativa` (exact names from the official
lists, which spell items differently). A feature mapped in both goes to
`area_comum` for `CNM_CONDO_TIPOS` and `area_privativa` otherwise. An unmapped
type keeps the property out of this feed only.

Adopted defaults (unconfirmed by the portal): `destaque` always 0; IPTU sent
annual; `display_address` Street → street without number/complement,
Neighborhood → `esconder_endereco_imovel=1` and no street/coordinates.

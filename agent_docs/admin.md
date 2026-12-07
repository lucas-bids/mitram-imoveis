# Admin property management

The `/admin` panel: property form, validation, mutations, media. The shared
data model is in `properties.md`; client/RLS boundaries are in `supabase.md`.

## Where the write actually happens

**The create/update write runs client-side.** `PropertyForm.tsx` is a Client
Component that calls `@/lib/supabase/client` and does
`.from("properties").insert(...)` / `.update(...)` directly. There is no server
action wrapping it, so **authorization is enforced by RLS admin policies, not
by a server-action boundary**. Do not assume server-side validation is running:
anything that must be enforced has to exist as an RLS policy or a DB
constraint. The same is true of media writes (`media/mutations.ts`) and
property–feature links (`features/mutations.ts`).

`src/features/admin/properties/actions.ts` (`"use server"`) covers **only**
lifecycle transitions: `movePropertyToTrash`, `restorePropertyFromTrash`,
`deletePropertyPermanently`. These use the RLS-respecting server client and
call `revalidatePath`. `deletePropertyPermanently` removes the property's
storage objects **before** deleting the row — the `property_media` rows cascade
with it, and they are the only record of which files belonged to the property
(new-property uploads live under a provisional folder id, so the folder is not
a reliable key). If reading paths or removing files fails, it aborts and the
property stays in the trash. The bucket name is `PROPERTY_IMAGES_BUCKET`
(`storage.ts`), importable from both server and client code.

`queries.ts` exposes `getPropertyFormLookups(current)` for the form's options (plus
the property's own values, even off-catalog)
and `getPropertyMediaStoragePaths(client, id)` for the permanent delete.

`/admin/imoveis/[id]/duplicar` reuses `PropertyForm` as a create: it clears
`id`, `slug`, `internal_code` and media, forces `status: "draft"`, and trims the
title so the " (Cópia)" suffix fits `PUBLISH_LIMITS.MAX_TITLE`.

## Validation

`src/features/admin/properties/schema.ts` exports `buildPropertySchema(ctx)`,
used for **both create and edit**; `PropertyFormValues` is its inferred type.
`ctx` carries what the rules need beyond the form fields (photo count, selected
features, and the known type / city / neighborhood options);
`PropertyForm.tsx` feeds it through a ref read by the resolver.

- **Catalog only, at every status.** Type, city, neighborhood and features must
  be `in_catalog` (see `feed.md` → "Catalog"), and features must apply to the
  type (`featureIssue`). Off-catalog values on old properties stay live; the next
  save requires replacing them. Feature errors are issued on the path `features`,
  which is not a registered field. DB triggers enforce the same on changed values.
- **CEP**: `address/cep.ts` (ViaCEP) fills the address as the user types, never on
  load. A CEP from another city (`cities.ibge_code`) blocks saving; a CEP that is
  unknown, or ViaCEP being down, does not. This makes the schema **async**.
- **Publishing enforces the portal rules of every feed.** When
  `status === "published"`, `publishIssues` (`src/features/feed/rules.ts`) runs
  the OLX and Imovelweb rules together (one message per field, OLX first): ≥ 5
  photos (error shown on `status`), price > 0, area > 0 (lot area for
  land/farm/industrial), bedrooms and bathrooms for residential types (studio
  ≥ 1 bedroom), and a property type mapped to **both** OLX and Imovelweb.
  Drafts save incomplete. `rules.ts` is the single source: the feeds
  (`olxExclusionReason`, `imovelwebExclusionReason`) and the admin list
  (`portalExclusions`) use the same functions.
- Video must be YouTube; virtual tour must be HTTPS and not a URL shortener —
  checked at every status. The feed omits an invalid link rather than the
  listing.

- `internal_code` and `title` are required; `status` here excludes `trashed`.
- `title` (10–80) and `description` (50–3000) carry the strictest of the
  feeds' length limits **at every status**, so a published property can't drift
  out of a portal. The numbers come from `PUBLISH_LIMITS`
  (`src/features/feed/limits.ts`): title max is Imovelweb's 80, description
  max is OLX's 3000. Properties published before the 80-character limit keep
  their title until edited, and show the "Fora do Imovelweb" badge meanwhile.
  `internal_code` is read-only when `isEdit` — see `properties.md`.
- Address fields (`street`, `number`, `neighborhood_id`, `city_id`, `state`,
  `postal_code`) are required.
- A `superRefine` rejects null `latitude`/`longitude` with "Confirme o endereço
  no mapa" — **the address must be confirmed on the map before saving**.
- Numeric fields use `z.coerce.number()` because they arrive as form strings;
  `bedrooms`, `bathrooms`, `floor`, `building_floors`, `year_built` use
  `optionalNumber` so an empty input becomes `null`, not `0`.
- CEP must have 8 digits (mask optional).

Validation messages are pt-BR and user-facing. Slugs come from
`slug.ts::generateSlug` (NFD-normalized, accent-stripped, hyphenated).

## Form structure

Sections are declared in `components/form/sections.ts` (`FORM_SECTIONS`:
informações, preço, características, endereço, descrição, fotos) and driven by
`useSectionNavigation.ts`. Adding a field means touching the schema, the
section component, and the payload built in `PropertyForm.tsx`.

Address, features and media each own a subdirectory under `components/`. Cities
load per state and neighborhoods per city, on demand (`address/locations.ts`) —
never load the whole catalog. `FeatureSelector` renders once per scope (`unit`,
`condo`) over shared state.

## Media & images

`components/media/mutations.ts` owns storage and DB writes, plus
`MEDIA_CONSTANTS`:

- `MAX_IMAGES: 30`
- `STORAGE_BUCKET: "property-images"`
- `COMPRESSION`: max 1 MB, max 1920px, **JPEG**, web worker

The format is JPEG, not WebP, because the OLX/ZAP/VivaReal feed only accepts
JPG. This costs the public site nothing — Supabase URLs go through Next's
image optimizer, which serves WebP/AVIF regardless. `scripts/backfill-jpeg-images.mjs`
converts the pre-existing WebP objects. The feed's 5-photo minimum is
`PUBLISH_LIMITS.MIN_IMAGES`. `ImageUpload.tsx` warns below it; the schema blocks
publishing below it; and with `lockMinimum` (persisted status is `published`)
deleting a photo is disabled at ≤ 5 — deletes write immediately, so the DB
status, not the form's, decides.

The admin list (`/admin/imoveis`) shows a "Fora do OLX" and/or "Fora do
Imovelweb" badge plus the reason on published properties a feed would drop
(`getAdminProperties` selects `FEED_RULE_FIELDS`, shared with the feed query).

`ImageUpload.tsx` compresses with `browser-image-compression` before upload and
reorders with `@hello-pangea/dnd` (`sort_order`). It takes a **`deferDbWrites`**
prop: on the "new property" screen images are uploaded to storage first and the
`property_media` rows are inserted only after the property row exists and its
id is known. Cover selection goes through `updateCoverImage`.

Deleting media must remove **both** the storage object
(`deleteMediaFromStorage`) and the row (`deleteMediaRecord`) — dropping only
one leaves an orphan.

## Users

`/admin/usuarios` (admin only) lives in `src/features/admin/users/`:

- `roles.ts` — pure role helpers (`canAccessPanel`, `canManageUsers`), shared
  by middleware, login and UI. UX only; RLS is the authority.
- `schema.ts` — zod for create / update / set-password / ids. Password rule:
  8–72 chars, at least one letter and one digit (`PASSWORD_RULE_HINT`); must
  match Supabase's dashboard password requirements.
- `server.ts` (`server-only`) — `getAdminActor()` / `requireAdminPage()`, reads
  (`listUsers`, `getUser`, `getUserEvents`), Auth Admin API wrappers and
  `recordEvent`. The only importer of `createAdminClient`.
- `actions.ts` (`"use server"`) — `createUser`, `updateUser`,
  `setUserPassword`, `deactivateUser`, `reactivateUser`, `deleteUser`. Each
  re-authorizes, validates, writes `profiles` via RPC (admin's own session),
  and audits.

Rules: **no email in any flow.** The admin creates users with a password typed
twice (`email_confirm: true`); the email is only a login identifier. The role
is set by `admin_update_profile` after creation, never from user metadata
(rollback deletes the auth user on failure). Password reset = admin types a new
one; `admin_revoke_sessions` then cuts every existing session instantly (a
self-reset signs the admin out). No forced change on next login. Deactivate =
`deactivated_at` + session cutoff (same write) + Auth ban. Email change is
immediate and sends nothing. The last active admin is protected by the DB
trigger `enforce_last_admin`. Properties are never touched by user deletion.
The audit log never stores passwords.

Editors share every content capability with admins — the property flows above
work unchanged for both, because content policies use `is_staff()`.

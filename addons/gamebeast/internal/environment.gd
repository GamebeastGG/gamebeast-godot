## Environment resolution. One setting: left blank (the default), the SDK resolves development in
## the editor and debug exports and production in release exports; "production", "development" or
## a custom environment's key from the dashboard (e.g. "staging") pins it.
## Aliases are normalized the way the backend does it (the JS SDK's `normalizeEnvironment`):
## "Production" and "production" are the same environment, and "studio" means development.
## Every route takes the alias in the `environment` header; on the v1 routes (markers, cohorts) it
## wins over `isstudio` (sdk-contract 1.4.0), which is still sent for older backends.

const Constants := preload("constants.gd")

const _SYNONYMS := {"studio": "development"}


## The backend's alias slug (`toAliasSlug` in @gamebeast/sdk-contract), plus its synonyms.
static func normalize(input: String) -> String:
	var slug := input.to_lower()
	var spaces := RegEx.create_from_string("\\s+")
	slug = spaces.sub(slug, "-", true)
	var invalid := RegEx.create_from_string("[^a-z0-9-]")
	slug = invalid.sub(slug, "", true)
	var dashes := RegEx.create_from_string("-+")
	slug = dashes.sub(slug, "-", true)
	slug = slug.lstrip("-").rstrip("-")
	return _SYNONYMS.get(slug, slug)


## The environment alias sent to v2 routes in the `environment` header. Blank resolves from the
## runtime ([method runtime_default]); anything else is normalized. Returns "" for a value that
## normalizes to nothing (e.g. "!!"), which [method is_supported] rejects.
static func resolve_alias(environment: String, is_dev_runtime: bool) -> String:
	if environment.strip_edges() == "":
		return runtime_default(is_dev_runtime)
	return normalize(environment)


## The environment used when none is specified: development in the editor and debug exports,
## production in release exports.
static func runtime_default(is_dev_runtime: bool) -> String:
	return Constants.DEVELOPMENT if is_dev_runtime else Constants.PRODUCTION


## True when running in the editor or a debug export, where a blank environment is development.
static func is_dev_runtime() -> bool:
	return OS.has_feature("editor") or OS.is_debug_build()


## The v1 `isstudio` header for an alias, read only by a backend older than sdk-contract 1.4.0:
## production is `false`, anything else `true`. The Unity SDK 0.1.0 sent `false` for development,
## which landed its development markers in production.
static func is_studio(alias: String) -> bool:
	return alias != Constants.PRODUCTION


## Whether the alias can name an environment: anything that normalizes to a non-empty key. The
## backend refuses a key the project lacks or the API key isn't granted.
static func is_supported(alias: String) -> bool:
	return alias != ""

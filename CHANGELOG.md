# Changelog

## [0.15.1](https://github.com/Noooste/garage-ui/compare/v0.15.0...v0.15.1) (2026-12-24)


### Bug Fixes

* **deps:** update vulnerable Go dependencies ([b6b8760](https://github.com/Noooste/garage-ui/commit/b6b876098303d30c60dad281b0c0f9482fe7b278))

## [0.15.0](https://github.com/Noooste/garage-ui/compare/v0.14.0...v0.15.0) (2026-12-06)


### Features

* **config:** add dedicated S3 key support for object browser and update documentation ([7771c37](https://github.com/Noooste/garage-ui/commit/7771c3719682c3e490774e81da3f3841aeec12b9))
* **config:** refine configuration documentation and update default values for clarity ([fd7c9f6](https://github.com/Noooste/garage-ui/commit/fd7c9f688e9bc806b86913c9fc26d8c0957e21d3))
* **healthcheck:** implement health check functionality and update Dockerfile ([3f94184](https://github.com/Noooste/garage-ui/commit/3f941849601e4d33b857189691ad0e57ff54655a))
* **nix:** add Nix flake support for Garage UI and include configuration files ([2c47df2](https://github.com/Noooste/garage-ui/commit/2c47df221cb44ef975932ab37d51c8a2ca399c99))


### Bug Fixes

* **logging:** prevent OOM by avoiding body read on streamed responses and update logging of bytes_out ([b189976](https://github.com/Noooste/garage-ui/commit/b189976dd46b6b19d074dbc6395341f6f9f2eae2))

## [0.14.0](https://github.com/Noooste/garage-ui/compare/v0.13.0...v0.14.0) (2026-10-14)


### Features

* **frontend:** sortable table columns with sensible default order ([#133](https://github.com/Noooste/garage-ui/issues/133)) ([d7cc6cf](https://github.com/Noooste/garage-ui/commit/d7cc6cff6dbf2bda76f7b4c7595bee89be268b47))


### Bug Fixes

* **backend,helm:** stop shipping a shared JWT signing key in docker-compose ([#135](https://github.com/Noooste/garage-ui/issues/135)) ([a2b32a1](https://github.com/Noooste/garage-ui/commit/a2b32a13cf704c804fdff1ec0fb9beb0bf2cdc1e))
* **frontend:** improve dashboard layout with ([#139](https://github.com/Noooste/garage-ui/issues/139)) ([dd67006](https://github.com/Noooste/garage-ui/commit/dd67006523ecceba79467f296019db25bd6274c3))
* **routes:** handle unreadable index.html for SPA fallback to prevent 404 errors ([7da65bc](https://github.com/Noooste/garage-ui/commit/7da65bc105164c1681e6f7485f2a80acdbb3f266))

## [0.13.0](https://github.com/Noooste/garage-ui/compare/v0.12.1...v0.13.0) (2026-09-20)


### Features

* **auth:** enhance logout handling with proper URL redirection and cookie path scoping ([a714fb0](https://github.com/Noooste/garage-ui/commit/a714fb0a13dc5a96e5c6bba68f8c3581dc91089a))
* **backend,helm:** implement RP-initiated logout support with configurable redirect URL for OIDC ([494fac2](https://github.com/Noooste/garage-ui/commit/494fac287fdc3b41bd17c3ae7998ce3899865bc2))
* **backend:** configurable base path for subpath deployments ([#114](https://github.com/Noooste/garage-ui/issues/114)) ([d525eac](https://github.com/Noooste/garage-ui/commit/d525eaccf4a954ed898d43f4bb49269c1f9f4b8e))
* **config:** add configurable frontend path with fallback to default ([577c85c](https://github.com/Noooste/garage-ui/commit/577c85cf276abaceb8d6294d1951d18063ea507a))


### Bug Fixes

* **frontend:** improve table responsiveness on mobile and tablet ([#123](https://github.com/Noooste/garage-ui/issues/123)) ([8771839](https://github.com/Noooste/garage-ui/commit/87718398780fcd938ad7b00842e3656cd571fd70))
* **frontend:** prevent blank screen when /auth/config returns a non-JSON body ([#129](https://github.com/Noooste/garage-ui/issues/129)) ([8325370](https://github.com/Noooste/garage-ui/commit/83253701ccba149ba655d36d8311e47a72d9f28d))
* **frontend:** responsive polish for mobile and tablet ([#126](https://github.com/Noooste/garage-ui/issues/126)) ([915ab07](https://github.com/Noooste/garage-ui/commit/915ab07cc8193f1b6a56de1e409bdbea0322ec0d))
* updated test.yml to new go-version 1.25 -&gt; 1.27 ([a7f04dc](https://github.com/Noooste/garage-ui/commit/a7f04dcecb47ce1075387499dd8869d73eaabfb3))

## [0.12.1](https://github.com/Noooste/garage-ui/compare/v0.12.0...v0.12.1) (2026-08-17)


### Bug Fixes

* **backend:** improve cache control headers for static file serving ([e4e9994](https://github.com/Noooste/garage-ui/commit/e4e9994ac67d9b051f25b7bb2899c05980d13aca))
* **backend:** update request size limits for improved header handling ([367338a](https://github.com/Noooste/garage-ui/commit/367338af7c2f2a913205c1252fa5a84fed791eaa))
* **deps:** update package-lock.json ([e3ad1ab](https://github.com/Noooste/garage-ui/commit/e3ad1ab186fb78a649f61ece81d488a4cfaf819e))
* **frontend:** Bucket usage chart tooltip text color ([#112](https://github.com/Noooste/garage-ui/issues/112)) ([0863374](https://github.com/Noooste/garage-ui/commit/086337416b27448ea7047ace076d722c7f83d7d4))

## [0.12.0](https://github.com/Noooste/garage-ui/compare/v0.11.3...v0.12.0) (2026-08-07)


### Features

* **deployment:** add support for custom CA certificates and extra volumes in Helm chart ([9d9a446](https://github.com/Noooste/garage-ui/commit/9d9a446464cf83b97035a848f38da9dcb96060f5))

## [0.11.3](https://github.com/Noooste/garage-ui/compare/v0.11.2...v0.11.3) (2026-08-03)


### Bug Fixes

* **frontend:** optimize onOpenChange handling to prevent unnecessary re-renders ([b986e00](https://github.com/Noooste/garage-ui/commit/b986e00eb32b795c232a5db39d1cf72ce1882c2d))

## [0.11.2](https://github.com/Noooste/garage-ui/compare/v0.11.1...v0.11.2) (2026-08-03)


### Bug Fixes

* **clipboard:** implement copyText utility and refactor copy logic in components ([5b04b34](https://github.com/Noooste/garage-ui/commit/5b04b3483bf22c3fb5ad31d6ebac00bd3f86fb81))

## [0.11.1](https://github.com/Noooste/garage-ui/compare/v0.11.0...v0.11.1) (2026-07-29)


### Bug Fixes

* **values.yaml:** add comments for team-based access control configuration ([987b7e8](https://github.com/Noooste/garage-ui/commit/987b7e862513fedc4a0173d60b26ac6ad59a5db0))

## [0.11.0](https://github.com/Noooste/garage-ui/compare/v0.10.0...v0.11.0) (2026-07-29)


### Features

* **bucket:** add functionality to create buckets with optional access keys and permissions ([6766dec](https://github.com/Noooste/garage-ui/commit/6766dec933f85ece64d89875ccc147c069669a0c))
* **dropdown:** improve positioning logic and add popup positioning utility ([985b7b3](https://github.com/Noooste/garage-ui/commit/985b7b30ce1cc450f621169068efcfa1dccd2a25))
* **frontend:** make bucket items clickable links to object view ([a061500](https://github.com/Noooste/garage-ui/commit/a061500d50ddd1ec1cc713c06fd24a9b9f1511ed))


### Bug Fixes

* **backend:** handle gzip decompression for API responses ([928242a](https://github.com/Noooste/garage-ui/commit/928242a7383b99cfcd678d0f60c8771d12568b98))

## [0.10.0](https://github.com/Noooste/garage-ui/compare/v0.9.0...v0.10.0) (2026-07-14)


### Features

* bulk actions — recursively delete folders (key prefixes) ([#68](https://github.com/Noooste/garage-ui/issues/68)) ([5d33382](https://github.com/Noooste/garage-ui/commit/5d33382e3056afd5b75b1775255e0f3033833f6c))
* **metrics:** add public metrics endpoint configuration and update documentation ([#92](https://github.com/Noooste/garage-ui/issues/92)) ([9f73d03](https://github.com/Noooste/garage-ui/commit/9f73d032e6c1c10b7d0dafa986e32985aa3b6f66))
* **preview:** Implement object preview functionality ([#94](https://github.com/Noooste/garage-ui/issues/94)) ([c0976a1](https://github.com/Noooste/garage-ui/commit/c0976a1e1d53839d1fe9d7158e8cadb979789722))

## [0.9.0](https://github.com/Noooste/garage-ui/compare/v0.8.5...v0.9.0) (2026-07-11)


### Features

* **backend,frontend:** implement prefix and recursive substring search for bucket objects ([#89](https://github.com/Noooste/garage-ui/issues/89)) ([3098e47](https://github.com/Noooste/garage-ui/commit/3098e474f202f36b527c8636cd1d4e8c08e287d2))
* **oidc:** add fine grained access control ([#91](https://github.com/Noooste/garage-ui/issues/91)) ([0d804fb](https://github.com/Noooste/garage-ui/commit/0d804fbd39ed656511b671d237ad14fc8c21786d))

## [0.8.5](https://github.com/Noooste/garage-ui/compare/v0.8.4...v0.8.5) (2026-07-03)


### Bug Fixes

* **frontend:** add downloadObject function for downloading files from a bucket ([430d1a5](https://github.com/Noooste/garage-ui/commit/430d1a5d68e4f9915a2951d5b31c1b5ea56cb24c))

## [0.8.4](https://github.com/Noooste/garage-ui/compare/v0.8.3...v0.8.4) (2026-06-22)


### Bug Fixes

* **helm:** track appVersion in release-please and fix badges ([1ffdfe8](https://github.com/Noooste/garage-ui/commit/1ffdfe83c884dc5e39d071343d5269164746c536))

## [0.8.3](https://github.com/Noooste/garage-ui/compare/v0.8.2...v0.8.3) (2026-06-21)


### Bug Fixes

* **backend:** improve API version detection with retry logic for health probes ([46aa375](https://github.com/Noooste/garage-ui/commit/46aa3752c81788787388d1c67e29cef786bdabff))
* **helm:** update version badges in README for Garage UI ([28c186f](https://github.com/Noooste/garage-ui/commit/28c186f3eba1a1c111100712f1eaec22a5d18eb2))

## [0.8.2](https://github.com/Noooste/garage-ui/compare/v0.8.1...v0.8.2) (2026-06-07)


### Bug Fixes

* **backend:** prevent OIDC login loop from empty cookie name ([#76](https://github.com/Noooste/garage-ui/issues/76)) ([22be89b](https://github.com/Noooste/garage-ui/commit/22be89b2ff86465abb90dab0344ef9366ab181b3))

## [0.8.1](https://github.com/Noooste/garage-ui/compare/v0.8.0...v0.8.1) (2026-05-31)


### Bug Fixes

* **frontend:** align three-dot menu item icon spacing and text alignment ([#72](https://github.com/Noooste/garage-ui/issues/72)) ([45f8770](https://github.com/Noooste/garage-ui/commit/45f87707996e92d0f8f75e79c8f60a13556eaf6e))

## [0.8.0](https://github.com/Noooste/garage-ui/compare/v0.7.0...v0.8.0) (2026-05-31)


### ⚠ BREAKING CHANGES

* **backend,helm:** bind to IPv6 wildcard by default for dual-stack support

### Features

* **backend,helm:** bind to IPv6 wildcard by default for dual-stack support ([5427758](https://github.com/Noooste/garage-ui/commit/5427758eaadc4fa1327402b958b7e7e1f43aecdd))
* **docs:** add documentation generation command to Makefile ([186af18](https://github.com/Noooste/garage-ui/commit/186af18d54f739bd9b467cbf3ab9ccc2e92ddf62))

## [0.7.0](https://github.com/Noooste/garage-ui/compare/v0.6.2...v0.7.0) (2026-05-23)


### Features

* **backend,frontend:** enable quotas support in bucket settings ([#64](https://github.com/Noooste/garage-ui/issues/64)) ([1f16edd](https://github.com/Noooste/garage-ui/commit/1f16edd39cfa2f3a51cb576871642c9d23545781))
* **backend:** Support _FILE suffix on sensitive env variables ([#63](https://github.com/Noooste/garage-ui/issues/63)) ([36ec8e8](https://github.com/Noooste/garage-ui/commit/36ec8e800ea0ff5306e4d0f9f4aea4f72a5a109b))


### Bug Fixes

* **auth:** remove auto-enable token auth logic ([1b645b0](https://github.com/Noooste/garage-ui/commit/1b645b0c2c6e05dea98a7fc5d7595ca015913770))

## [0.6.2](https://github.com/Noooste/garage-ui/compare/v0.6.1...v0.6.2) (2026-05-15)


### Bug Fixes

* **helm:** update appVersion format and improve image tag handling ([709b9f2](https://github.com/Noooste/garage-ui/commit/709b9f2ad33fb3852bc23be1d647bb1d9388169b))

## [0.6.1](https://github.com/Noooste/garage-ui/compare/v0.6.0...v0.6.1) (2026-05-15)


### Bug Fixes

* Helm image tag ([#53](https://github.com/Noooste/garage-ui/issues/53)) ([ff46ff6](https://github.com/Noooste/garage-ui/commit/ff46ff623299461abade27478128f7e5ce409557))

## [0.6.0](https://github.com/Noooste/garage-ui/compare/v0.5.0...v0.6.0) (2026-05-15)


### Features

* add extraEnvs to helm chart to allow config override ([#45](https://github.com/Noooste/garage-ui/issues/45)) ([c8337de](https://github.com/Noooste/garage-ui/commit/c8337de3a885fc86a08a9be329a60c0846e52d62))
* enhance bucket credential retrieval to support read/write operations and improve caching logic ([#46](https://github.com/Noooste/garage-ui/issues/46)) ([c8cb3c4](https://github.com/Noooste/garage-ui/commit/c8cb3c49239bcf21b0abacba86622d55a202c4bd))


### Bug Fixes

* **ci:** correct appVersion tracking and remove changelog seeds ([#49](https://github.com/Noooste/garage-ui/issues/49)) ([f04c381](https://github.com/Noooste/garage-ui/commit/f04c38168d026c9746c5fb9f8182cb9fadc06f53))
* **ci:** remove CHANGELOG.md seeds so release-please owns them ([#51](https://github.com/Noooste/garage-ui/issues/51)) ([cb3839e](https://github.com/Noooste/garage-ui/commit/cb3839e6189ec1d2a6609ff500ab7a79d0f5cbd9))

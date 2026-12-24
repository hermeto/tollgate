# Changelog

## 1.0.0 (2026-12-24)


### Features

* **api:** add canonical multi-protocol adapters ([#21](https://github.com/hermeto/tollgate/issues/21)) ([70eae47](https://github.com/hermeto/tollgate/commit/70eae47610e7b50666c69a2ae3c509450429512b))
* **audit:** add tamper-evident event chain ([#29](https://github.com/hermeto/tollgate/issues/29)) ([44296d2](https://github.com/hermeto/tollgate/commit/44296d2ca9896c1672b217b0459dda547ade5ba5))
* **benchmark:** add reproducible gateway harness ([#33](https://github.com/hermeto/tollgate/issues/33)) ([64094e7](https://github.com/hermeto/tollgate/commit/64094e78db705d11811ab13563526654c22b304f))
* **cache:** add bounded exact response cache ([#30](https://github.com/hermeto/tollgate/issues/30)) ([83f70d2](https://github.com/hermeto/tollgate/commit/83f70d2a448009003a8f24b235647c84d643321c))
* **config:** add gateway config and SSE framing ([#16](https://github.com/hermeto/tollgate/issues/16)) ([cc24b0c](https://github.com/hermeto/tollgate/commit/cc24b0cde9ab8f0cdc134a7d4efb40574e45175d))
* **deploy:** add kubernetes helm chart ([#32](https://github.com/hermeto/tollgate/issues/32)) ([9b7f2b5](https://github.com/hermeto/tollgate/commit/9b7f2b55c08638745fe114690b57a7f90a3983a2))
* **deploy:** add local Compose stack ([#19](https://github.com/hermeto/tollgate/issues/19)) ([5fe9239](https://github.com/hermeto/tollgate/commit/5fe9239855d7418c30b178424c1fd15b9e9a86c7))
* **extproc:** add phase decision contract ([#31](https://github.com/hermeto/tollgate/issues/31)) ([1cc0c59](https://github.com/hermeto/tollgate/commit/1cc0c5922187d446636d07fd57a80edb71ba0fcf))
* **finops:** add budgets and chargeback export ([#25](https://github.com/hermeto/tollgate/issues/25)) ([70201ed](https://github.com/hermeto/tollgate/commit/70201ed1b26955564a6ee36d6d35e1955ce280e0))
* **gateway:** add local passthrough server ([#003](https://github.com/hermeto/tollgate/issues/003), 3/6) ([#17](https://github.com/hermeto/tollgate/issues/17)) ([fc8a819](https://github.com/hermeto/tollgate/commit/fc8a819c7bf87f8f6c7083db5373a2e607a5bb6e))
* **identity:** add virtual keys and declarative policies ([#22](https://github.com/hermeto/tollgate/issues/22)) ([f4b7c99](https://github.com/hermeto/tollgate/commit/f4b7c9974efb40d46a41f5141e4e05b2708c4f05))
* **observability:** add local health and telemetry ([#18](https://github.com/hermeto/tollgate/issues/18)) ([5ed8eac](https://github.com/hermeto/tollgate/commit/5ed8eac0b0e75860d5c034a52eb4da0c91ff8e54))
* **observability:** add normalized genai telemetry ([#27](https://github.com/hermeto/tollgate/issues/27)) ([9e33ed7](https://github.com/hermeto/tollgate/commit/9e33ed7a4982b33ae3bfb4a9de3906372ba1f01c))
* **pii:** add deterministic redaction ([#28](https://github.com/hermeto/tollgate/issues/28)) ([174d875](https://github.com/hermeto/tollgate/commit/174d875cb90d0831ce31da22188467b13644cbd8))
* **pipeline:** Stage contract, request-ID and timing Stages ([#003](https://github.com/hermeto/tollgate/issues/003), 1/6) ([#15](https://github.com/hermeto/tollgate/issues/15)) ([fe6b551](https://github.com/hermeto/tollgate/commit/fe6b551d00208208c0d5d5559ed79c51ce8c50e7))
* **ratelimit:** add local token bucket admission ([#24](https://github.com/hermeto/tollgate/issues/24)) ([efbcf4e](https://github.com/hermeto/tollgate/commit/efbcf4ecd09da8564efdabbe00e65710520c28f0))
* **report:** add deterministic cost summaries ([#34](https://github.com/hermeto/tollgate/issues/34)) ([e38a29e](https://github.com/hermeto/tollgate/commit/e38a29e1f59c8643060888a640b2b87103aa83ae))
* **routing:** add weighted target selection ([#26](https://github.com/hermeto/tollgate/issues/26)) ([4493b31](https://github.com/hermeto/tollgate/commit/4493b31aaa6b48cea8973777742cbedd50bf6b7f))
* **simulator:** Anthropic Messages flavour ([#002](https://github.com/hermeto/tollgate/issues/002), 6/9) ([#10](https://github.com/hermeto/tollgate/issues/10)) ([5432fe3](https://github.com/hermeto/tollgate/commit/5432fe3c15e0e5ba7fd89b93e30c6119f3174f96))
* **simulator:** CLI on cobra and simulator configuration schema ([#002](https://github.com/hermeto/tollgate/issues/002), 1/9) ([#5](https://github.com/hermeto/tollgate/issues/5)) ([dae7b6a](https://github.com/hermeto/tollgate/commit/dae7b6a95134489fbf67f4f90f0ae05f3407c094))
* **simulator:** OpenAI chat completions with streaming and tool calls ([#002](https://github.com/hermeto/tollgate/issues/002), 4/9) ([#8](https://github.com/hermeto/tollgate/issues/8)) ([de8d767](https://github.com/hermeto/tollgate/commit/de8d76770328879590e47e3be3a2450ddac4eafc))
* **simulator:** OpenAI embeddings, models and request log ([#002](https://github.com/hermeto/tollgate/issues/002), 5/9) ([#9](https://github.com/hermeto/tollgate/issues/9)) ([1ddcf18](https://github.com/hermeto/tollgate/commit/1ddcf184eb52340fdd8dde2fa1da9d2efcc55ca4))
* **simulator:** seeded latency model and live fault injection ([#002](https://github.com/hermeto/tollgate/issues/002), 7/9) ([#11](https://github.com/hermeto/tollgate/issues/11)) ([591966c](https://github.com/hermeto/tollgate/commit/591966c05629ba6594516ccd6b11667e0040bf15))
* **simulator:** server skeleton and tollgate sim command ([#002](https://github.com/hermeto/tollgate/issues/002), 2/9) ([#6](https://github.com/hermeto/tollgate/issues/6)) ([8923604](https://github.com/hermeto/tollgate/commit/8923604d57be114f5a9ee2235a25d428f40781e0))
* **simulator:** token counting and deterministic text generator ([#002](https://github.com/hermeto/tollgate/issues/002), 3/9) ([#7](https://github.com/hermeto/tollgate/issues/7)) ([3870d13](https://github.com/hermeto/tollgate/commit/3870d13a05d0904075ea55b090613420efab91c9))
* **test:** add local stack E2E gate and docs ([#20](https://github.com/hermeto/tollgate/issues/20)) ([6c512db](https://github.com/hermeto/tollgate/commit/6c512db5082904585332206248257bc519c703cf))


### Bug fixes

* **ci:** read DCO sign-offs after Dependabot front matter ([#45](https://github.com/hermeto/tollgate/issues/45)) ([8cfd238](https://github.com/hermeto/tollgate/commit/8cfd2384048106b77b5b7afe45cc922f36b9b71a))
* **deps:** bump Go to 1.27.5 to remediate stdlib net/http CVEs ([#56](https://github.com/hermeto/tollgate/issues/56)) ([9bac713](https://github.com/hermeto/tollgate/commit/9bac713b57a7f4dca092575a84481d9b8346e0fa))


### Performance

* **simulator:** arrival-based pacing, benchmarks and ADR-0009 ([#002](https://github.com/hermeto/tollgate/issues/002), 9/9) ([#14](https://github.com/hermeto/tollgate/issues/14)) ([b52e1b5](https://github.com/hermeto/tollgate/commit/b52e1b5258231bd88e99fdaae77a4f83f3378daf))


### Documentation

* **release:** close v1 backlog with verification gates ([#35](https://github.com/hermeto/tollgate/issues/35)) ([c35feaa](https://github.com/hermeto/tollgate/commit/c35feaa199729f785036e9bdb8160cf9021a4de8))
* **spec:** fix pricing spec formatting ([#23](https://github.com/hermeto/tollgate/issues/23)) ([35e9ede](https://github.com/hermeto/tollgate/commit/35e9ede7645f623022e0dd796bd5134f43c0e249))

## Changelog

## Unreleased

- Added protocol adapters, virtual keys and declarative policies.
- Added pricing, usage, rate limiting, budgets and chargeback primitives.
- Added routing, observability, privacy, audit, caching and deployment artifacts.
- Added benchmark and report tooling for reproducible evidence.

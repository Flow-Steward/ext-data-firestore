# Changelog

## 1.0.22

- Build from MCP Toolbox v1.21.0 and preserve the reviewed connector patches and approved profiles.

## 1.0.21

- Update the reviewed Go module lock for `cloud.google.com/go/auth` v0.24.8, `cloud.google.com/go/firestore` v1.30.0, `cloud.google.com/go/longrunning` v1.6.0, `golang.org/x/crypto` v0.62.0.
- Rebuild the Linux AMD64 and ARM64 extension archives with the pinned Go toolchain.

## 1.0.20 - 2026-12-15

- Update the pinned Toolbox source to v1.20.0, Go to 1.27.5, and the reviewed Go module lock.
- Update development PyYAML to 6.0.5.

## 1.0.19 - 2026-12-05

- Update OpenTelemetry HTTP and gRPC instrumentation to v0.73.0.
- Update golang.org/x/crypto to v0.60.0 and rebuild both Linux runtime targets.

## 1.0.18 - 2026-12-04

- Update the pinned Toolbox source to v1.19.0 and refresh the reviewed Go module lock.
- Update Google GAX to v2.27.1 and OpenTelemetry API modules to v1.48.0.

## 1.0.17 - 2026-12-02

- Update the Google Enterprise Certificate Proxy to v0.3.26.
- Rebuild the Linux AMD64 and ARM64 native payloads.

## 1.0.16 - 2026-11-26

- Refresh the pinned Go module graph used to build the Firestore adapter.
- Rebuild Linux AMD64 and ARM64 from the reviewed Go module lock.
- Update Google API to v0.317.0 and Google Cloud Auth to v0.24.5.

## 1.0.15 - 2026-11-24

- Update the pinned Toolbox source to v1.18.0 and refresh the reviewed Linux AMD64 and ARM64 dependency locks.
- Update Cloud SQL Connector, Spanner, LZ4 and the OpenTelemetry Auto SDK in the build graph.
- Update development PyYAML to 6.0.4.

## 1.0.14

- Rebuild the Linux AMD64 and ARM64 Firestore adapters with `google.golang.org/api` v0.316.0 and `golang.org/x/net` v0.63.0.
- Record the selected transitive Go modules and enforce the reviewed lock in native CI and CodeQL.

## 1.0.13

- Isolate native build inputs and Go caches from the release checkout.
- Restrict release archives to the reviewed files and the selected runtime binary.

## 1.0.12 - 2026-11-15

### Added

- Added a Support tab with links for reporting a problem, asking a question or requesting a feature in this extension's GitHub repository, and what to include in a report.

## 1.0.11 - 2026-11-14

- Declare extension host contract 1.5.0 for the artifact-free service descriptor, so current hosts can install the release. Workflow action IDs, inputs, outputs and provider behavior are unchanged.

## 1.0.10

- Rebuild Linux AMD64 and ARM64 native payloads with google.golang.org/api v0.315.0 on the pinned Toolbox v1.17.0 and verified Go 1.27.4 baseline.
- Preserve the other selected dependency versions, connector controls and approved profiles; reject the superseded Google API module during package verification.

## 1.0.9

- Rebuild both Linux architectures in CI from pinned MCP Toolbox v1.17.0 and the reviewed Go 1.27.4 dependency floor.
- Preserve connector restrictions, safety patches and native build information validation; record generated provenance per build.
- Fetch the exact upstream source automatically and reject dirty source overrides.


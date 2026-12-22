# Learning progress

<!-- you-are-here:start -->
**Module:** M1 · Understanding Canton
**Page:** Understanding Canton: https://docs.canton.network/appdev/modules/m1-understanding-canton.md
**Working in:** (nothing; M1 is reading only. Dependency example done through step 4, step 5 left for M3)
**Next action:** Resume here before any quiz. Revisit [authorization propagation](https://docs.canton.network/appdev/modules/m3-authorization.md) from the beginning using LoanProposal → Accept → Loan. Walk through how authorization differs from signatures and Party field assignments. Then ask the unanswered Bob question in the latest journal entry. Afterward return to M1 reading, Mental Models, The Canton Development Stack, the M1 exercise and /quiz.
**Last session:** 2026-12-22 (paused during M1 discussion of visibility and Daml roles, before working through authorization propagation)
**Last quiz:** 2026-12-22 (tooling warm-up, 2 correct, 1 partial, application correct, 7 cards still due)
<!-- you-are-here:end -->

How to use this file:
- Check `[x]` when you've read a page. Add `→ [exercise](../exercises/...)` or `→ [app](../apps/...)` next to it when you practice it.
- Each module has a status line: **Explained** means you've written `learning/explain/<module>.md` and run `/explain-review`. **Quizzed** means the module's cards have reached box 3 or higher.
- `/wrap-up` updates this file for you. You can also edit it by hand.

---

## M1 · Understanding Canton  *(concepts, no code)*
Explained: ☐ · Quizzed: ☐
- [ ] [Understanding Canton](https://docs.canton.network/appdev/modules/m1-understanding-canton.md)
- [ ] [Mental Models for Canton](https://docs.canton.network/appdev/modules/m1-mental-models.md)
- [ ] [The Canton Development Stack](https://docs.canton.network/appdev/modules/m1-development-stack.md)
- [ ] *(supplement)* [What is Canton Network?](https://docs.canton.network/overview/understand/what-is-canton.md)

## M2 · Canton for Blockchain Developers  *(optional, for readers with an Ethereum or Solana background)*
Explained: ☐ · Quizzed: ☐
- [ ] [Canton for Ethereum Developers](https://docs.canton.network/appdev/modules/m2-canton-for-ethereum-devs.md)
- [ ] [Concept Translation Tables](https://docs.canton.network/appdev/modules/m2-concept-translation.md)
- [ ] [Privacy Model Differences](https://docs.canton.network/appdev/modules/m2-privacy-differences.md)
- [ ] [Smart Contract Paradigm Shift](https://docs.canton.network/appdev/modules/m2-smart-contract-paradigm.md)
- [ ] [Network Architecture Comparison](https://docs.canton.network/appdev/modules/m2-network-architecture.md)
- [ ] [Multi-Party Workflows](https://docs.canton.network/appdev/modules/m2-multi-party-workflows.md)
- [ ] [Migration Checklist](https://docs.canton.network/appdev/modules/m2-migration-checklist.md)
- [ ] [Canton for Solana Developers](https://docs.canton.network/appdev/modules/m2-canton-for-solana-devs.md)

## M3 · Daml Smart Contracts  *(core coding module; exercises start here)*
Explained: ☐ · Quizzed: ☐ · Capstones: 1 (after Authorization), 2 (after all of M3)
- [x] [Development Environment Setup](https://docs.canton.network/appdev/modules/m3-dev-environment.md) (done during repo setup, 2026-12-17)
- [ ] [Language Fundamentals](https://docs.canton.network/appdev/modules/m3-language-fundamentals.md)
- [ ] [The Daml Standard Library](https://docs.canton.network/appdev/modules/m3-standard-library.md)
- [ ] [Contract Templates](https://docs.canton.network/appdev/modules/m3-contract-templates.md)
- [ ] [Choices](https://docs.canton.network/appdev/modules/m3-choices.md)
- [ ] [Authorization Model](https://docs.canton.network/appdev/modules/m3-authorization.md) → 🏁 unlocks **Capstone 1**
- [ ] [Composition and Design Patterns](https://docs.canton.network/appdev/modules/m3-design-patterns.md)
- [ ] [Working with Time](https://docs.canton.network/appdev/modules/m3-working-with-time.md)
- [ ] [Contract Keys](https://docs.canton.network/appdev/modules/m3-contract-keys.md)
- [ ] [Interfaces](https://docs.canton.network/appdev/modules/m3-interfaces.md)
- [ ] [Testing Daml Contracts](https://docs.canton.network/appdev/modules/m3-testing.md)
- [ ] [Building and Packaging](https://docs.canton.network/appdev/modules/m3-building-packaging.md) → 🏁 unlocks **Capstone 2**

## M4 · Full-Stack Application Development
Explained: ☐ · Quizzed: ☐ · Capstone: 3 (after this module)
- [ ] [Building Applications](https://docs.canton.network/appdev/modules/m4-building-apps-intro.md)
- [ ] [Application Architecture](https://docs.canton.network/appdev/modules/m4-app-architecture.md)
- [ ] [SDKs and APIs](https://docs.canton.network/appdev/modules/m4-sdks-apis.md)
- [ ] [Canton and the JSON Ledger API](https://docs.canton.network/appdev/modules/m4-json-api-tutorial.md)
- [ ] [Backend Development](https://docs.canton.network/appdev/modules/m4-backend-dev.md)
- [ ] [Frontend Development](https://docs.canton.network/appdev/modules/m4-frontend-dev.md)
- [ ] [Connect and Query PQS](https://docs.canton.network/appdev/modules/m4-pqs-tutorial.md)
- [ ] [Query Contracts and Transactions with PQS](https://docs.canton.network/appdev/modules/m4-query-with-pqs.md)
- [ ] [Multi-Synchronizer Operations](https://docs.canton.network/appdev/modules/m4-multi-synchronizer-tutorial.md)
- [ ] [Canton Coin and Traffic](https://docs.canton.network/appdev/modules/m4-canton-coin.md)
- [ ] [Featured App Activity Markers](https://docs.canton.network/appdev/modules/m4-featured-app-activity-marker.md)
- [ ] [Observability](https://docs.canton.network/appdev/modules/m4-observability.md)

## QuickStart and LocalNet  *(hands-on; do these alongside M4 and M5, needs Docker)*
- [ ] [QuickStart overview](https://docs.canton.network/appdev/quickstart/index.md)
- [ ] [Prerequisites and Installation](https://docs.canton.network/appdev/quickstart/prerequisites.md)
- [ ] [Running the Demo](https://docs.canton.network/appdev/quickstart/running-the-demo.md)
- [ ] [Project Structure](https://docs.canton.network/appdev/quickstart/project-structure.md)
- [ ] [Using the JSON Ledger API](https://docs.canton.network/appdev/quickstart/json-api.md)
- [ ] [LocalNet (standalone)](https://docs.canton.network/sdks-tools/development-tools/localnet.md)

## M5 · Testing & Deployment
Explained: ☐ · Quizzed: ☐
- [ ] [Testing Strategies](https://docs.canton.network/appdev/modules/m5-testing-strategies.md)
- [ ] [LocalNet Development](https://docs.canton.network/appdev/modules/m5-localnet-development.md)
- [ ] [SV Operated Networks and Use-cases](https://docs.canton.network/appdev/modules/m5-networks-and-use-cases.md)
- [ ] [Deployment Progression](https://docs.canton.network/appdev/modules/m5-deployment-progression.md)
- [ ] [Environment Configuration](https://docs.canton.network/appdev/modules/m5-environment-configuration.md)
- [ ] [CI/CD Integration](https://docs.canton.network/appdev/modules/m5-ci-cd-integration.md)
- [ ] [Upload and Query Daml Packages](https://docs.canton.network/appdev/modules/m5-manage-daml-packages.md)

## M6 · Smart Contract Upgrades
Explained: ☐ · Quizzed: ☐ · Capstone: 4 (after this module)
- [ ] [Upgrades Overview](https://docs.canton.network/appdev/modules/m6-overview.md)
- [ ] [Upgrade Compatibility](https://docs.canton.network/appdev/modules/m6-upgrade-compatibility.md)
- [ ] [Writing Your First Upgrade](https://docs.canton.network/appdev/modules/m6-writing-first-upgrade.md)
- [ ] [Package Selection](https://docs.canton.network/appdev/modules/m6-package-selection.md)
- [ ] [Testing Upgrades](https://docs.canton.network/appdev/modules/m6-testing-upgrades.md)
- [ ] [Upgrade Deployment](https://docs.canton.network/appdev/modules/m6-deployment.md)
- [ ] [Upgrade Limitations](https://docs.canton.network/appdev/modules/m6-limitations.md)
- [ ] [Package Naming](https://docs.canton.network/appdev/modules/m6-package-naming.md)

## M7 · Production Best Practices
Explained: ☐ · Quizzed: ☐
- [ ] [Security Best Practices](https://docs.canton.network/appdev/modules/m7-security.md)
- [ ] [Package Management](https://docs.canton.network/appdev/modules/m7-package-management.md)
- [ ] [Smart Contract Upgrades in Production](https://docs.canton.network/appdev/modules/m7-smart-contract-upgrades.md)
- [ ] [Performance Best Practices](https://docs.canton.network/appdev/modules/m7-performance.md)
- [ ] [Error Handling](https://docs.canton.network/appdev/modules/m7-error-handling.md)
- [ ] [Compliance Considerations](https://docs.canton.network/appdev/modules/m7-compliance.md)
- [ ] [Canton Coin Preapprovals](https://docs.canton.network/appdev/modules/m7-canton-coin-preapprovals.md)

## Deep dives  *(optional; read when a module points you here or you get curious)*
- [ ] [Privacy Model for App Developers](https://docs.canton.network/appdev/deep-dives/privacy-model.md) (good after M3 Authorization)
- [ ] [Multi-Party Applications and Workflows](https://docs.canton.network/appdev/deep-dives/composition-multi-party.md) (after M3 Design Patterns)
- [ ] [Explicit Contract Disclosure](https://docs.canton.network/appdev/deep-dives/explicit-contract-disclosure.md)
- [ ] [Authorization (tokens, rights)](https://docs.canton.network/appdev/deep-dives/authorization.md) (during M4)
- [ ] [Parties and Users](https://docs.canton.network/appdev/deep-dives/manage-daml-parties.md)
- [ ] [Command Deduplication](https://docs.canton.network/appdev/deep-dives/command-deduplication.md)
- [ ] [Token Standard](https://docs.canton.network/appdev/deep-dives/token-standard.md)
- [ ] [Smart Contract Upgrade (SCU)](https://docs.canton.network/appdev/deep-dives/smart-contract-upgrade.md) (with M6)
- [ ] [External Signing](https://docs.canton.network/appdev/deep-dives/external-signing.md)

## Capstones  *(see [CAPSTONES.md](CAPSTONES.md))*
- [ ] Capstone 1: IOU with propose/accept transfer
- [ ] Capstone 2: Escrow or sealed-bid auction
- [ ] Capstone 3: Capstone 2, full-stack
- [ ] Capstone 4: Ship a v2 upgrade

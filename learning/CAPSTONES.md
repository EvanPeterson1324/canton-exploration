# Capstones

Capstones are open-ended projects that combine several concepts. There's **no step-by-step guide**: you design the solution.
Each one unlocks at a milestone in [PROGRESS.md](PROGRESS.md). Build each as an app:
`make new NAME=capstoneN-<slug>` (e.g. `capstone1-iou`; Daml package names can't have a part that starts with a digit). Write your design in its `NOTES.md` *before* coding.
When you finish, ask Claude to review it against the done-criteria.

---

## Capstone 1: IOU with propose/accept transfer
**Unlocks after:** M3 Authorization Model
**Concepts:** templates, signatories and observers, consuming choices, propose/accept pattern, Daml Script.

An issuer owes an owner a sum of money. The owner can propose to transfer the IOU to a new owner,
and the new owner must accept before the transfer happens.

**Done when:**
- [ ] Nobody can create an IOU that names someone else as a signatory without their consent. A test shows that `submit` fails.
- [ ] A transfer takes two steps (propose, then accept), and the new owner can reject it.
- [ ] Any party not involved in the IOU can't see it. A test uses `query` as that party.
- [ ] The owner can split the IOU into two that add up to the original amount, and merge two back into one.
- [ ] The tests use `submitMustFail` to cover the unhappy paths.

## Capstone 2: Escrow or sealed-bid auction (pick one)
**Unlocks after:** all of M3
**Concepts:** multi-party workflows, time (deadlines), contract keys, interfaces, design patterns.

- **Escrow:** a buyer deposits an asset. The seller delivers. An agent releases the asset or refunds it. Unclaimed escrows expire after a deadline.
- **Auction:** a seller lists an item. Bidders submit bids that other bidders can't see. After the deadline, the seller picks the highest bid, and only the winner learns the result.

**Done when:**
- [ ] The deadlines are enforced with ledger time, and a test uses `setTime` / `passTime` to prove it.
- [ ] At least one interface is used, for example `Transferable` across two asset templates.
- [ ] Privacy is tested: a test shows that each party sees only what it should.
- [ ] `NOTES.md` explains the design patterns used and why.

## Capstone 3: Take Capstone 2 full-stack
**Unlocks after:** M4 (plus the QuickStart and LocalNet section)
**Concepts:** JSON Ledger API, TypeScript codegen, auth tokens, PQS (optional).

**Done when:**
- [ ] It runs against `dpm sandbox` or LocalNet.
- [ ] A TypeScript client (CLI or small web UI) creates contracts and runs choices as different parties.
- [ ] The client reads active contracts back. Bonus: query them with PQS.

## Capstone 4: Ship a v2 upgrade
**Unlocks after:** M6
**Concepts:** smart contract upgrades, compatibility rules, package naming, testing upgrades.

**Done when:**
- [ ] v2 of Capstone 2 adds an optional field and a new choice without breaking existing contracts.
- [ ] A test shows that contracts created under v1 can be exercised through v2.
- [ ] `NOTES.md` records at least one change you *tried* to make that turned out to be upgrade-incompatible, and why.

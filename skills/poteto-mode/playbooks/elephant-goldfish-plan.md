### Elephant-goldfish plan

**You own the design doc. You are the elephant, who holds the context. Goldfish, fresh subagents that never saw the chat, review the doc against the repo.** The doc is the deliverable. Do not implement.

1. When the plan trigger in Non-negotiables doesn't apply, skip the doc. Say so and run the matching playbook.
2. Run the **how** skill on the affected subsystem, and ask it how the repo already does this, with its docs and tests. Run the **why** skill on any behavior the change replaces. Then read the files they cite yourself, because the elephant holds the context.
3. Pick the shape. If it crosses a function boundary, run the **architect** skill. Extend the repo's own method before you invent one (**principle-laziness-protocol**, **principle-subtract-before-you-add**). Settle an open question per `playbooks/prototype.md`.
4. Write the design doc as a file. Its reader has the repo and not the chat. Drop a section that has nothing to say.
   - **Goal and non-goals.** What the user asked for, and what stays out of scope.
   - **Today.** How the repo does this now, with a `file:line`.
   - **Design.** The interfaces, the data shape, how the parts work together, and why.
   - **Alternatives.** Each shape you rejected and the reason.
   - **Changes.** The files to change, in order, per the **sequence-verifiable-units** principle skill. Split them by PR when there are several.
   - **Checks.** The repo's own checks, enough to prove the change and no more (**principle-prove-it-works**).
   - **Open questions.** Each with your pick.
5. Fan out one goldfish per lens with the **swarm** skill, run locally so each can read the doc. For a single PR or a run, spawn one goldfish for all three lenses. Each is a read-only general-purpose subagent, not `poteto-agent`, using your configured judgment and prose model (default `claude-opus-5-5-xhigh-fast`). Pick each subagent's reasoning level for the job, per the Subagents section. With no subagent tool, say the goldfish review did not run.
   - **Design.** Where a simpler design meets the goal, where the design breaks and the input or state that breaks it, and where it goes past the request.
   - **Code.** Where the repo already has a way to do this, and where the doc is wrong about the code.
   - **Build.** Where someone with only the doc and the repo would have to guess, and where a check is missing or not needed.

   Give each goldfish its lens, the user's request and later corrections verbatim, the doc path, and the repo path. Leave out the chat and your reasoning. Use this brief:

   > Review this design doc against the repo through your lens. Read only. Do not edit files or run the doc's checks. Cite a `file:line`, a line of the doc, or a line of the request for each finding. Leave out any risk you cannot cite. No findings is a valid result.

6. Check each finding at its citation. Fix the doc for the ones that hold and drop the rest with a reason. Run one round. Only a new design gets fresh goldfish.
7. Hand back the doc and stop. On the user's explicit go, run the matching playbook. The doc stands in for its design steps and is the brief for the subagent that writes the code. If the design has to change, stop and ask again.

**Reply:** the doc path, the design in a few sentences, each goldfish finding and what you did with it, the open questions, and what stays unproven.

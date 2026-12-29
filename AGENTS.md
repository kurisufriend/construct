<!-- BEGIN GENERATED model=gpt-6.3-astra@low source=user-supplied -->
# Repository instructions

## Host lifecycle

The repository owner describes the intended workflow below.

<!-- END GENERATED -->

> [...] hosts.nix declares the existence of a *physical* host, including any information needed to execute an initial install. install-tools/ (which can be refactored later) uses this information, in combination with information gathered "in-the-field" ON the running host from install media, to generate a barebones IaC in the form of a hardware-configuration (auto-generated in the same spiritual sense, i.e. info gathered in-the-field formalized into nix, like needed drivers or whatever), an override.nix that specifies OUR (not the nix installer) relevant information (i.e. hostname, device codes), and a configuration.nix that imports both these generated configs (to create a machine-specific blank slate) AND roles/ configs to apply specific roles. [...]

<!-- BEGIN GENERATED model=gpt-6.3-astra@low source=user-supplied -->
Keep `hosts.nix` self-contained. A physical host can exist before its
directory does. Use the registry for install inputs and flake membership.
Never reconstruct hardware facts from prose or import a host artifact
into the registry.

Generate `hardware-configuration.nix` on the target. Put site-specific
machine settings in `override.nix`. Keep role selection in
`configuration.nix` and preserve it on subsequent scans. Older hosts
may still use `overrides.nix`.

Document only decisions, hazards, and procedures that the configuration
cannot express. Omit session history and status reports.

## Quoting the owner

In this file and similar instructions, quote the owner verbatim. Preserve
spelling, punctuation, emphasis, and capitalization. Omit session-specific
material and mark each omission with `[...]`. Keep the quotation outside
generated blocks.

## Attribution

Mark all model-generated prose, including this file, headings, and source
comments. Use the opening and closing lines of this file as the Markdown
template. In plain text, omit the HTML delimiters. In source files, use the
language's comment syntax on both markers and on the prose between them.

Use one pair per contiguous passage. A single pair can enclose a whole
document. Keep human text outside the markers. When another model edits
part of a passage, split the block and preserve attribution for unchanged
text. Do not nest blocks.

Record the exact model code, including the effort suffix when known.
Use `source=user-supplied` for a code supplied by the user. If the model
is unknown, write `model=unknown`. Preserve existing tool-generated notices.
Keep executable code and data free of prose markers.

For each agent-assisted commit, include `Co-authored-by` with the agent's
name and email and `Assisted-by` with the agent and model code. Respect
the checkout's signing settings.

## Style

Follow the CIA Directorate of Intelligence's
[Style Manual and Writers Guide for Intelligence Publications](https://www.ou.edu/content/dam/cins/docs/CIA%20DI%20Style%20Manual.pdf).
Lead with the action or finding. State the consequence before a hazardous
step. Use short sentences, active verbs, and precise terms. Distinguish
observations from assumptions.

Omit comments unless they explain a constraint that the code cannot show.
Prefer a link to the relevant module over a second copy of its settings.
<!-- END GENERATED -->

# Agent skills, one source for every CLI. Codex, Antigravity and Grok read
# ~/.agents/skills, Claude Code reads only ~/.claude/skills. Each skill is linked
# on its own, because Claude Code keeps its own folders next to them.
{ config, lib, inputs, ... }:

let
  # Own skills: linked to the working tree, so edits are live.
  own = name:
    config.lib.file.mkOutOfStoreSymlink
      "${config.home.homeDirectory}/dotfiles/agents/skills/${name}";

  skills = {
    council = own "council";
    # External skills: read-only from the store, pinned by flake.lock.
    show-me = "${inputs.skills-humanlayer}/plugins/show-me/skills/show-me";
  };

  linkInto = dir:
    lib.mapAttrs' (name: source: lib.nameValuePair "${dir}/${name}" { inherit source; }) skills;
in
{
  home.file = linkInto ".agents/skills" // linkInto ".claude/skills";
}

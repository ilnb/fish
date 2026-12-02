# fish completions for zig
# Adds dynamic `zig build <step>` completions, sourced from `zig build -l`.

function __zig_build_steps
  # `zig build -l` runs build.zig to enumerate steps; prints "  name   description"
  zig build -l 2>/dev/null | while read name desc
    printf '%s\t%s\n' $name (string trim "$desc")
  end
end

complete -c zig -n '__fish_seen_subcommand_from build' -f -a '(__zig_build_steps)'

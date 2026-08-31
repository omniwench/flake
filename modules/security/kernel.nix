{
  flake.modules.nixos.kernel-hardening =
    { ... }:
    {
      boot.kernel.sysctl = {
        # Hide kernel pointers from unprivileged users
        "kernel.kptr_restrict" = 2;

        # Restrict dmesg access to privileged users
        "kernel.dmesg_restrict" = 1;

        # Restrict ptrace to parent/child processes only
        "kernel.yama.ptrace_scope" = 1;

        # Disable unprivileged BPF
        "kernel.unprivileged_bpf_disabled" = 1;

        # Restrict kernel log verbosity
        "kernel.printk" = "3 3 3 3";
      };
    };
}

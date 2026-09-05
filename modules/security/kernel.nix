{
  flake.modules.nixos.kernel-hardening =
    { ... }:
    {
      boot.kernel.sysctl = {
        "kernel.kptr_restrict" = 2;
        "kernel.dmesg_restrict" = 1;
        "kernel.yama.ptrace_scope" = 1;
        "kernel.unprivileged_bpf_disabled" = 1;
        "kernel.printk" = "3 3 3 3";
      };
    };
}

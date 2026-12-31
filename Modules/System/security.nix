{
  ## sudo security
  security.sudo = {
    enable = true;
    wheelNeedsPassword = true;
  };
  ## polkit
  security.polkit.enable = true;

  ## Kernel
  boot.kernel.sysctl = {
    "kernel.dmesg_restrict" = 1;
    "kernel.kptr_restrict" = 2;
    "kernel.pref_event_paranoid" = 3;
    "kernel.unprivileged_bpf_disabled" = 1;
    "kernel.randomize_va_space" = 2;
    "kernel.yama.ptrace_scope" = 1;
  ## Network attacks
    "net.ipv4.conf.all.rp_filter" = 1;
    "net.ipv4.conf.default.rp_filter" = 1;
    "net.ipv4.tcp_syncookies" = 1;
  };

}
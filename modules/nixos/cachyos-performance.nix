{pkgs, ...}: {
  # Kernel Selection (CachyOS with LTO via Chaotic-Nyx binaries)
  boot.kernelPackages = pkgs.linuxPackages_cachyos-lto;

  # Kernel Parameters
  boot.kernelParams = [
    "threadirqs"
  ];

  # Network & Memory Performance Tweaks
  boot.kernel.sysctl = {
    # Network responsiveness (TCP BBR + FQ queuing)
    "net.core.default_qdisc" = "fq";
    "net.ipv4.tcp_congestion_control" = "bbr";

    # Increased memory map limits (Required for heavy Steam/Proton games & wine)
    "vm.max_map_count" = 2147483642;
  };

  # CPU Power Management
  powerManagement.cpuFreqGovernor = "performance";

  # BPF / sched-ext Scheduler Framework
  services.scx = {
    enable = true;
    scheduler = "scx_lavd";
  };
}

# CachyOS kernel, scheduler and laptop power tuning
{
  config,
  lib,
  pkgs,
  ...
}: {
  options.my.hardware.cachyosPerformance.enable = lib.mkEnableOption "CachyOS kernel and performance/power tuning";

  config = lib.mkIf config.my.hardware.cachyosPerformance.enable {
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
    powerManagement.cpuFreqGovernor = "powersave";

    # Enable TLP for advanced power management
    services.tlp = {
      enable = true;
      settings = {
        CPU_SCALING_GOVERNOR_ON_AC = "performance";
        CPU_SCALING_GOVERNOR_ON_BAT = "powersave";

        CPU_ENERGY_PERF_POLICY_ON_AC = "performance";
        CPU_ENERGY_PERF_POLICY_ON_BAT = "power";

        # Limit max CPU frequency on battery to save more power
        CPU_MAX_PERF_ON_BAT = 70;

        STOP_CHARGE_THRESH_BAT0 = 1;
      };
    };

    # BPF / sched-ext Scheduler Framework
    services.scx-loader = {
      enable = true;

      config = {
        default_sched = "scx_lavd";
        default_mode = "Auto";
      };
    };
  };
}

{ pkgs, ... }:

{
  # Libvirt & QEMU/KVM
  virtualisation.libvirtd = {
    enable = true;
    qemu = {
      package = pkgs.qemu_kvm;
      runAsRoot = true;
      swtpm.enable = true; # Dukungan TPM 2.0 (misal Windows 11)
    };
  };

  programs.virt-manager.enable = true;

  # Berbagi USB dari host ke VM
  virtualisation.spiceUSBRedirection.enable = true;
}

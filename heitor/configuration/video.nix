{ ... }:

{
  boot.initrd.kernelModules = [ "amdgpu" ];
  # Resuming from runtime suspend (BACO) after monitors power-cycle hangs the gfx ring
  boot.kernelParams = [ "amdgpu.runpm=0" ];

  hardware.graphics = {
    enable = true;
    enable32Bit = true;
  };
}

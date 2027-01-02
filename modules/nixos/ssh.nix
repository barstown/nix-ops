{
  services.openssh = {
    enable = true;
    openFirewall = true;
    settings = {
      PasswordAuthentication = false;
      KbdInteractiveAuthentication = false;
      PermitRootLogin = "no";
      # Only allow post-quantum hybrid key exchange. Clients older than
      # OpenSSH 9.0 (or libraries without sntrup761/ML-KEM) cannot connect.
      KexAlgorithms = [
        "mlkem768x25519-sha256"
        "sntrup761x25519-sha512"
      ];
    };
    # Hybrid post-quantum (ML-DSA-44 + Ed25519) host key, plus ed25519 for
    # clients without ML-DSA support. HostKeyAlgorithms is left at the
    # default: OpenSSH clients don't offer plain ssh-mldsa44-ed25519 by
    # default, so they need `HostKeyAlgorithms ^ssh-mldsa44-ed25519` to use it.
    hostKeys = [
      {
        path = "/etc/ssh/ssh_host_mldsa44_ed25519_key";
        type = "mldsa44-ed25519";
      }
      {
        path = "/etc/ssh/ssh_host_ed25519_key";
        type = "ed25519";
      }
    ];
  };
}

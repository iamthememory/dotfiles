{ inputs
, pkgs
, ...
}: {
  home.packages = with pkgs;
    let
      # A patched version of tinyfugue with newer features.
      tinyfugue-patched = tinyfugue.overrideDerivation
        (oldAttrs: rec {
          name = "tinyfugue-${version}";
          version = "5.1.0-${inputs.tinyfugue-patched.lastModifiedDate}";

          inherit openssl;
          sslSupport = true;

          configureFlags = "--enable-ssl --enable-python --enable-256colors --enable-atcp --enable-gmcp --enable-option102 --enable-lua --enable-widechar --enable-msdp";

          patches = [
            ./0001-bold-is-bright.patch
            ./0002-missing-includes.patch
          ];

          postPatch = "";

          src = inputs.tinyfugue-patched;

          buildInputs = with pkgs; oldAttrs.buildInputs ++ [
            flex
            icu.dev
            lua5_4
            pcre2.dev
            python3
          ];

          nativeBuildInputs = with pkgs; oldAttrs.buildInputs ++ [
            pkg-config
          ];
        });
    in
    [
      tinyfugue-patched
    ];
}

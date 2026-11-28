{
  lib,
  buildGoModule,
  buildNpmPackage,
  importNpmLock,
  go-swag,
  makeWrapper,
}:

let
  # release-please bumps this file, so the Nix version follows releases for free.
  version = (lib.importJSON ../.release-please-manifest.json).".";

  frontend = buildNpmPackage {
    pname = "garage-ui-frontend";
    inherit version;
    src = ../frontend;

    # Reads package-lock.json directly, so npm bumps need no hash update.
    npmDeps = importNpmLock { npmRoot = ../frontend; };
    npmConfigHook = importNpmLock.npmConfigHook;

    installPhase = ''
      runHook preInstall
      cp -r dist $out
      runHook postInstall
    '';
  };
in
buildGoModule {
  pname = "garage-ui";
  inherit version;
  src = ../backend;

  # Update after a go.sum change: set to lib.fakeHash, run `nix build`, paste the hash it prints.
  vendorHash = "sha256-HSDpfmNbV0a2hNC0TytrzcDjJZpnUFbSZ1mtnt60JRw=";

  subPackages = [ "." ];
  nativeBuildInputs = [
    go-swag
    makeWrapper
  ];

  env.CGO_ENABLED = 0;
  ldflags = [
    "-s"
    "-w"
    "-X main.version=${version}"
  ];

  # backend/docs is gitignored and imported by the routes package.
  preBuild = ''
    swag init
  '';

  # Tests run in the backend-tests workflow.
  doCheck = false;

  postInstall = ''
    mkdir -p $out/share/garage-ui
    cp -r ${frontend} $out/share/garage-ui/frontend
    wrapProgram $out/bin/garage-ui \
      --set-default GARAGE_UI_SERVER_FRONTEND_PATH $out/share/garage-ui/frontend
  '';

  passthru = { inherit frontend; };

  meta = {
    description = "Web UI for managing Garage S3 object storage";
    homepage = "https://github.com/Noooste/garage-ui";
    license = lib.licenses.mit;
    mainProgram = "garage-ui";
    platforms = lib.platforms.unix;
  };
}

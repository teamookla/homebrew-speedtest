class Speedtest < Formula
  desc "Ookla Speedtest"
  homepage "https://speedtest.net/apps/cli"
  version "1.3.0"

  if OS.mac?
    url "https://install.speedtest.net/app/cli/ookla-speedtest-1.3.0-macosx-universal.tgz"
    sha256 "e2ee51b79a87c7bea0ea2e601b262aa258dcc73cae984902d03b03bc2136637d"
  elsif Hardware::CPU.arm?
    url "https://install.speedtest.net/app/cli/ookla-speedtest-1.3.0-linux-aarch64.tgz"
    sha256 "ef97c6f3c3717744e71ea986452599251c2f66105b84186fe7a364ebcb2279a6"
  else
    url "https://install.speedtest.net/app/cli/ookla-speedtest-1.3.0-linux-x86_64.tgz"
    sha256 "e0ab79b62393c1d8950ac35cbf49385544b7bc515b6d2c354475dbccca055a7d"
  end

  def install
    bin.install "./speedtest"
    man.mkpath
    man5.install "./speedtest.5"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/speedtest --version")
  end
end

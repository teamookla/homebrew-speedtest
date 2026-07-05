class Speedtest < Formula
  desc "Ookla Speedtest"
  homepage "https://speedtest.net/apps/cli"
  version "1.2.0"

  if OS.mac?
    url "https://install.speedtest.net/app/cli/ookla-speedtest-1.2.0-macosx-universal.tgz"
    sha256 "c9f8192149ebc88f8699998cecab1ce144144045907ece6f53cf50877f4de66f"
  end

  if OS.linux? && Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
    url "https://install.speedtest.net/app/cli/ookla-speedtest-1.2.0-linux-aarch64.tgz"
    sha256 "3953d231da3783e2bf8904b6dd72767c5c6e533e163d3742fd0437affa431bd3"
  end

  if OS.linux? && Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
    url "https://install.speedtest.net/app/cli/ookla-speedtest-1.2.0-linux-x86_64.tgz"
    sha256 "5690596c54ff9bed63fa3732f818a05dbc2db19ad36ed68f21ca5f64d5cfeeb7"
  end

  def install
    bin.install "./speedtest"
    man.mkpath
    man5.install "./speedtest.5"
  end

  test do
    assert_match /\b1\.2\.0\b/, shell_output("#{bin}/speedtest --version")
  end
end

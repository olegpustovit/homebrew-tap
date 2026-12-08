class AgentpackComputer < Formula
  desc "Native macOS workspace for people and agents"
  homepage "https://github.com/olegpustovit/agentpack-computer"
  url "https://github.com/olegpustovit/homebrew-tap/releases/download/agentpack-computer-v0.1.4/agentpack-computer-0.1.4-arm64-macos.tar.xz"
  version "0.1.4"
  sha256 "82cdafb65d878a64432766b62fcc65b0362301ff889e582601aa7d54381d5179"

  depends_on arch: :arm64
  depends_on macos: :tahoe

  preserve_rpath
  skip_clean "libexec/AgentPack Computer.app"

  def install
    system "/usr/bin/ditto", "--noclone", "--hfsCompression", "AgentPack Computer.app", libexec/"AgentPack Computer.app"
    pkgshare.install "licenses"
    bin.install "agentpack-computer-mcp"
    executable = libexec/"AgentPack Computer.app/Contents/MacOS/AgentPack Computer"
    (bin/"agentpack-computer").write_env_script executable, {}
  end

  test do
    system "codesign", "--verify", "--deep", "--strict", libexec/"AgentPack Computer.app"
    assert_match "--headless", shell_output("#{bin}/agentpack-computer --help")
    assert_match "--socket", shell_output("#{bin}/agentpack-computer-mcp 2>&1", 1)
  end
end

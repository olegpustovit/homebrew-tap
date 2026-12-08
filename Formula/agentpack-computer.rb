class AgentpackComputer < Formula
  desc "Native macOS workspace for people and agents"
  homepage "https://github.com/olegpustovit/agentpack-computer"
  url "https://github.com/olegpustovit/homebrew-tap/releases/download/agentpack-computer-v0.1.2/agentpack-computer-0.1.2-arm64-macos.tar.xz"
  version "0.1.2"
  sha256 "36e52709ba0e268f955442240195e1a86a4797ebd8bfa37b4d1208b540248cef"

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

class PunkRecords < Formula
  include Language::Python::Virtualenv

  desc "Sync AI agent memories (CLAUDE.md, AGENTS.md, rules) across machines"
  homepage "https://github.com/gablooge/punk-records"
  url "https://files.pythonhosted.org/packages/57/b6/fb4a64bb459a8d6437ae3015f7295279ad7b8ab533a14a9d00f8d74eed29/punk_records-0.7.0.tar.gz"
  sha256 "c3979a54d8116bf79287d2cc41cf5ba56cb693e410f8d390d0f78ae4592ee61a"
  license "MIT"

  depends_on "python@3.15"

  def install
    virtualenv_install_with_resources
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/punk --version")

    ENV["HOME"] = testpath
    ENV["GIT_CONFIG_GLOBAL"] = testpath/"gitconfig"
    touch testpath/"gitconfig"
    system bin/"punk", "--home", testpath/"store", "init", "--no-global", "--machine", "brew"
    (testpath/"app").mkpath
    (testpath/"app/CLAUDE.md").write "- run tests with make test\n"
    system bin/"punk", "--home", testpath/"store", "track", testpath/"app", "--id", "local/app"
    system bin/"punk", "--home", testpath/"store", "save"
    assert_match "make test", shell_output("#{bin}/punk --home #{testpath}/store show local/app CLAUDE.md")
  end
end

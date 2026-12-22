class Deskuptime < Formula
  desc "Website uptime monitor CLI: uptime, SSL expiry and content checks"
  homepage "https://github.com/mahope/deskuptime"
  url "https://github.com/mahope/deskuptime/releases/download/v0.2.9-cli/deskuptime-0.2.9.tar.gz"
  sha256 "0e4d6d058eb231f086b8af7cc318a6db7a96e3e14028d97ea3415fc12a0d8d85"
  license "MIT"

  depends_on "node"

  def install
    libexec.install "src"
    libexec.install "package.json", "LICENSE", "README.md"
    chmod 0555, libexec/"src/cli.js"
    (bin/"deskuptime").write <<~RUBY
      #!/usr/bin/env bash
      exec node #{libexec}/src/cli.js "$@"
    RUBY
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/deskuptime --version")
  end
end

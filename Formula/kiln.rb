class Kiln < Formula
  desc "Build, test and ship mobile apps from your own Mac, with a web UI"
  homepage "https://www.npmjs.com/package/kiln-ci"
  url "https://registry.npmjs.org/kiln-ci/-/kiln-ci-0.16.0.tgz"
  sha256 "a66a6d08c4a3340e09dbe4ca0e11482eef07c7254bd17b1867359ad8bdff854f"
  license "MIT"

  depends_on "node"

  def install
    system "npm", "install", *std_npm_args
    bin.install_symlink libexec.glob("bin/*")
  end

  def caveats
    <<~EOS
      Start Kiln and open it in your browser:
        kiln

      To keep it running in the background from login:
        kiln service install
    EOS
  end

  test do
    assert_match "Kiln: build, test and ship apps", shell_output("#{bin}/kiln help")
    (testpath/"kiln.yml").write <<~YAML
      pipelines:
        checks:
          steps:
            - run: echo ok
    YAML
    system "git", "init", "-q"
    ENV["KILN_HOME"] = testpath/".kiln"
    assert_match "Added", shell_output("#{bin}/kiln add #{testpath}")
  end
end

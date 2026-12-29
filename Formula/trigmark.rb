class Trigmark < Formula
  desc "Code intelligence for Ruby and Rails repositories, from a local index"
  homepage "https://github.com/trigmark/homebrew-tap"
  url "https://github.com/trigmark/homebrew-tap/releases/download/trigmark-0.1.0/trigmark-0.1.0-aarch64-apple-darwin.tar.gz"
  version "0.1.0"
  sha256 "4340cdde6ec5592dfc34f79bca7e3e022b675360fbaf2994e707791c8353cae5"
  license :cannot_represent
  depends_on arch: :arm64
  depends_on macos: :tahoe

  def install
    bin.install "bin/trigmark"
    # Each by its name: a pattern for every file leaves out those that begin with a dot.
    pkgshare.install "LICENCE", "NOTICE", "licences", ".claude-plugin", "plugin"
  end

  test do
    assert_equal "trigmark #{version}\n", shell_output("#{bin}/trigmark --version")

    (testpath/"tree/pear.rb").write "class Pear\nend\n"
    (testpath/"tree/basket.rb").write "class Basket\n  FRUIT = Pear\nend\n"
    cd testpath/"tree" do
      system bin/"trigmark", "index"
      answer = shell_output("#{bin}/trigmark symbol Pear --include references")
      # The line after these holds the time the index was built.
      assert_equal <<~EOS, answer.lines.first(3).join
        symbol Pear: 1 entity in 1 context, 1 reference
        pear.rb:1-2  class Pear  [/loose] exact
        basket.rb:2-2  alias Pear of Basket::FRUIT  [/loose] resolved
      EOS
    end
  end
end

class Patholog < Formula
  desc "Diagnose, explain, clean, and safely repair PATH behavior"
  homepage "https://techouse.github.io/patholog/"
  url "https://github.com/techouse/patholog/archive/refs/tags/v1.0.1.tar.gz"
  sha256 "37cff6a688263c5e40160d8a305eaf1287fd1b4c3d91bef50737a7f45be9b222"
  license "BSD-3-Clause"
  head "https://github.com/techouse/patholog.git", branch: "main"

  depends_on "rust" => :build

  def install
    system "cargo", "install", *std_cargo_args(path: ".")

    generate_completions_from_executable(bin/"patholog", "completions")
  end

  test do
    assert_match "patholog #{version}", shell_output("#{bin}/patholog --version")
    assert_match '"score"', shell_output("#{bin}/patholog health --json")
  end
end

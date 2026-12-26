class HlsAnalyzer < Formula
  desc "Check HLS video streams against the specification"
  homepage "https://hls-ai-analyzer.com"
  url "https://github.com/serrss/hls-ai-analyzer/releases/download/v1.6.0/hls-analyzer.jar"
  sha256 "18692360835c4f1ad52fb73a707df014afa8d97b1ec2398fa0b2d2886a7b4e68"
  license "Apache-2.0"

  livecheck do
    url :stable
    strategy :github_latest
  end

  depends_on "ffmpeg"
  depends_on "openjdk"

  def install
    libexec.install "hls-analyzer.jar"
    bin.write_jar_script libexec/"hls-analyzer.jar", "hls-analyzer"
  end

  test do
    (testpath/"bad.m3u8").write <<~EOS
      #EXTM3U
      #EXT-X-VERSION:3
      #EXT-X-TARGETDURATION:6
      #EXTINF:9.5,
      1.ts
      #EXT-X-ENDLIST
    EOS
    assert_match version.to_s, shell_output("#{bin}/hls-analyzer --version")
    assert_match "EXTINF_EXCEEDS_TARGET", shell_output("#{bin}/hls-analyzer --no-ai --segments 0 bad.m3u8", 1)
  end
end

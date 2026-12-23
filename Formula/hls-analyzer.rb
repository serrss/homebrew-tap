class HlsAnalyzer < Formula
  desc "Check HLS video streams against the specification"
  homepage "https://hls-ai-analyzer.com"
  url "https://github.com/serrss/hls-ai-analyzer/releases/download/v1.0.0-rc.1/hls-analyzer.jar"
  sha256 "4a664db21d3aa6c407d656745e2c34008571e4e2d3a477a11b72431bd8f02bde"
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

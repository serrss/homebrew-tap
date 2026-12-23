class HlsAnalyzer < Formula
  desc "Check HLS video streams against the specification"
  homepage "https://hls-ai-analyzer.com"
  url "https://github.com/serrss/hls-ai-analyzer/releases/download/v1.0.1/hls-analyzer.jar"
  sha256 "d6d0b7b918aaa472bcbfb6a17eb21495938c32b202ddd37b73c7a2347dad9c55"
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

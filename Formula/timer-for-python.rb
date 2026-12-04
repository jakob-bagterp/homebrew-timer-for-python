class TimerForPython < Formula
  include Language::Python::Virtualenv

  desc "Makes it easy to measure time and performance of Python programs"
  homepage "https://github.com/jakob-bagterp/timer-for-python"
  url "https://github.com/jakob-bagterp/timer-for-python/releases/download/v0.9.13/timer_for_python-0.9.13.tar.gz"
  sha256 "1ffc113cd2f66fbbb21e40e07284263542c9071234f857734a39eed38be19c4b"
  license "MIT"

  depends_on "python@3.11"

  def python3
    "python3.11"
  end

  resource "colorist" do
    url "https://files.pythonhosted.org/packages/4b/b2/cbfae481d443cf5a62a6ead2985a892e3840b6a9eef0c1faa36261f9e09f/colorist-1.8.15.tar.gz"
    sha256 "c97bdaa468721703630b95e181c5460d974ea45f6d169b9527f7ec5af950ad87"
  end

  def install
    venv = virtualenv_create(libexec, python3)
    venv.pip_install resources
    venv.pip_install buildpath

    # Point python@3.11 at the virtualenv, so `import timer` works without clashing with other formulae.
    site_packages = Language::Python.site_packages(python3)
    (prefix/site_packages/"homebrew-timer-for-python.pth").write "#{libexec}/#{site_packages}\n"
  end

  test do
    system python3, "-c", "from timer import Timer; timer = Timer(); timer.start(); timer.stop()"
  end
end

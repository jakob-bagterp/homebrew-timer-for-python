class TimerForPython < Formula
  include Language::Python::Virtualenv

  desc "Makes it easy to measure time and performance of Python programs"
  homepage "https://github.com/jakob-bagterp/timer-for-python"
  url "https://github.com/jakob-bagterp/timer-for-python/releases/download/v0.9.14/timer_for_python-0.9.14.tar.gz"
  sha256 "2ee3ccd72e8413b5638a87a955c5b5e1dfa62fcb45998c0878ce255f76c59118"
  license "MIT"

  depends_on "python@3.11"

  def python3
    "python3.11"
  end

  resource "colorist" do
    url "https://files.pythonhosted.org/packages/ac/12/5590c2c784deef6ba21d86ba67a13e8a941d171d38c797abcb6bc78e9b45/colorist-1.8.16.tar.gz"
    sha256 "1b3c66e5bab1742b2a4ae06be92db38270678297219332f6982aeedcf058f070"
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

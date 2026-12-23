"""Run every test:  python run_tests.py   (uses a throw-away home folder so your own ~/.vlogcraft is untouched)"""
import os, subprocess, sys, tempfile
here = os.path.dirname(os.path.abspath(__file__))
env = dict(os.environ, HOME=tempfile.mkdtemp(), USERPROFILE=tempfile.mkdtemp(), QT_QPA_PLATFORM="offscreen")
bad = []
for t in ("test_pipeline", "test_variants", "test_effects", "test_template_security", "test_gui", "test_new_ui"):
    print("== " + t, flush=True)
    if subprocess.run([sys.executable, os.path.join(here, "tests", t + ".py")], env=env).returncode:
        bad.append(t)
print("FAILED: " + ", ".join(bad) if bad else "ALL TESTS PASSED")
sys.exit(1 if bad else 0)

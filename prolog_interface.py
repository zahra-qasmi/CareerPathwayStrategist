import subprocess
import os
import tempfile


class PrologInterface:
    """Handles all communication with SWI-Prolog."""
    
    def __init__(self, prolog_path="swipl"):
        self.prolog_path = prolog_path
    
    def _find_swipl(self):
        candidates = [
            "swipl",
            r"D:\swipl\bin\swipl.exe",
            r"C:\Program Files\swipl\bin\swipl.exe",
            r"C:\Program Files (x86)\swipl\bin\swipl.exe",
            "/usr/bin/swipl",
            "/usr/local/bin/swipl",
        ]
        for p in candidates:
            try:
                r = subprocess.run([p, "--version"], capture_output=True, timeout=5)
                if r.returncode == 0:
                    return p
            except Exception:
                continue
        return "swipl"
    
    def detect_prolog(self):
        """Auto-detect SWI-Prolog installation."""
        self.prolog_path = self._find_swipl()
        return self.prolog_path
    
    def _user_facts(self, selected_skills, selected_traits, budget, industry, work_pref, priority) -> list:
        """Assert all user selections so Prolog can use them."""
        lines = []
        for s in selected_skills:
            lines.append(f":- assertz(has_skill(user, {s})).")
        for t in selected_traits:
            lines.append(f":- assertz(has_trait(user, {t})).")
        lines.append(f":- assertz(has_budget(user, {budget})).")
        lines.append(f":- assertz(has_industry(user, {industry})).")
        lines.append(f":- assertz(has_work_pref(user, {work_pref})).")
        lines.append(f":- assertz(has_priority(user, {priority})).")
        return lines
    
    def run_goal(self, goal: str, kb: str, selected_skills, selected_traits, 
                 budget, industry, work_pref, priority) -> str:
        """Write a temp .pl file, run SWI-Prolog, return stdout."""
        script_dir = os.path.dirname(os.path.abspath(__file__))
        kb_path = os.path.join(script_dir, kb)
        if not os.path.exists(kb_path):
            return f"ERROR: {kb} not found in {script_dir}"

        kb_posix = kb_path.replace("\\", "/")
        tmp_path = None
        try:
            with tempfile.NamedTemporaryFile(mode='w', suffix='.pl',
                                             delete=False, encoding='utf-8') as tmp:
                tmp.write(f":- consult('{kb_posix}').\n")
                for ln in self._user_facts(selected_skills, selected_traits, 
                                          budget, industry, work_pref, priority):
                    tmp.write(ln + "\n")
                tmp.write(f":- {goal}\n")
                tmp_path = tmp.name

            cmd = [self.prolog_path, "-q", "-t", "halt", "-s", tmp_path]
            res = subprocess.run(cmd, capture_output=True, text=True, timeout=30)
            out = res.stdout.strip()
            if not out:
                err = [l for l in res.stderr.strip().splitlines()
                       if l and "SWI-Prolog" not in l and not l.startswith("Welcome")]
                out = "\n".join(err)
            return out or "[]"
        except subprocess.TimeoutExpired:
            return "ERROR: Prolog query timed out (>30 s)."
        except FileNotFoundError:
            return ("ERROR: SWI-Prolog not found.\n"
                    "Install from https://www.swi-prolog.org/download/stable\n"
                    "then restart.")
        except Exception as exc:
            return f"ERROR: {exc}"
        finally:
            if tmp_path and os.path.exists(tmp_path):
                os.unlink(tmp_path)
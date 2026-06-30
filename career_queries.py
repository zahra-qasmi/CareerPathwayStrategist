from constants import DEGREE_NAMES, CAREER_NAMES


class CareerQueries:
    """Handles all career-related Prolog queries and result parsing."""
    
    def __init__(self, prolog_interface, user_state):
        self.prolog = prolog_interface
        self.state = user_state
    
    def _get_user_data(self):
        """Extract user state for Prolog queries."""
        return (self.state.selected_skills, self.state.selected_traits,
                self.state.budget.get(), self.state.industry.get(),
                self.state.work_pref.get(), self.state.priority.get())
    
    def find_best_career(self) -> str:
        """Score every career using match_score (skills + traits + budget + industry)."""
        goal = (
            "findall(S-C, (career(C), match_score(user, C, S)), Pairs), "
            "msort(Pairs, Sorted), "
            "last(Sorted, _-Best), "
            "writeln(Best), halt."
        )
        raw = self.prolog.run_goal(goal, "career_planner.pl", *self._get_user_data()).strip()
        if raw.startswith("ERROR") or not raw or raw == "[]":
            return "software_engineer"
        lines = [l.strip() for l in raw.splitlines()
                 if l.strip() and not l.startswith("ERROR")]
        return lines[-1] if lines else "software_engineer"
    
    def _query_degree(self, career: str) -> str:
        """Returns the required degree for the given career directly from Prolog."""
        goal = (
            f"(requires_degree({career}, Deg) -> "
            f"  writeln(Deg) ; writeln(none)), halt."
        )
        raw = self.prolog.run_goal(goal, "career_planner.pl", *self._get_user_data()).strip()
        if raw.startswith("ERROR") or raw in ("", "none"):
            return "Not specified"
        first = raw.splitlines()[0].strip()
        return DEGREE_NAMES.get(first) or first.replace('_', ' ').title()
    
    def _query_certs(self, career: str) -> str:
        """Uses cert_info/3 to return name + duration for each required certification."""
        goal = (
            f"findall(Name-Dur, "
            f"  (requires_cert({career}, CertAtom), cert_info(CertAtom, Name, Dur)), "
            f"Pairs), "
            f"(Pairs = [] -> writeln(none) ; "
            f"  maplist([N-D]>>(format(atom(X), '~w (~w)', [N, D]), writeln(X)), Pairs)), "
            f"halt."
        )
        raw = self.prolog.run_goal(goal, "career_planner.pl", *self._get_user_data()).strip()
        if raw.startswith("ERROR") or raw in ("", "none"):
            return "None required"
        lines = [l.strip() for l in raw.splitlines()
                 if l.strip() and l.strip() != "none"]
        return " | ".join(lines) if lines else "None required"
    
    def _query_salary(self, career: str) -> tuple:
        goal = (
            f"(salary({career}, entry, E) -> writeln(E) ; writeln(na)), "
            f"(salary({career}, mid,   M) -> writeln(M) ; writeln(na)), "
            f"(salary({career}, senior,S) -> writeln(S) ; writeln(na)), "
            f"(salary({career}, lead,  L) -> writeln(L) ; writeln(na)), "
            f"halt."
        )
        raw = self.prolog.run_goal(goal, "career_planner.pl", *self._get_user_data()).strip()
        lines = [l.strip() for l in raw.splitlines() if l.strip()]

        def _fmt(v):
            v = v.strip()
            if v == 'na' or not v:
                return 'N/A'
            try:
                return f"{int(v):,}"
            except ValueError:
                return v

        while len(lines) < 4:
            lines.append('na')
        return (_fmt(lines[0]), _fmt(lines[1]), _fmt(lines[2]), _fmt(lines[3]))
    
    def _query_progression(self, career: str) -> str:
        goal = (
            f"findall(Y-R, progression({career}, Y, R), Ps), "
            f"(Ps = [] -> writeln(none) ; "
            f"  maplist([Yr-Ro]>>(format(atom(X),'~w: ~w',[Yr,Ro]), writeln(X)), Ps)), "
            f"halt."
        )
        raw = self.prolog.run_goal(goal, "career_planner.pl", *self._get_user_data()).strip()
        if raw.startswith("ERROR") or raw in ("", "none"):
            return "No data"
        lines = [l.strip() for l in raw.splitlines()
                 if l.strip() and l.strip() != "none"]
        return " → ".join(lines) if lines else "No data"
    
    def _query_missing(self, career: str) -> str:
        goal = (
            f"findall(Sk, (requires_skill({career}, Sk), \\+ has_skill(user, Sk)), Miss), "
            f"(Miss = [] -> writeln(none) ; "
            f"  atomic_list_concat(Miss, ', ', ML), writeln(ML)), "
            f"halt."
        )
        raw = self.prolog.run_goal(goal, "career_planner.pl", *self._get_user_data()).strip()
        if raw.startswith("ERROR") or raw in ("", "none"):
            return "None – you're well prepared!"
        lines = [l.strip() for l in raw.splitlines()
                 if l.strip() and l.strip() != "none"]
        return ", ".join(lines) if lines else "None – you're well prepared!"
    
    def _query_internships(self, career: str) -> str:
        goal = (
            f"findall(C-R-D, internship({career}, C, R, D), Interns), "
            f"(Interns = [] -> writeln(none) ; "
            f"  maplist([Co-Ro-Du]>>(format(atom(X),'~w — ~w (~w)',[Co,Ro,Du]), writeln(X)), Interns)), "
            f"halt."
        )
        raw = self.prolog.run_goal(goal, "career_planner.pl", *self._get_user_data()).strip()
        if raw.startswith("ERROR") or raw in ("", "none"):
            return "None listed"
        lines = [l.strip() for l in raw.splitlines()
                 if l.strip() and l.strip() != "none"]
        return " | ".join(lines) if lines else "None listed"
    
    def _query_alternatives(self, career: str) -> list:
        """Get alternative careers in the same industry, sorted by score, top 3."""
        goal = (
            f"alternative_careers(user, {career}, Alts), "
            f"(Alts = [] -> writeln(none) ; maplist(writeln, Alts)), "
            f"halt."
        )
        raw = self.prolog.run_goal(goal, "career_planner.pl", *self._get_user_data()).strip()

        alts = []
        if not raw.startswith("ERROR") and raw not in ("", "none", "[]"):
            for line in raw.splitlines():
                line = line.strip()
                if line and line != "none" and not line.startswith("ERROR"):
                    alts.append(line)

        # Deduplicate, exclude primary career, limit to 3
        seen = set()
        unique_alts = []
        for a in alts:
            if a not in seen and a != career:
                seen.add(a)
                unique_alts.append(a)
        return unique_alts[:3]
    
    def get_career_details(self, career: str) -> dict:
        """Run 7 independent queries – failure in one never kills the others."""
        entry, mid, senior, lead = self._query_salary(career)
        return {
            'degree':         self._query_degree(career),
            'entry_salary':   entry,
            'mid_salary':     mid,
            'senior_salary':  senior,
            'lead_salary':    lead,
            'certifications': self._query_certs(career),
            'progression':    self._query_progression(career),
            'missing_skills': self._query_missing(career),
            'internships':    self._query_internships(career),
            'alternatives':   self._query_alternatives(career),
        }
    
    @staticmethod
    def fmt_career(c: str) -> str:
        return CAREER_NAMES.get(c, c.replace('_', ' ').title())
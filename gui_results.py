import tkinter as tk
from tkinter import messagebox, ttk
from datetime import datetime
from theme import CyberpunkTheme
from career_queries import CareerQueries


class ResultsScreen:
    """Results screen showing career recommendations."""
    
    def __init__(self, root, user_state, career_queries, show_questions_callback, exit_callback):
        self.root = root
        self.C = CyberpunkTheme.C
        self.state = user_state
        self.queries = career_queries
        self.show_questions_callback = show_questions_callback
        self.exit_callback = exit_callback
    
    def show(self):
        if not self.state.selected_skills:
            messagebox.showwarning("NO SKILLS SELECTED",
                                   "⚠ Please select at least one skill by clicking a pill.")
            return

        loading = tk.Toplevel(self.root)
        loading.title("ANALYZING...")
        loading.geometry("400x130")
        loading.configure(bg=self.C['bg'])
        loading.grab_set()

        tk.Label(loading, text="⬡  ANALYZING YOUR PROFILE...",
                 font=("Calibri", 14, "bold"), bg=self.C['bg'],
                 fg=self.C['green']).pack(pady=15)

        style = ttk.Style()
        style.theme_use('clam')
        style.configure("Horizontal.TProgressbar",
                        background=self.C['green'],
                        troughcolor=self.C['bg2'])
        pb = ttk.Progressbar(loading, mode='indeterminate', length=300,
                             style="Horizontal.TProgressbar")
        pb.pack(pady=10)
        pb.start()
        self.root.update()

        best = self.queries.find_best_career()
        dets = self.queries.get_career_details(best)
        loading.destroy()

        for w in self.root.winfo_children():
            w.destroy()

        outer = tk.Frame(self.root, bg=self.C['bg'])
        outer.pack(fill=tk.BOTH, expand=True)

        hdr = tk.Frame(outer, bg=self.C['card2'], height=66,
                       highlightbackground=self.C['border'], highlightthickness=2)
        hdr.pack(fill=tk.X)
        hdr.pack_propagate(False)
        tk.Label(hdr, text="⬡  YOUR CAREER PATHWAY RESULTS",
                 font=("Calibri", 17, "bold"),
                 bg=self.C['card2'], fg=self.C['green']).pack(side=tk.LEFT, padx=22)

        container, canvas, sf = self._create_scrollable_frame(outer)

        banner = tk.Frame(sf, bg=self.C['card'], padx=22, pady=20,
                          highlightbackground=self.C['green'], highlightthickness=2)
        banner.pack(fill=tk.X, padx=22, pady=(20, 6))
        tk.Label(banner, text="// PRIMARY RECOMMENDATION //",
                 font=("Calibri", 9), bg=self.C['card'],
                 fg=self.C['text2']).pack(anchor='w')
        tk.Label(banner, text=self.queries.fmt_career(best),
                 font=("Calibri", 22, "bold"),
                 bg=self.C['card'], fg=self.C['green']).pack(anchor='w', pady=(4, 0))

        # Profile summary
        profile_line = (
            f"Industry: {self.state.industry.get().replace('_', ' ').title()}  |  "
            f"Budget: {self.state.budget.get().replace('_', ' ').title()}  |  "
            f"Priority: {self.state.priority.get().replace('_', ' ').title()}"
        )
        tk.Label(banner, text=profile_line,
                 font=("Calibri", 9, "italic"), bg=self.C['card'],
                 fg=self.C['text2']).pack(anchor='w', pady=(2, 0))

        def add_row(parent, label, value, val_color=None):
            row = tk.Frame(parent, bg=parent.cget('bg'))
            row.pack(fill=tk.X, pady=3)
            tk.Label(row, text=label, font=("Calibri", 10, "bold"),
                     bg=parent.cget('bg'), fg=self.C['text2'],
                     width=24, anchor='w').pack(side=tk.LEFT)
            tk.Label(row, text=value, font=("Calibri", 10),
                     bg=parent.cget('bg'), fg=val_color or self.C['text'],
                     wraplength=680, justify=tk.LEFT).pack(side=tk.LEFT, padx=8)

        sec = self._section(sf, "📚  DEGREE TO PURSUE")
        add_row(sec, "Degree:", dets['degree'])

        sec = self._section(sf, "📜  CERTIFICATIONS NEEDED")
        add_row(sec, "Certs:", dets['certifications'])

        sec = self._section(sf, "💰  SALARY PROJECTIONS (PKR/MONTH)")
        add_row(sec, "Entry  (0-2 yrs):",   f"{dets['entry_salary']} PKR",  self.C['green'])
        add_row(sec, "Mid  (3-5 yrs):",     f"{dets['mid_salary']} PKR",    self.C['green'])
        add_row(sec, "Senior  (6-9 yrs):",  f"{dets['senior_salary']} PKR", self.C['green'])
        add_row(sec, "Lead  (10+ yrs):",    f"{dets['lead_salary']} PKR",   self.C['accent'])

        sec = self._section(sf, "📈  CAREER PROGRESSION")
        add_row(sec, "Path:", dets['progression'])

        sec = self._section(sf, "🔧  SKILL GAP ANALYSIS")
        have = ', '.join(s.replace('_', ' ').title() for s in sorted(self.state.selected_skills)[:18])
        if len(self.state.selected_skills) > 18:
            have += f"  …+{len(self.state.selected_skills)-18} more"
        add_row(sec, "✅  You have:", have, self.C['green'])
        missing = dets['missing_skills']
        mc = self.C['red'] if missing and missing != "None – you're well prepared!" else self.C['green']
        add_row(sec, "❌  Missing:", missing, mc)

        sec = self._section(sf, "🏢  INTERNSHIP OPPORTUNITIES")
        add_row(sec, "Opportunities:", dets['internships'])

        sec = self._section(sf, "🔄  ALTERNATIVE CAREERS")
        if dets['alternatives']:
            for i, alt in enumerate(dets['alternatives'], 1):
                add_row(sec, f"Option {i} :", self.queries.fmt_career(alt), self.C['blue'])
        else:
            add_row(sec, "Note:", "No close alternatives found", self.C['text2'])

        bf = tk.Frame(sf, bg=self.C['bg'])
        bf.pack(pady=30)
        self._green_btn(bf, "↺  NEW ASSESSMENT", self.show_questions_callback).pack(side=tk.LEFT, padx=8)
        self._red_btn(bf, "💾  EXPORT", lambda: self.export_results(best, dets)).pack(side=tk.LEFT, padx=8)
        self._secondary_btn(bf, "◼  EXIT", self.exit_callback).pack(side=tk.LEFT, padx=8)
    
    def export_results(self, career: str, dets: dict):
        try:
            fname = f"career_results_{datetime.now():%Y%m%d_%H%M%S}.txt"
            with open(fname, 'w', encoding='utf-8') as f:
                sep = "=" * 68 + "\n"
                f.write(sep)
                f.write("AI CAREER PATHWAY STRATEGIST — Personalised Results\n")
                f.write(f"Generated: {datetime.now()}\n")
                f.write(sep + "\n")
                f.write(f"PRIMARY CAREER    : {self.queries.fmt_career(career)}\n\n")
                f.write(f"INDUSTRY PREF     : {self.state.industry.get()}\n")
                f.write(f"BUDGET            : {self.state.budget.get()}\n")
                f.write(f"WORK PREFERENCE   : {self.state.work_pref.get()}\n")
                f.write(f"PRIORITY          : {self.state.priority.get()}\n\n")
                f.write(f"DEGREE TO PURSUE  : {dets['degree']}\n\n")
                f.write(f"CERTIFICATIONS    : {dets['certifications']}\n\n")
                f.write("SALARY PROJECTIONS:\n")
                for label, key in [("Entry",  "entry_salary"),
                                    ("Mid",    "mid_salary"),
                                    ("Senior", "senior_salary"),
                                    ("Lead",   "lead_salary")]:
                    f.write(f"  {label:<8}: {dets[key]} PKR\n")
                f.write(f"\nCAREER PROGRESSION:\n  {dets['progression']}\n\n")
                f.write("SKILLS YOU HAVE:\n")
                for s in sorted(self.state.selected_skills):
                    f.write(f"  • {s.replace('_', ' ').title()}\n")
                f.write("TRAITS YOU HAVE:\n")
                for t in sorted(self.state.selected_traits):
                    f.write(f"  • {t.replace('_', ' ').title()}\n")
                f.write(f"\nMISSING SKILLS    : {dets['missing_skills']}\n\n")
                f.write(f"INTERNSHIPS       : {dets['internships']}\n\n")
                f.write("ALTERNATIVE CAREERS:\n")
                for a in dets['alternatives']:
                    f.write(f"  • {self.queries.fmt_career(a)}\n")
                f.write("\n" + sep)
            messagebox.showinfo("Exported", f"Results saved to:\n{fname}")
        except Exception as exc:
            messagebox.showerror("Export Failed", str(exc))
    
    def _create_scrollable_frame(self, parent):
        container = tk.Frame(parent, bg=self.C['bg'])
        container.pack(fill=tk.BOTH, expand=True)

        canvas    = tk.Canvas(container, bg=self.C['bg'], highlightthickness=0)
        scrollbar = ttk.Scrollbar(container, orient=tk.VERTICAL, command=canvas.yview)
        scrollable_frame = tk.Frame(canvas, bg=self.C['bg'])

        scrollable_frame.bind(
            "<Configure>",
            lambda e: canvas.configure(scrollregion=canvas.bbox("all"))
        )

        canvas.create_window((0, 0), window=scrollable_frame, anchor="nw")
        canvas.configure(yscrollcommand=scrollbar.set)

        canvas.pack(side=tk.LEFT,  fill=tk.BOTH, expand=True)
        scrollbar.pack(side=tk.RIGHT, fill=tk.Y)

        def _on_mousewheel(event):
            canvas.yview_scroll(int(-1 * (event.delta / 120)), "units")

        canvas.bind_all("<MouseWheel>",  _on_mousewheel)
        canvas.bind_all("<Button-4>", lambda e: canvas.yview_scroll(-1, "units"))
        canvas.bind_all("<Button-5>", lambda e: canvas.yview_scroll(1,  "units"))
        canvas.bind("<Enter>", lambda e: canvas.focus_set())
        canvas.bind("<Leave>", lambda e: self.root.focus_set())

        return container, canvas, scrollable_frame
    
    def _section(self, parent, title: str) -> tk.Frame:
        outer = tk.Frame(parent, bg=self.C['border'], padx=2, pady=2)
        outer.pack(fill=tk.X, padx=22, pady=10)
        inner = tk.Frame(outer, bg=self.C['card'], padx=18, pady=14)
        inner.pack(fill=tk.X, padx=1, pady=1)

        title_frame = tk.Frame(inner, bg=self.C['card'])
        title_frame.pack(anchor='w', pady=(0, 8))
        tk.Frame(title_frame, bg=self.C['accent'], height=2, width=40).pack(side=tk.LEFT, padx=(0, 8))
        tk.Label(title_frame, text=title, font=("Calibri", 13, "bold"),
                 bg=self.C['card'], fg=self.C['accent']).pack(side=tk.LEFT)
        return inner
    
    def _green_btn(self, parent, text: str, cmd, width=None):
        kw = dict(text=text, command=cmd,
                  bg=self.C['btn_green'], fg='#000000',
                  font=("Calibri", 11, "bold"),
                  relief=tk.FLAT, cursor="hand2",
                  padx=26, pady=9, bd=2,
                  highlightbackground=self.C['green'],
                  highlightthickness=2)
        if width:
            kw['width'] = width
        btn = tk.Button(parent, **kw)
        btn.bind("<Enter>", lambda e: btn.config(bg='#00ff41', fg='#000000'))
        btn.bind("<Leave>", lambda e: btn.config(bg=self.C['btn_green'], fg='#000000'))
        return btn

    def _red_btn(self, parent, text: str, cmd, width=None):
        kw = dict(text=text, command=cmd,
                  bg=self.C['btn_red'], fg='#ffffff',
                  font=("Calibri", 11, "bold"),
                  relief=tk.FLAT, cursor="hand2",
                  padx=26, pady=9, bd=2,
                  highlightbackground=self.C['red'],
                  highlightthickness=2)
        if width:
            kw['width'] = width
        btn = tk.Button(parent, **kw)
        btn.bind("<Enter>", lambda e: btn.config(bg='#ff1744', fg='#ffffff'))
        btn.bind("<Leave>", lambda e: btn.config(bg=self.C['btn_red'], fg='#ffffff'))
        return btn

    def _secondary_btn(self, parent, text: str, cmd):
        btn = tk.Button(parent, text=text, command=cmd,
                        bg=self.C['card2'], fg=self.C['text2'],
                        font=("Calibri", 10), relief=tk.FLAT,
                        cursor="hand2", padx=22, pady=9, bd=0)
        btn.bind("<Enter>", lambda e: btn.config(fg=self.C['accent']))
        btn.bind("<Leave>", lambda e: btn.config(fg=self.C['text2']))
        return btn
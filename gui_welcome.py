import tkinter as tk
from theme import CyberpunkTheme


class WelcomeScreen:
    """Welcome screen of the application."""
    
    def __init__(self, root, show_questions_callback, exit_callback):
        self.root = root
        self.C = CyberpunkTheme.C
        self.show_questions_callback = show_questions_callback
        self.exit_callback = exit_callback
    
    def show(self):
        for w in self.root.winfo_children():
            w.destroy()

        frame = tk.Frame(self.root, bg=self.C['bg'])
        frame.pack(fill=tk.BOTH, expand=True)

        tk.Frame(frame, bg=self.C['bg'], height=60).pack()

        tk.Label(frame, text="⬡", font=("Calibri", 52),
                 bg=self.C['bg'], fg=self.C['accent']).pack()
        tk.Label(frame, text="CAREER PATHWAY STRATEGIST",
                 font=("Calibri", 22, "bold"),
                 bg=self.C['bg'], fg=self.C['text']).pack(pady=(6, 2))
        tk.Label(frame, text="Intelligent Career Guidance",
                 font=("Calibri", 12, "italic"),
                 bg=self.C['bg'], fg=self.C['text2']).pack()

        div_frame = tk.Frame(frame, bg=self.C['bg'])
        div_frame.pack(fill=tk.X, padx=120, pady=30)
        tk.Frame(div_frame, bg=self.C['red'],   height=2).pack(side=tk.LEFT, fill=tk.X, expand=True, padx=(0, 10))
        tk.Frame(div_frame, bg=self.C['green'], height=2).pack(side=tk.LEFT, fill=tk.X, expand=True, padx=(0, 10))
        tk.Frame(div_frame, bg=self.C['blue'],  height=2).pack(side=tk.LEFT, fill=tk.X, expand=True)

        info = tk.Frame(frame, bg=self.C['card'], padx=40, pady=22,
                        highlightbackground=self.C['border'], highlightthickness=2)
        info.pack()
        items = [
            ("60+",  "Careers Across 15+ Industries"),
            ("100+", "Skills & Personality Traits"),
            ("PKR",  "Salary Projections (Entry → Lead)"),
            ("⬡",   "Certification & Internship Roadmaps"),
        ]
        for ic, desc in items:
            row = tk.Frame(info, bg=self.C['card'])
            row.pack(anchor='w', pady=3)
            tk.Label(row, text=f"  {ic}", font=("Calibri", 11, "bold"),
                     bg=self.C['card'], fg=self.C['accent'], width=6).pack(side=tk.LEFT)
            tk.Label(row, text=desc, font=("Calibri", 11),
                     bg=self.C['card'], fg=self.C['green']).pack(side=tk.LEFT)

        tk.Frame(frame, bg=self.C['bg'], height=30).pack()

        btn_row = tk.Frame(frame, bg=self.C['bg'])
        btn_row.pack()
        self._green_btn(btn_row, "▶  BEGIN ASSESSMENT", self.show_questions_callback).pack(side=tk.LEFT, padx=8)
        self._red_btn(btn_row, "◼  EXIT", self.exit_callback).pack(side=tk.LEFT, padx=8)
    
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
import tkinter as tk
from tkinter import ttk
from constants import ALL_SKILLS, ALL_TRAITS
from theme import CyberpunkTheme


class QuestionsScreen:
    """Questions wizard screen for skill/trait selection and preferences."""
    
    def __init__(self, root, user_state, show_results_callback, show_welcome_callback, exit_callback):
        self.root = root
        self.C = CyberpunkTheme.C
        self.state = user_state
        self.show_results_callback = show_results_callback
        self.show_welcome_callback = show_welcome_callback
        self.exit_callback = exit_callback
        
        self._skill_pills: dict = {}
        self._trait_pills: dict = {}
        self.skill_page = 0
        self.trait_page = 0
        self.ITEMS_PER_PAGE = 10
    
    def show(self):
        for w in self.root.winfo_children():
            w.destroy()

        self._skill_pills.clear()
        self._trait_pills.clear()
        self.skill_page = 0
        self.trait_page = 0

        outer = tk.Frame(self.root, bg=self.C['bg'])
        outer.pack(fill=tk.BOTH, expand=True)
        outer.grid_rowconfigure(0, weight=1)
        outer.grid_columnconfigure(0, weight=1)

        hdr = tk.Frame(outer, bg=self.C['card2'], height=56,
                       highlightbackground=self.C['border'], highlightthickness=2)
        hdr.pack(fill=tk.X)
        hdr.pack_propagate(False)
        tk.Label(hdr, text="⬡  CAREER PATHWAY STRATEGIST",
                 font=("Calibri", 15, "bold"),
                 bg=self.C['card2'], fg=self.C['accent']).pack(side=tk.LEFT, padx=20)
        self._secondary_btn(hdr, "⟵ Home", self.show_welcome_callback).pack(side=tk.RIGHT, padx=15, pady=8)

        main_content = tk.Frame(outer, bg=self.C['bg'])
        main_content.pack(fill=tk.BOTH, expand=True, padx=10, pady=10)
        main_content.grid_rowconfigure(0, weight=1)
        main_content.grid_columnconfigure(0, weight=1)
        main_content.grid_columnconfigure(1, weight=1)
        main_content.grid_columnconfigure(2, weight=1)

        left_col  = tk.Frame(main_content, bg=self.C['bg'])
        left_col.grid(row=0, column=0, sticky='nsew', padx=(0, 5))
        mid_col   = tk.Frame(main_content, bg=self.C['bg'])
        mid_col.grid(row=0, column=1, sticky='nsew', padx=5)
        right_col = tk.Frame(main_content, bg=self.C['bg'])
        right_col.grid(row=0, column=2, sticky='nsew', padx=(5, 0))

        # ── Step 1: Skills ────────────────────────────────────────────────
        s1_container, s1_canvas, s1_frame = self._create_scrollable_frame(left_col)
        s1 = self._section(s1_frame, "❶  SELECT INTERESTS")

        search_nav_frame = tk.Frame(s1, bg=self.C['card'])
        search_nav_frame.pack(fill=tk.X, pady=(0, 10))

        sk_search_var = tk.StringVar()
        se = tk.Entry(search_nav_frame, textvariable=sk_search_var,
                      bg=self.C['bg2'], fg=self.C['text'],
                      insertbackground=self.C['green'],
                      font=("Calibri", 10), relief=tk.FLAT,
                      highlightthickness=2,
                      highlightbackground=self.C['border'],
                      highlightcolor=self.C['green'])
        se.pack(side=tk.LEFT, fill=tk.X, expand=True, ipady=8, padx=(0, 5))

        nav_btn_frame = tk.Frame(search_nav_frame, bg=self.C['card'])
        nav_btn_frame.pack(side=tk.RIGHT)

        tk.Button(nav_btn_frame, text="◀",
                  command=lambda: self._change_skill_page(-1, sk_search_var.get()),
                  bg=self.C['card2'], fg=self.C['accent'],
                  font=("Calibri", 12, "bold"), relief=tk.FLAT,
                  cursor="hand2", padx=12, pady=6,
                  highlightbackground=self.C['border'], highlightthickness=1
                  ).pack(side=tk.LEFT, padx=2)
        tk.Button(nav_btn_frame, text="▶",
                  command=lambda: self._change_skill_page(1, sk_search_var.get()),
                  bg=self.C['card2'], fg=self.C['green'],
                  font=("Calibri", 12, "bold"), relief=tk.FLAT,
                  cursor="hand2", padx=12, pady=6,
                  highlightbackground=self.C['border'], highlightthickness=1
                  ).pack(side=tk.LEFT, padx=2)

        skill_pill_frame = tk.Frame(s1, bg=self.C['card'])
        skill_pill_frame.pack(fill=tk.BOTH, expand=True)

        self.skill_page_label = tk.Label(s1, text="", font=("Calibri", 9),
                                         bg=self.C['card'], fg=self.C['text2'])
        self.skill_page_label.pack(anchor='w', pady=(5, 0))
        self.skill_count_label = tk.Label(s1, text="", font=("Calibri", 9, "bold"),
                                          bg=self.C['card'], fg=self.C['green'])
        self.skill_count_label.pack(anchor='w', pady=(2, 0))

        self.skill_pill_frame = skill_pill_frame
        self.skill_search_var = sk_search_var

        def _render_skills(*args):
            for w in skill_pill_frame.winfo_children():
                w.destroy()
            self._skill_pills.clear()

            filter_str = sk_search_var.get()
            filtered = [s for s in ALL_SKILLS if filter_str.lower() in s.lower()]

            total_pages = max(1, (len(filtered) + self.ITEMS_PER_PAGE - 1) // self.ITEMS_PER_PAGE)
            if self.skill_page >= total_pages:
                self.skill_page = total_pages - 1
            if self.skill_page < 0:
                self.skill_page = 0

            start_idx = self.skill_page * self.ITEMS_PER_PAGE
            shown = filtered[start_idx: start_idx + self.ITEMS_PER_PAGE]

            self.skill_page_label.config(
                text=f"Page {self.skill_page+1}/{total_pages} | {len(shown)} of {len(filtered)} skills")
            self.skill_count_label.config(
                text=f"⬤ {len(self.state.selected_skills)} skill(s) selected")

            for idx, skill in enumerate(shown):
                active = skill in self.state.selected_skills
                self._add_pill(skill_pill_frame, skill, active,
                               self._skill_pills, self.state.selected_skills, idx)

        sk_search_var.trace('w', _render_skills)
        _render_skills()

        # ── Step 2: Traits ────────────────────────────────────────────────
        s2_container, s2_canvas, s2_frame = self._create_scrollable_frame(mid_col)
        s2 = self._section(s2_frame, "❷  SELECT TRAITS")

        search_nav_frame2 = tk.Frame(s2, bg=self.C['card'])
        search_nav_frame2.pack(fill=tk.X, pady=(0, 10))

        tr_search_var = tk.StringVar()
        te = tk.Entry(search_nav_frame2, textvariable=tr_search_var,
                      bg=self.C['bg2'], fg=self.C['text'],
                      insertbackground=self.C['blue'],
                      font=("Calibri", 10), relief=tk.FLAT,
                      highlightthickness=2,
                      highlightbackground=self.C['border'],
                      highlightcolor=self.C['blue'])
        te.pack(side=tk.LEFT, fill=tk.X, expand=True, ipady=8, padx=(0, 5))

        nav_btn_frame2 = tk.Frame(search_nav_frame2, bg=self.C['card'])
        nav_btn_frame2.pack(side=tk.RIGHT)

        tk.Button(nav_btn_frame2, text="◀",
                  command=lambda: self._change_trait_page(-1, tr_search_var.get()),
                  bg=self.C['card2'], fg=self.C['accent'],
                  font=("Calibri", 12, "bold"), relief=tk.FLAT,
                  cursor="hand2", padx=12, pady=6,
                  highlightbackground=self.C['border'], highlightthickness=1
                  ).pack(side=tk.LEFT, padx=2)
        tk.Button(nav_btn_frame2, text="▶",
                  command=lambda: self._change_trait_page(1, tr_search_var.get()),
                  bg=self.C['card2'], fg=self.C['green'],
                  font=("Calibri", 12, "bold"), relief=tk.FLAT,
                  cursor="hand2", padx=12, pady=6,
                  highlightbackground=self.C['border'], highlightthickness=1
                  ).pack(side=tk.LEFT, padx=2)

        trait_pill_frame = tk.Frame(s2, bg=self.C['card'])
        trait_pill_frame.pack(fill=tk.BOTH, expand=True)

        self.trait_page_label = tk.Label(s2, text="", font=("Calibri", 9),
                                         bg=self.C['card'], fg=self.C['text2'])
        self.trait_page_label.pack(anchor='w', pady=(5, 0))
        self.trait_count_label = tk.Label(s2, text="", font=("Calibri", 9, "bold"),
                                          bg=self.C['card'], fg=self.C['blue'])
        self.trait_count_label.pack(anchor='w', pady=(2, 0))

        self.trait_pill_frame = trait_pill_frame
        self.trait_search_var = tr_search_var

        def _render_traits(*args):
            for w in trait_pill_frame.winfo_children():
                w.destroy()
            self._trait_pills.clear()

            filter_str = tr_search_var.get()
            filtered = [t for t in ALL_TRAITS if filter_str.lower() in t.lower()]

            total_pages = max(1, (len(filtered) + self.ITEMS_PER_PAGE - 1) // self.ITEMS_PER_PAGE)
            if self.trait_page >= total_pages:
                self.trait_page = total_pages - 1
            if self.trait_page < 0:
                self.trait_page = 0

            start_idx = self.trait_page * self.ITEMS_PER_PAGE
            shown = filtered[start_idx: start_idx + self.ITEMS_PER_PAGE]

            self.trait_page_label.config(
                text=f"Page {self.trait_page+1}/{total_pages} | {len(shown)} of {len(filtered)} traits")
            self.trait_count_label.config(
                text=f"⬤ {len(self.state.selected_traits)} trait(s) selected")

            for idx, trait in enumerate(shown):
                active = trait in self.state.selected_traits
                self._add_pill(trait_pill_frame, trait, active,
                               self._trait_pills, self.state.selected_traits, idx)

        tr_search_var.trace('w', _render_traits)
        _render_traits()

        # ── Steps 3-6: Radio options ──────────────────────────────────────
        options_container, options_canvas, options_scrollable = \
            self._create_scrollable_frame(right_col)

        radio_steps = [
            ("❸  EDUCATION BUDGET", self.state.budget, [
                ('Low  (0 – 500,000 PKR)',    'low'),
                ('Medium  (500K – 1.5M PKR)', 'medium'),
                ('High  (1.5M – 3M PKR)',     'high'),
                ('Very High  (3M+ PKR)',      'very_high'),
            ]),
            ("❹  PREFERRED INDUSTRY", self.state.industry, [
                ('Technology / IT',       'technology'),
                ('Healthcare / Medical',  'medical'),
                ('Business / Finance',    'business'),
                ('Engineering',           'engineering'),
                ('Arts / Design / Media', 'arts'),
                ('Education / Academia',  'education'),
                ('Legal / Law',           'legal'),
                ('Science / Research',    'science'),
                ('Social Sciences',       'social_sciences'),
                ('Transportation',        'transportation'),
                ('Entertainment',         'entertainment'),
                ('Agriculture',           'agriculture'),
            ]),
            ("❺  WORK PREFERENCE", self.state.work_pref, [
                ('Office-Based',         'on_site'),
                ('Fully Remote',         'remote'),
                ('Hybrid',               'hybrid'),
                ('Flexible Hours',       'flexible'),
                ('Freelance / Contract', 'freelance'),
                ('Entrepreneurship',     'entrepreneur'),
                ('Shift / Rotational',   'shift'),
                ('Travel-Intensive',     'travel'),
            ]),
            ("❻  PRIORITY", self.state.priority, [
                ('High Salary',         'salary'),
                ('Work-Life Balance',   'balance'),
                ('Job Security',        'security'),
                ('Career Growth',       'growth'),
                ('Meaningful Work',     'purpose'),
                ('Continuous Learning', 'learning'),
                ('Flexibility',         'flexibility'),
                ('Company Culture',     'culture'),
            ]),
        ]

        for title, var, options in radio_steps:
            sec  = self._section(options_scrollable, title)
            wrap = tk.Frame(sec, bg=self.C['card'])
            wrap.pack(fill=tk.X)

            for label, val in options:
                rb_frame = tk.Frame(wrap, bg=self.C['card'])
                rb_frame.pack(anchor='w', padx=10, pady=4)

                rb = tk.Radiobutton(
                    rb_frame, text=f"  {label}", variable=var, value=val,
                    bg=self.C['card'], fg=self.C['text2'],
                    selectcolor=self.C['bg2'],
                    activebackground=self.C['card'],
                    activeforeground=self.C['green'],
                    font=("Calibri", 10),
                    indicatoron=True
                )
                rb.pack(side=tk.LEFT)

                check_label = tk.Label(rb_frame, text="",
                                       bg=self.C['card'], fg=self.C['green'],
                                       font=("Calibri", 10, "bold"))
                check_label.pack(side=tk.LEFT, padx=(5, 0))

                def update_check(label=check_label, v=var, val=val):
                    label.config(text="◀ SELECTED" if v.get() == val else "")

                var.trace('w', lambda *args, l=check_label, v=var, val=val: update_check(l, v, val))
                update_check(check_label, var, val)

        # ── Action buttons ────────────────────────────────────────────────
        bf = tk.Frame(outer, bg=self.C['bg'])
        bf.pack(pady=20)
        self._green_btn(bf, "⬡  FIND MY CAREER PATH", self.show_results_callback).pack(side=tk.LEFT, padx=8)
        self._red_btn(bf, "↺  RESET", self._reset).pack(side=tk.LEFT, padx=8)
        self._secondary_btn(bf, "◼  EXIT", self.exit_callback).pack(side=tk.LEFT, padx=8)
    
    def _reset(self):
        self.state.reset()
        self.show()
    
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
    
    def _change_skill_page(self, delta, current_filter):
        filtered    = [s for s in ALL_SKILLS if current_filter.lower() in s.lower()]
        total_pages = max(1, (len(filtered) + self.ITEMS_PER_PAGE - 1) // self.ITEMS_PER_PAGE)
        new_page    = self.skill_page + delta
        if 0 <= new_page < total_pages:
            self.skill_page = new_page
            self.skill_search_var.set(self.skill_search_var.get())

    def _change_trait_page(self, delta, current_filter):
        filtered    = [t for t in ALL_TRAITS if current_filter.lower() in t.lower()]
        total_pages = max(1, (len(filtered) + self.ITEMS_PER_PAGE - 1) // self.ITEMS_PER_PAGE)
        new_page    = self.trait_page + delta
        if 0 <= new_page < total_pages:
            self.trait_page = new_page
            self.trait_search_var.set(self.trait_search_var.get())
    
    def _add_pill(self, parent, name: str, active: bool,
                  registry: dict, selection_set: set, idx: int):
        lbl_text = name.replace('_', ' ').title()

        if active:
            bg = self.C['pill_on'];  fg = '#ffffff'; bd_col = self.C['accent']
        else:
            bg = self.C['pill_off']; fg = self.C['text2']; bd_col = self.C['pill_border_off']

        pill_outer = tk.Frame(parent, bg=bd_col, padx=2, pady=2)
        pill_outer.grid(row=idx, column=0, padx=4, pady=3, sticky='ew')

        pill = tk.Label(pill_outer,
                        text=f"  {'⬤' if active else '○'} {lbl_text}",
                        bg=bg, fg=fg,
                        font=("Calibri", 10, "bold"),
                        padx=12, pady=8, cursor="hand2", anchor='w')
        pill.pack(fill=tk.X)

        def _toggle(event, n=name, po=pill_outer, p=pill, s=selection_set):
            lt = n.replace('_', ' ').title()
            if n in s:
                s.discard(n)
                po.config(bg=self.C['pill_border_off'])
                p.config(bg=self.C['pill_off'], fg=self.C['text2'], text=f"  ○ {lt}")
            else:
                s.add(n)
                po.config(bg=self.C['accent'])
                p.config(bg=self.C['pill_on'], fg='#ffffff', text=f"  ⬤ {lt}")
            if hasattr(self, 'skill_count_label'):
                self.skill_count_label.config(text=f"⬤ {len(self.state.selected_skills)} skill(s) selected")
            if hasattr(self, 'trait_count_label'):
                self.trait_count_label.config(text=f"⬤ {len(self.state.selected_traits)} trait(s) selected")

        pill.bind("<Button-1>", _toggle)
        pill_outer.bind("<Button-1>", _toggle)
        registry[name] = pill_outer
    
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
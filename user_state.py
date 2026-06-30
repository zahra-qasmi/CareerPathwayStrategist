import tkinter as tk


class UserState:
    """Manages user selections and preferences."""
    
    def __init__(self):
        self.selected_skills: set = set()
        self.selected_traits: set = set()
        self.budget    = tk.StringVar(value="medium")
        self.industry  = tk.StringVar(value="technology")
        self.work_pref = tk.StringVar(value="on_site")
        self.priority  = tk.StringVar(value="salary")
    
    def reset(self):
        self.selected_skills.clear()
        self.selected_traits.clear()
        self.budget.set("medium")
        self.industry.set("technology")
        self.work_pref.set("on_site")
        self.priority.set("salary")
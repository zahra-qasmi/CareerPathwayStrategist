import tkinter as tk
from prolog_interface import PrologInterface
from user_state import UserState
from career_queries import CareerQueries
from gui_welcome import WelcomeScreen
from gui_questions import QuestionsScreen
from gui_results import ResultsScreen


class CareerPathwayApp:
    """Main application controller that ties all components together."""
    
    def __init__(self, root):
        self.root = root
        self.root.title("Career Pathway Strategist")
        self.root.geometry("1180x860")
        self.root.minsize(900, 600)
        
        # Initialize theme
        from theme import CyberpunkTheme
        self.root.configure(bg=CyberpunkTheme.C['bg'])
        
        try:
            self.root.iconbitmap(default='icon.ico')
        except Exception:
            pass

        self.root.grid_rowconfigure(0, weight=1)
        self.root.grid_columnconfigure(0, weight=1)

        # Initialize components
        self.prolog = PrologInterface()
        self.prolog.detect_prolog()
        
        self.state = UserState()
        self.queries = CareerQueries(self.prolog, self.state)
        
        # Initialize screens
        self.welcome_screen = WelcomeScreen(
            self.root, 
            self._show_questions, 
            self.root.quit
        )
        self.questions_screen = QuestionsScreen(
            self.root,
            self.state,
            self._show_results,
            self._show_welcome,
            self.root.quit
        )
        self.results_screen = ResultsScreen(
            self.root,
            self.state,
            self.queries,
            self._show_questions,
            self.root.quit
        )
        
        # Show welcome screen
        self._show_welcome()
    
    def _show_welcome(self):
        self.welcome_screen.show()
    
    def _show_questions(self):
        self.questions_screen.show()
    
    def _show_results(self):
        self.results_screen.show()
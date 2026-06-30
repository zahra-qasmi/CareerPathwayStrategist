# Career Pathway Strategist

An intelligent career guidance system that combines **Python** and **SWI-Prolog** to recommend suitable career paths based on a user's skills, personality traits, and preferences. The system uses a rule-based expert system to generate personalized career recommendations, required qualifications, salary projections, career progression, certifications, internship opportunities, and skill gap analysis.

## Features

- 60+ career recommendations across multiple industries
- 100+ skills and personality traits for assessment
- Rule-based career matching using SWI-Prolog
- Degree recommendations with program duration
- Certification roadmap for each career
- Salary projections (Entry → Mid → Senior → Lead)
- Career progression roadmap
- Internship recommendations
- Skill gap analysis
- Alternative career suggestions
- Export results to a text file

## Prerequisites

### Python 3.7 or later

Python includes **Tkinter** in the standard library, so no additional GUI packages are required.

### SWI-Prolog

Download and install SWI-Prolog from:

https://www.swi-prolog.org/download/stable

Installation commands:

**Windows**
- Run the official installer (default installation path is recommended).

**macOS**
```bash
brew install swi-prolog
```

**Ubuntu / Debian**
```bash
sudo apt install swi-prolog
```

## Project Structure

```text
CareerPathwayStrategist/
│
├── .gitignore                 # Git ignore rules
├── README.md                  # Project documentation
├── main.py                    # Application entry point
├── career_pathway_app.py      # Main application controller
├── constants.py               # Skills, traits, careers, and degree mappings
├── theme.py                   # UI theme and styling
├── prolog_interface.py        # Python–SWI-Prolog communication
├── career_queries.py          # Career recommendation logic
├── user_state.py              # User selections and application state
├── gui_welcome.py             # Welcome screen
├── gui_questions.py           # Skills, traits, and preferences screen
├── gui_results.py             # Results display screen
├── career_planner.pl          # Prolog knowledge base

```

## Installation

1. Clone the repository.

```bash
git clone https://github.com/zahra-qasmi/career-pathway-strategist.git
cd career-pathway-strategist
```

2. Ensure that **SWI-Prolog** is installed on your system.

3. Make sure `career_planner.pl` is located in the project's root directory.

4. Run the application.

```bash
python main.py
```

## How It Works

1. The user selects their skills, personality traits, and career preferences.
2. Python sends the user's selections to the SWI-Prolog knowledge base.
3. The Prolog inference engine evaluates the user's profile using predefined facts and rules.
4. The system calculates compatibility scores and identifies the most suitable careers.
5. Python retrieves the results and displays:
   - Recommended careers
   - Required degree
   - Required certifications
   - Salary projections
   - Career progression
   - Internship opportunities
   - Missing skills
   - Alternative career options

## Usage

1. Start the application.

```bash
python main.py
```

2. Click **BEGIN ASSESSMENT**.

3. Select your skills and personality traits.

4. Choose your preferences:
   - Budget
   - Preferred industry
   - Work preference
   - Career priority

5. Click **FIND MY CAREER PATH**.

6. View your personalized career recommendations and export them if desired.

## Technologies Used

- Python 3
- Tkinter
- SWI-Prolog
- Rule-Based Expert System

## License

This project was developed for educational purposes.
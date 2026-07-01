import '../core/models/content_models.dart';

/// ============================================================
/// THE CURRICULUM
/// ------------------------------------------------------------
/// This file is the single source of content for the whole app.
/// Every topic the user asked for is represented here.
///
/// Three topics — Git, Python, and Prompt Engineering — are fully
/// built out (lessons + quiz + mini project) as COPY-PASTE TEMPLATES.
/// The rest are registered with real metadata (title, category,
/// level, prerequisites, description) but empty `lessons`/`quiz`
/// lists — `topic.isFullyBuilt` is false for those, and the UI shows
/// a "Content coming soon" state instead of a broken screen.
///
/// To add real content to any topic: copy the shape used in
/// `_gitTopic` below and fill in your own lessons/quiz/project.
/// ============================================================

Topic _placeholder({
  required String id,
  required String title,
  required PathCategory category,
  required SkillLevel level,
  required String iconName,
  required String summary,
  List<String> prereqs = const [],
}) {
  return Topic(
    id: id,
    title: title,
    category: category,
    level: level,
    iconName: iconName,
    summary: summary,
    prerequisiteTopicIds: prereqs,
  );
}

// ---------------- FULLY BUILT: GIT ----------------
final Topic gitTopic = Topic(
  id: 'git',
  title: 'Git',
  category: PathCategory.foundations,
  level: SkillLevel.beginner,
  iconName: 'git-branch',
  summary: 'Track every change to your code and never lose work again.',
  whatItIs: 'Git is "version control" software: it takes snapshots of your '
      'code over time so you can undo mistakes, see history, and work with '
      'other people on the same project without overwriting each other.',
  whyItMatters: 'Every professional software team uses Git. Without it, '
      'collaborating means emailing zip files back and forth — chaos. '
      'Git is the #1 tool interviewers expect you to know.',
  howItWorks: 'You "commit" (save) snapshots locally. "Branches" let you '
      'try new ideas without touching the working version. "Merging" '
      'combines branches back together. "Remote" repositories (like '
      'GitHub) are copies hosted online that teams sync with.',
  realWorldExamples: [
    'A team of 5 engineers each build a different feature on separate branches, then merge them into one app.',
    'You accidentally break your code — `git checkout` restores yesterday\'s working version instantly.',
    'Open-source projects like Linux and React are built entirely through Git history.',
  ],
  aiUseCases: [
    'AI coding tools (Cursor, Claude Code) read your Git history to understand recent changes.',
    'AI can auto-generate meaningful commit messages from your code diff.',
  ],
  commonMistakes: [
    'Committing directly to `main` instead of a feature branch.',
    'Writing vague commit messages like "fix stuff" — write what changed and why.',
    'Forgetting to `git pull` before starting work, causing merge conflicts.',
  ],
  resources: const [
    ResourceLink('Official Git Docs', 'https://git-scm.com/doc'),
    ResourceLink('Learn Git Branching (interactive)', 'https://learngitbranching.js.org'),
  ],
  lessons: [
    Lesson(
      id: 'git_l1',
      title: 'What is a commit?',
      xp: 15,
      markdownContent: '''
A **commit** is a saved snapshot of your project at a point in time.

Think of it like a save point in a video game — you can always come back
to it later, no matter what you break afterward.

Each commit has:
- A unique ID (a hash, e.g. `a3f9c1e`)
- A message describing *what changed and why*
- A link to the commit before it (this is what creates "history")
''',
      codeLanguage: 'bash',
      codeExample: '''
git init                      # start tracking this folder with Git
git add .                     # stage all changed files
git commit -m "Add login screen"   # save a snapshot with a message
git log                       # view your commit history
''',
    ),
    Lesson(
      id: 'git_l2',
      title: 'Branches — working without fear',
      xp: 15,
      markdownContent: '''
A **branch** is an independent line of work. The default branch is
usually called `main`.

When you want to try something new (a feature, a fix, an experiment),
you create a new branch. Your `main` branch stays untouched until
you're confident and ready to **merge**.
''',
      codeLanguage: 'bash',
      codeExample: '''
git branch feature/dark-mode      # create a new branch
git checkout feature/dark-mode    # switch to it
# ...make changes, commit them...
git checkout main
git merge feature/dark-mode       # bring changes into main
''',
    ),
    Lesson(
      id: 'git_l3',
      title: 'Undoing mistakes',
      xp: 10,
      markdownContent: '''
Git's real power is that almost nothing is permanent.

- `git status` — see what's changed right now
- `git checkout -- file.txt` — discard uncommitted changes to one file
- `git revert <commit>` — safely undo a past commit by creating a new
  "opposite" commit (keeps history intact — safest option)
- `git reset` — rewrites history (powerful but dangerous on shared branches)
''',
    ),
  ],
  quiz: const [
    QuizQuestion(
      question: 'What does a Git commit represent?',
      options: [
        'A saved snapshot of your project',
        'A file backup on the cloud',
        'A deleted file',
        'A running program',
      ],
      correctIndex: 0,
      explanation: 'A commit is a point-in-time snapshot you can always return to.',
    ),
    QuizQuestion(
      question: 'Why create a new branch instead of working on main?',
      options: [
        'Branches make your code run faster',
        'It isolates new work so main stays stable and deployable',
        'GitHub requires it',
        'It uses less storage',
      ],
      correctIndex: 1,
      explanation: 'Branches let you experiment freely without breaking the working version.',
    ),
    QuizQuestion(
      question: 'Which command safely undoes a past commit without rewriting history?',
      options: ['git reset --hard', 'git revert', 'git delete', 'git undo'],
      correctIndex: 1,
      explanation: '`git revert` adds a new commit that reverses the change — safe for shared branches.',
    ),
  ],
  miniProjectPrompt: 'Create a local Git repo, make 3 commits, create a '
      'branch, make a change, and merge it back into main.',
  finalProjectPrompt: 'Push a small project to GitHub with a clean commit '
      'history (at least 5 meaningful commits) and a README explaining it.',
);

// ---------------- FULLY BUILT: PYTHON ----------------
final Topic pythonTopic = Topic(
  id: 'python',
  title: 'Python',
  category: PathCategory.languages,
  level: SkillLevel.beginner,
  iconName: 'code',
  summary: 'The most beginner-friendly language — and the language of AI.',
  whatItIs: 'Python is a general-purpose programming language known for '
      'reading almost like plain English. It\'s the dominant language for '
      'AI, data science, and automation.',
  whyItMatters: 'Nearly every AI framework (PyTorch, TensorFlow, '
      'LangGraph, CrewAI) is Python-first. Learning Python is the fastest '
      'path into AI engineering.',
  howItWorks: 'Python code is run line-by-line by an "interpreter" — '
      'unlike some languages, you don\'t need to "compile" it first, which '
      'makes it fast to experiment and iterate.',
  realWorldExamples: [
    'Instagram\'s backend is largely built in Python.',
    'AI researchers train models using Python + PyTorch.',
    'Data analysts clean spreadsheets with the pandas library.',
  ],
  aiUseCases: [
    'Writing AI agents with LangGraph/CrewAI (both Python-based).',
    'Calling the Claude/OpenAI APIs to build chatbots and automations.',
  ],
  commonMistakes: [
    'Mixing tabs and spaces — Python uses indentation to define code blocks.',
    'Forgetting that `=` assigns a value, while `==` compares two values.',
    'Not using virtual environments, causing package version conflicts.',
  ],
  resources: const [
    ResourceLink('Official Python Docs', 'https://docs.python.org/3/'),
    ResourceLink('Python for Everybody (free course)', 'https://www.py4e.com'),
  ],
  lessons: [
    Lesson(
      id: 'py_l1',
      title: 'Variables & data types',
      xp: 10,
      markdownContent: '''
A **variable** is a labeled box that stores a value. Python figures out
the type automatically — you don't have to declare it.

- `str` — text, e.g. `"hello"`
- `int` — whole numbers, e.g. `42`
- `float` — decimal numbers, e.g. `3.14`
- `bool` — `True` or `False`
- `list` — an ordered collection, e.g. `[1, 2, 3]`
''',
      codeLanguage: 'python',
      codeExample: '''
name = "Ada"          # str
age = 28               # int
is_learning = True     # bool
skills = ["Python", "Git"]   # list

print(f"{name} is {age} and knows {skills}")
''',
    ),
    Lesson(
      id: 'py_l2',
      title: 'Functions — reusable logic',
      xp: 15,
      markdownContent: '''
A **function** packages up code you want to reuse. You define it once
with `def`, then **call** it anywhere by name.
''',
      codeLanguage: 'python',
      codeExample: '''
def greet(name):
    return f"Hello, {name}! Welcome to AI Engineering."

message = greet("Ada")
print(message)   # Hello, Ada! Welcome to AI Engineering.
''',
    ),
    Lesson(
      id: 'py_l3',
      title: 'Loops & conditionals',
      xp: 15,
      markdownContent: '''
- `if` / `else` — make decisions based on a condition
- `for` — repeat an action for every item in a list
- `while` — repeat until a condition becomes false
''',
      codeLanguage: 'python',
      codeExample: '''
scores = [72, 88, 95, 60]

for score in scores:
    if score >= 90:
        print(f"{score}: Excellent")
    elif score >= 70:
        print(f"{score}: Good")
    else:
        print(f"{score}: Keep practicing")
''',
    ),
    Lesson(
      id: 'py_l4',
      title: 'Calling an AI API from Python',
      xp: 20,
      markdownContent: '''
Once you know functions and variables, you can call real AI models.
Here\'s the shape of an Anthropic API call in Python (this is exactly
what powers this app\'s AI Mentor, just on the backend).
''',
      codeLanguage: 'python',
      codeExample: '''
import anthropic

client = anthropic.Anthropic(api_key="YOUR_KEY")

response = client.messages.create(
    model="claude-sonnet-4-6",
    max_tokens=300,
    messages=[{"role": "user", "content": "Explain recursion simply"}]
)

print(response.content[0].text)
''',
    ),
  ],
  quiz: const [
    QuizQuestion(
      question: 'What does Python use to define a block of code (instead of curly braces)?',
      options: ['Semicolons', 'Indentation', 'Parentheses', 'Tags'],
      correctIndex: 1,
      explanation: 'Python groups code by indentation level, not braces.',
    ),
    QuizQuestion(
      question: 'Which keyword defines a reusable block of logic?',
      options: ['func', 'def', 'function', 'method'],
      correctIndex: 1,
      explanation: '`def` defines a function in Python.',
    ),
    QuizQuestion(
      question: 'What is the difference between `=` and `==`?',
      options: [
        'No difference',
        '`=` assigns a value, `==` compares two values',
        '`==` assigns a value, `=` compares two values',
        'Both compare values',
      ],
      correctIndex: 1,
      explanation: 'A very common beginner bug is confusing assignment with comparison.',
    ),
  ],
  miniProjectPrompt: 'Write a Python script that takes a list of study '
      'topics and prints a personalized daily study plan.',
  finalProjectPrompt: 'Build a command-line tool that calls the Claude API '
      'to summarize any text the user pastes in.',
  prerequisiteTopicIds: const ['terminal'],
);

// ---------------- FULLY BUILT: PROMPT ENGINEERING ----------------
final Topic promptEngineeringTopic = Topic(
  id: 'prompt_engineering',
  title: 'Prompt Engineering',
  category: PathCategory.aiTools,
  level: SkillLevel.beginner,
  iconName: 'message-square',
  summary: 'The skill of talking to AI models to get exactly what you need.',
  whatItIs: 'Prompt engineering is the practice of writing clear, '
      'structured instructions ("prompts") to get reliable, high-quality '
      'output from AI models like Claude, ChatGPT, and Gemini.',
  whyItMatters: 'The same model can give a mediocre answer or a brilliant '
      'one depending entirely on how you ask. This is the single highest-'
      'leverage skill for anyone building with AI in 2026.',
  howItWorks: 'Models predict the "most likely next words" based on your '
      'input. Good prompts reduce ambiguity: they give context, a clear '
      'task, format constraints, and examples of what "good" looks like.',
  realWorldExamples: [
    'A vague prompt "write about dogs" vs. a strong one: "Write a 100-word, upbeat Instagram caption about golden retrievers, aimed at first-time pet owners."',
    'Engineers use "system prompts" to give an AI a consistent persona and rules across an entire app.',
    'AI agent frameworks (LangGraph, CrewAI) are essentially chains of well-engineered prompts.',
  ],
  aiUseCases: [
    'Writing system prompts for a customer-support chatbot.',
    'Using "few-shot" examples to teach a model your exact formatting style.',
    'Chaining prompts together to build multi-step AI agents.',
  ],
  commonMistakes: [
    'Being vague ("make it better") instead of specific ("shorten to 2 sentences, more formal tone").',
    'Not giving the model a role or context it needs.',
    'Asking for too many things in one prompt instead of breaking it into steps.',
  ],
  resources: const [
    ResourceLink('Anthropic Prompt Engineering Guide', 'https://docs.claude.com/en/docs/build-with-claude/prompt-engineering/overview'),
  ],
  lessons: [
    Lesson(
      id: 'pe_l1',
      title: 'Be specific, not vague',
      xp: 10,
      markdownContent: '''
The #1 upgrade to any prompt: replace vague requests with specific ones.

**Vague:** "Write something about my app"
**Specific:** "Write a 3-sentence App Store description for a habit-tracking app, targeting busy professionals, in a friendly tone"

Specificity removes guesswork — the model doesn't have to *assume* what
you want.
''',
    ),
    Lesson(
      id: 'pe_l2',
      title: 'Give role & context',
      xp: 10,
      markdownContent: '''
Telling the model **who to act as** and **what it's working with**
dramatically improves output quality.

Example structure:
```
You are a senior [role].
Context: [relevant background]
Task: [what you want]
Format: [how you want the answer structured]
```
''',
    ),
    Lesson(
      id: 'pe_l3',
      title: 'Few-shot examples',
      xp: 15,
      markdownContent: '''
Showing the model 1-3 examples of the exact input/output pattern you
want ("few-shot prompting") is often more powerful than describing the
rule in words.
''',
      codeLanguage: 'text',
      codeExample: '''
Convert casual feedback into a formal bug report.

Example:
Input: "the button is kinda broken lol"
Output: "Bug: Submit button unresponsive on tap. Steps to reproduce: ..."

Now convert:
Input: "app crashes when i upload a big photo"
Output:
''',
    ),
  ],
  quiz: const [
    QuizQuestion(
      question: 'Which prompt is more likely to get a high-quality result?',
      options: [
        '"Make it better"',
        '"Shorten this to 2 sentences and make the tone more formal"',
        '"Fix this"',
        '"Do something with this text"',
      ],
      correctIndex: 1,
      explanation: 'Specific, actionable instructions remove ambiguity for the model.',
    ),
    QuizQuestion(
      question: 'What is "few-shot prompting"?',
      options: [
        'Asking very short questions',
        'Giving the model a few examples of the input/output pattern you want',
        'Limiting the model to 5 words',
        'Using multiple AI models at once',
      ],
      correctIndex: 1,
      explanation: 'Few-shot prompting teaches the pattern through examples rather than description.',
    ),
  ],
  miniProjectPrompt: 'Take a vague prompt you\'ve written before and rewrite '
      'it 3 times, each time adding role, context, and format constraints.',
  finalProjectPrompt: 'Design a full system prompt for an AI Mentor '
      'persona (like the one in this app) with rules, tone, and format.',
);

// ---------------- FULL CURRICULUM REGISTRY ----------------
final List<LearningPath> learningPaths = [
  LearningPath(
    id: 'path_foundations',
    title: 'Path 1 · Foundations',
    description: 'The absolute basics every engineer needs before writing code.',
    category: PathCategory.foundations,
    topics: [
      _placeholder(id: 'computer_basics', title: 'Computer Basics', category: PathCategory.foundations, level: SkillLevel.beginner, iconName: 'monitor', summary: 'Files, folders, OS concepts — the ground floor.'),
      _placeholder(id: 'internet', title: 'Internet', category: PathCategory.foundations, level: SkillLevel.beginner, iconName: 'globe', summary: 'How data travels: DNS, browsers, HTTP.'),
      _placeholder(id: 'terminal', title: 'Terminal', category: PathCategory.foundations, level: SkillLevel.beginner, iconName: 'terminal', summary: 'Control your computer with text commands.'),
      gitTopic,
      _placeholder(id: 'github', title: 'GitHub', category: PathCategory.foundations, level: SkillLevel.beginner, iconName: 'github', summary: 'Host, share, and collaborate on code online.', prereqs: ['git']),
      _placeholder(id: 'vscode', title: 'VS Code', category: PathCategory.foundations, level: SkillLevel.beginner, iconName: 'code-2', summary: 'The industry-standard code editor.'),
    ],
  ),
  LearningPath(
    id: 'path_ai_tools',
    title: 'Path 2 · AI Tools & Prompting',
    description: 'Learn the AI models and how to talk to them effectively.',
    category: PathCategory.aiTools,
    topics: [
      _placeholder(id: 'google_ai_studio', title: 'Google AI Studio', category: PathCategory.aiTools, level: SkillLevel.beginner, iconName: 'sparkles', summary: 'Prototype with Gemini models for free.'),
      _placeholder(id: 'chatgpt', title: 'ChatGPT', category: PathCategory.aiTools, level: SkillLevel.beginner, iconName: 'message-circle', summary: 'OpenAI\'s assistant and its capabilities.'),
      _placeholder(id: 'claude', title: 'Claude', category: PathCategory.aiTools, level: SkillLevel.beginner, iconName: 'bot', summary: 'Anthropic\'s AI — reasoning, coding, and agents.'),
      _placeholder(id: 'gemini', title: 'Gemini', category: PathCategory.aiTools, level: SkillLevel.beginner, iconName: 'star', summary: 'Google\'s multimodal AI model family.'),
      promptEngineeringTopic,
      _placeholder(id: 'vibe_coding', title: 'Vibe Coding', category: PathCategory.aiTools, level: SkillLevel.beginner, iconName: 'wand', summary: 'Building apps by describing them to AI.', prereqs: ['prompt_engineering']),
    ],
  ),
  LearningPath(
    id: 'path_languages',
    title: 'Path 3 · Programming Languages',
    description: 'The core languages behind every app and AI system.',
    category: PathCategory.languages,
    topics: [
      pythonTopic,
      _placeholder(id: 'javascript', title: 'JavaScript', category: PathCategory.languages, level: SkillLevel.beginner, iconName: 'braces', summary: 'The language of the web — runs in every browser.'),
      _placeholder(id: 'typescript', title: 'TypeScript', category: PathCategory.languages, level: SkillLevel.intermediate, iconName: 'file-code', summary: 'JavaScript + types, for safer large apps.', prereqs: ['javascript']),
      _placeholder(id: 'html', title: 'HTML', category: PathCategory.languages, level: SkillLevel.beginner, iconName: 'file-text', summary: 'The structure/skeleton of every webpage.'),
      _placeholder(id: 'css', title: 'CSS', category: PathCategory.languages, level: SkillLevel.beginner, iconName: 'palette', summary: 'The styling/appearance layer of the web.', prereqs: ['html']),
      _placeholder(id: 'sql', title: 'SQL', category: PathCategory.languages, level: SkillLevel.beginner, iconName: 'database', summary: 'The language for querying databases.'),
      _placeholder(id: 'dart', title: 'Dart', category: PathCategory.languages, level: SkillLevel.beginner, iconName: 'target', summary: 'The language behind Flutter apps.'),
      _placeholder(id: 'kotlin', title: 'Kotlin', category: PathCategory.languages, level: SkillLevel.intermediate, iconName: 'triangle', summary: 'Modern native Android development.'),
    ],
  ),
  LearningPath(
    id: 'path_backend',
    title: 'Path 4 · Backend & APIs',
    description: 'Build the servers and data layers apps run on.',
    category: PathCategory.backend,
    topics: [
      _placeholder(id: 'nodejs', title: 'Node.js', category: PathCategory.backend, level: SkillLevel.intermediate, iconName: 'server', summary: 'Run JavaScript outside the browser, on a server.', prereqs: ['javascript']),
      _placeholder(id: 'express', title: 'Express', category: PathCategory.backend, level: SkillLevel.intermediate, iconName: 'route', summary: 'A minimal web framework for Node.js APIs.', prereqs: ['nodejs']),
      _placeholder(id: 'fastapi', title: 'FastAPI', category: PathCategory.backend, level: SkillLevel.intermediate, iconName: 'zap', summary: 'A modern, fast Python framework for building APIs.', prereqs: ['python']),
      _placeholder(id: 'apis', title: 'APIs', category: PathCategory.backend, level: SkillLevel.beginner, iconName: 'plug', summary: 'How apps talk to each other over the internet.'),
      _placeholder(id: 'json', title: 'JSON', category: PathCategory.backend, level: SkillLevel.beginner, iconName: 'braces', summary: 'The universal data format for APIs.'),
      _placeholder(id: 'postgresql', title: 'PostgreSQL', category: PathCategory.backend, level: SkillLevel.intermediate, iconName: 'database', summary: 'A powerful, production-grade relational database.', prereqs: ['sql']),
      _placeholder(id: 'redis', title: 'Redis', category: PathCategory.backend, level: SkillLevel.advanced, iconName: 'gauge', summary: 'A blazing-fast in-memory cache/database.'),
    ],
  ),
  LearningPath(
    id: 'path_mobile',
    title: 'Path 5 · Mobile Development',
    description: 'Build real apps for iOS and Android.',
    category: PathCategory.mobile,
    topics: [
      _placeholder(id: 'android_studio', title: 'Android Studio', category: PathCategory.mobile, level: SkillLevel.beginner, iconName: 'smartphone', summary: 'The official Android development environment.'),
      _placeholder(id: 'flutter', title: 'Flutter', category: PathCategory.mobile, level: SkillLevel.intermediate, iconName: 'layers', summary: 'Build iOS + Android apps from one codebase.', prereqs: ['dart']),
      _placeholder(id: 'firebase', title: 'Firebase', category: PathCategory.mobile, level: SkillLevel.intermediate, iconName: 'flame', summary: 'Backend-as-a-service: auth, database, hosting.'),
    ],
  ),
  LearningPath(
    id: 'path_ai_agents',
    title: 'Path 6 · AI Agents & RAG',
    description: 'Build autonomous AI systems that reason and take action.',
    category: PathCategory.aiAgents,
    topics: [
      _placeholder(id: 'rag', title: 'RAG', category: PathCategory.aiAgents, level: SkillLevel.advanced, iconName: 'search', summary: 'Retrieval-Augmented Generation: AI that looks things up before answering.', prereqs: ['prompt_engineering']),
      _placeholder(id: 'vector_databases', title: 'Vector Databases', category: PathCategory.aiAgents, level: SkillLevel.advanced, iconName: 'boxes', summary: 'Databases built to search by meaning, not keywords.', prereqs: ['rag']),
      _placeholder(id: 'mcp', title: 'MCP', category: PathCategory.aiAgents, level: SkillLevel.advanced, iconName: 'link', summary: 'Model Context Protocol: how AI models connect to tools/apps.'),
      _placeholder(id: 'langgraph', title: 'LangGraph', category: PathCategory.aiAgents, level: SkillLevel.advanced, iconName: 'workflow', summary: 'A framework for building multi-step AI agent workflows.', prereqs: ['python']),
      _placeholder(id: 'crewai', title: 'CrewAI', category: PathCategory.aiAgents, level: SkillLevel.advanced, iconName: 'users', summary: 'A framework for teams of cooperating AI agents.', prereqs: ['python']),
      _placeholder(id: 'ai_agents', title: 'AI Agents', category: PathCategory.aiAgents, level: SkillLevel.advanced, iconName: 'cpu', summary: 'AI systems that plan, use tools, and act autonomously.'),
      _placeholder(id: 'automation', title: 'Automation', category: PathCategory.aiAgents, level: SkillLevel.intermediate, iconName: 'repeat', summary: 'Making repetitive workflows run themselves.'),
    ],
  ),
  LearningPath(
    id: 'path_devops',
    title: 'Path 7 · DevOps & System Design',
    description: 'Ship, scale, and harden real production software.',
    category: PathCategory.devOps,
    topics: [
      _placeholder(id: 'docker', title: 'Docker', category: PathCategory.devOps, level: SkillLevel.intermediate, iconName: 'container', summary: 'Package your app so it runs identically everywhere.'),
      _placeholder(id: 'linux', title: 'Linux', category: PathCategory.devOps, level: SkillLevel.intermediate, iconName: 'terminal-square', summary: 'The OS that runs most of the world\'s servers.', prereqs: ['terminal']),
      _placeholder(id: 'cloud_deployment', title: 'Cloud Deployment', category: PathCategory.devOps, level: SkillLevel.intermediate, iconName: 'cloud', summary: 'Put your app on the internet using AWS/GCP/Vercel.'),
      _placeholder(id: 'system_design', title: 'System Design', category: PathCategory.devOps, level: SkillLevel.advanced, iconName: 'network', summary: 'Architect systems that scale to millions of users.'),
      _placeholder(id: 'testing', title: 'Testing', category: PathCategory.devOps, level: SkillLevel.intermediate, iconName: 'check-circle', summary: 'Catch bugs automatically before your users do.'),
    ],
  ),
  LearningPath(
    id: 'path_vibe_coding',
    title: 'Path 8 · AI-Native IDEs & No-Code',
    description: 'The new generation of AI-powered build tools.',
    category: PathCategory.vibeCoding,
    topics: [
      _placeholder(id: 'cursor', title: 'Cursor', category: PathCategory.vibeCoding, level: SkillLevel.intermediate, iconName: 'mouse-pointer', summary: 'An AI-native code editor built on VS Code.'),
      _placeholder(id: 'windsurf', title: 'Windsurf', category: PathCategory.vibeCoding, level: SkillLevel.intermediate, iconName: 'wind', summary: 'An agentic AI coding IDE.'),
      _placeholder(id: 'claude_code', title: 'Claude Code', category: PathCategory.vibeCoding, level: SkillLevel.intermediate, iconName: 'terminal', summary: 'Anthropic\'s agentic coding tool for the command line.'),
      _placeholder(id: 'lovable', title: 'Lovable', category: PathCategory.vibeCoding, level: SkillLevel.beginner, iconName: 'heart', summary: 'Describe an app, get a working web app.'),
      _placeholder(id: 'bolt', title: 'Bolt', category: PathCategory.vibeCoding, level: SkillLevel.beginner, iconName: 'bolt', summary: 'AI that builds full-stack web apps in the browser.'),
      _placeholder(id: 'replit', title: 'Replit', category: PathCategory.vibeCoding, level: SkillLevel.beginner, iconName: 'play', summary: 'Code, run, and deploy from the browser — with AI help.'),
      _placeholder(id: 'genspark', title: 'Genspark', category: PathCategory.vibeCoding, level: SkillLevel.beginner, iconName: 'sparkle', summary: 'AI agent platform for building and researching.'),
      _placeholder(id: 'antigravity', title: 'Antigravity', category: PathCategory.vibeCoding, level: SkillLevel.intermediate, iconName: 'rocket', summary: 'Google\'s agentic development platform.'),
      _placeholder(id: 'n8n', title: 'n8n', category: PathCategory.vibeCoding, level: SkillLevel.intermediate, iconName: 'workflow', summary: 'Visual workflow automation, connect any API.'),
    ],
  ),
  LearningPath(
    id: 'path_design',
    title: 'Path 9 · Design & Product',
    description: 'Make things people actually want to use.',
    category: PathCategory.design,
    topics: [
      _placeholder(id: 'ui_ux', title: 'UI/UX', category: PathCategory.design, level: SkillLevel.beginner, iconName: 'layout', summary: 'The principles behind usable, beautiful products.'),
      _placeholder(id: 'figma', title: 'Figma', category: PathCategory.design, level: SkillLevel.beginner, iconName: 'figma', summary: 'The industry-standard design & prototyping tool.'),
      _placeholder(id: 'notion', title: 'Notion', category: PathCategory.design, level: SkillLevel.beginner, iconName: 'file-text', summary: 'Organize projects, docs, and product specs.'),
    ],
  ),
  LearningPath(
    id: 'path_startup',
    title: 'Path 10 · Startup & SaaS',
    description: 'Turn what you\'ve built into a real business.',
    category: PathCategory.startup,
    topics: [
      _placeholder(id: 'saas', title: 'SaaS', category: PathCategory.startup, level: SkillLevel.advanced, iconName: 'trending-up', summary: 'Software-as-a-Service: building recurring-revenue products.'),
      _placeholder(id: 'startup_fundamentals', title: 'Startup Fundamentals', category: PathCategory.startup, level: SkillLevel.advanced, iconName: 'lightbulb', summary: 'Validation, pricing, growth, and fundraising basics.'),
    ],
  ),
];

List<Topic> get allTopics =>
    learningPaths.expand((p) => p.topics).toList(growable: false);

Topic? findTopicById(String id) {
  for (final t in allTopics) {
    if (t.id == id) return t;
  }
  return null;
}

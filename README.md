# AI-Assisted Development Workflow with TDD

A comprehensive framework for AI-assisted software development using Claude Code with mandatory Test-Driven Development (TDD) practices. This repository provides everything needed to implement a research→plan→implement methodology for both greenfield and brownfield projects.

## 🚀 Quick Start

```bash
# Clone this repository into your project
git clone [this-repo] ai-workflow
cd ai-workflow

# Run setup
make setup

# Start TDD development
make tdd
```

## 📋 Overview

This framework provides:

- **Structured AI Commands** for Claude Code
- **TDD Enforcement** at every level
- **Knowledge Persistence** across AI sessions
- **Progressive Elicitation** for new projects
- **Comprehensive Research** tools for existing codebases
- **Interactive Planning** with test specifications
- **Automated Quality Gates** via git hooks

## 🏗️ Architecture

### Core Components

```
ai-workflow/
├── .claude/
│   ├── commands/          # AI command definitions
│   │   ├── new_project.md      # Greenfield elicitation
│   │   ├── research_codebase.md # Codebase analysis
│   │   ├── create_plan.md      # Planning with TDD
│   │   └── implement_plan.md   # TDD implementation
│   ├── agents/            # Specialized AI agents
│   │   ├── codebase-analyzer.md
│   │   ├── codebase-locator.md
│   │   └── codebase-pattern-finder.md
│   └── index/             # Searchable knowledge base
├── thoughts/              # Persistent AI knowledge
│   ├── shared/
│   │   ├── research/      # Research documents
│   │   ├── plans/         # Implementation plans
│   │   └── decisions/     # Architectural decisions
│   └── templates/         # Document templates
├── tests/                 # Test organization
│   ├── unit/
│   ├── integration/
│   ├── e2e/
│   └── templates/         # Test templates
├── scripts/               # Automation scripts
│   ├── setup-hooks.sh     # Git hooks installation
│   ├── thoughts-init.sh   # Knowledge system setup
│   └── sync-thoughts.sh   # Knowledge synchronization
├── .githooks/
│   └── pre-commit         # TDD enforcement hook
├── Makefile               # Automation with TDD
├── CLAUDE.md              # AI assistant instructions
└── README.md              # This file
```

## 🔄 Development Workflow

### For New Projects (Greenfield)

1. **Elicitation Phase**
   ```
   Claude: /new_project
   ```
   - Forces clarity on problem definition
   - Sets hard constraints early
   - Identifies project killers
   - Defines minimal viable solution

2. **TDD Setup**
   ```bash
   make setup
   make tdd
   ```
   - Creates test structure
   - Starts test watcher
   - Enforces test-first development

### For Existing Projects (Brownfield)

1. **Research Phase**
   ```
   Claude: /research_codebase
   ```
   - Analyzes architecture
   - Identifies patterns
   - Finds missing tests
   - Documents findings

2. **Planning Phase**
   ```
   Claude: /create_plan
   ```
   - Interactive refinement
   - Test specifications first
   - RED→GREEN→REFACTOR cycles
   - Measurable success criteria

3. **Implementation Phase**
   ```
   Claude: /implement_plan thoughts/shared/plans/[plan].md
   ```
   - Enforced TDD workflow
   - Failing tests first (RED)
   - Minimal implementation (GREEN)
   - Code improvement (REFACTOR)

## 🧪 Test-Driven Development (TDD)

### The TDD Cycle

```
1. 🔴 RED    - Write a failing test
2. 🟢 GREEN  - Write minimal code to pass
3. 🔵 REFACTOR - Improve code (tests stay green)
4. 🔁 REPEAT
```

### TDD Enforcement

- **Git Hooks**: Block commits without tests
- **Makefile**: `make test-first` validates tests exist
- **AI Commands**: Test specs required in plans
- **Coverage Requirements**: Minimum 80%

### Example TDD Flow

```python
# Step 1: RED - Write failing test
def test_calculate_total():
    """This test MUST fail initially"""
    result = calculate_total([10, 20, 30])
    assert result == 60

# Step 2: GREEN - Minimal implementation
def calculate_total(items):
    """Just enough to pass"""
    return sum(items)

# Step 3: REFACTOR - Improve code
def calculate_total(items: List[float]) -> float:
    """Calculate sum with validation"""
    if not items:
        raise ValueError("Items cannot be empty")
    return sum(items)
```

## 🤖 AI Commands

### `/new_project` - Greenfield Project Wizard
Guides through progressive narrowing:
- Problem definition
- Constraint setting
- Risk identification
- Minimal path definition
- Filtered research

### `/research_codebase` - Comprehensive Analysis
Parallel research tasks:
- Architecture patterns
- Testing approaches
- Code organization
- Integration points
- Documentation gaps

### `/create_plan` - Interactive Planning
TDD-focused planning:
- Test specifications first
- Phase breakdown
- Success criteria
- Risk mitigation
- Implementation approach

### `/implement_plan` - TDD Execution
Strict enforcement:
- Tests must fail first
- Minimal code only
- Constant test running
- Phase-based commits
- Coverage validation

## 📊 Makefile Commands

```bash
# TDD Workflow
make tdd          # Start TDD session with watcher
make test         # Run all tests (enforces they exist)
make test-watch   # Continuous test running
make coverage     # Generate coverage report

# AI Workflow  
make setup        # Complete environment setup
make research     # Initialize research system
make plan         # Planning system ready
make implement    # Start TDD implementation

# Quality Checks
make check        # Run all checks (lint, type, test)
make lint         # Run linters
make typecheck    # Type checking
make pre-commit   # Pre-commit validation

# Utilities
make clean        # Clean artifacts
make sync-thoughts # Sync knowledge base
make todo         # Show TODO items by priority
make metrics      # Generate metrics
```

## 💾 Knowledge Persistence

### Thoughts System
- Separate Git repository for AI knowledge
- Survives across Claude sessions
- Searchable via `.claude/index/`
- Version controlled

### Document Structure
```yaml
---
date: 2024-01-15T10:30:00Z
researcher: Claude Code
topic: "Authentication System Analysis"
tags: [research, auth, security]
status: complete
---

# Research findings...
```

## 🚦 Quality Gates

### Pre-commit Hooks
- ✅ Tests must exist
- ✅ Tests must pass
- ✅ No TODO(0) items
- ⚠️ Warns on missing tests for new code

### TODO Priority System
- `TODO(0)`: Critical - blocks commits
- `TODO(1)`: High - major issues
- `TODO(2)`: Medium - minor bugs
- `TODO(3)`: Low - nice to have
- `TODO(4)`: Questions
- `PERF`: Performance

## 🎯 Best Practices

### For New Projects
1. Start with `/new_project` for focused ideation
2. Define ONE core feature first
3. Write first test before any code
4. Use simplest possible stack
5. Deploy hello world quickly

### For Existing Projects
1. Research before planning
2. Add tests for code you modify
3. Gradually increase coverage
4. Follow existing patterns (unless bad)
5. Document discoveries

### TDD Discipline
1. Never write code before tests
2. One test at a time
3. Minimal implementation only
4. Refactor in small steps
5. Run tests constantly

## 📈 Success Metrics

Track these metrics:
- Test-first compliance: 100%
- Code coverage: ≥80%
- Test-to-code ratio: >1.0
- TODO(0) count: 0
- Build time: <1 minute

## 🛠️ Installation

### Prerequisites
- Git
- Make
- Your language toolchain (Python/Node/Go/Rust)
- Claude Code

### Setup Steps

1. **Clone into your project:**
   ```bash
   git clone [this-repo] ai-workflow
   cd your-project
   cp -r ai-workflow/.claude .
   cp -r ai-workflow/scripts .
   cp -r ai-workflow/.githooks .
   cp ai-workflow/Makefile .
   cp ai-workflow/CLAUDE.md .
   ```

2. **Initialize:**
   ```bash
   make setup
   ```

3. **Start developing:**
   ```bash
   make tdd
   ```

## 🔧 Customization

### Add Language Support
Edit `Makefile` to add your language:
```makefile
HAS_RUST := $(shell test -f Cargo.toml && echo "yes")

ifeq ($(HAS_RUST),yes)
    cargo test
endif
```

### Custom Commands
Add to `.claude/commands/`:
```markdown
# My Custom Command
[Command definition following template]
```

### Project-Specific Rules
Update `CLAUDE.md` with your standards:
```markdown
## Project Conventions
- Specific naming rules
- Architecture patterns
- Testing requirements
```

## 📚 Examples

### Python TDD Example
```python
# test_user.py (written first)
import pytest
from user import User

def test_user_creation():
    """RED phase - this fails initially"""
    user = User("Alice", "alice@example.com")
    assert user.name == "Alice"
    assert user.email == "alice@example.com"

def test_user_validation():
    """Test email validation"""
    with pytest.raises(ValueError):
        User("Bob", "invalid-email")

# user.py (written after tests fail)
class User:
    """GREEN phase - minimal implementation"""
    def __init__(self, name, email):
        if "@" not in email:
            raise ValueError("Invalid email")
        self.name = name
        self.email = email
```

### JavaScript TDD Example
```javascript
// user.test.js (written first)
describe('User', () => {
  it('should create user with valid data', () => {
    const user = new User('Alice', 'alice@example.com');
    expect(user.name).toBe('Alice');
    expect(user.email).toBe('alice@example.com');
  });

  it('should reject invalid email', () => {
    expect(() => new User('Bob', 'invalid')).toThrow();
  });
});

// user.js (written after tests fail)
class User {
  constructor(name, email) {
    if (!email.includes('@')) {
      throw new Error('Invalid email');
    }
    this.name = name;
    this.email = email;
  }
}
```

## 🤝 Contributing

This framework is designed to evolve. Contributions welcome!

1. Follow TDD practices
2. Update documentation
3. Add tests for new features
4. Keep commands focused

## 📄 License

MIT - Use freely in your projects

## 🙏 Credits

Inspired by:
- HumanLayer's development methodology
- Kent Beck's Test-Driven Development
- Domain-Driven Design principles
- Extreme Programming practices

## 💡 Tips

### For Maximum Efficiency
- Use parallel research tasks
- Keep plans small and focused
- Commit after each TDD phase
- Sync thoughts regularly
- Review metrics weekly

### Common Issues

**"No tests found" error:**
- Create at least one test file
- Use standard naming (test_*.py, *.test.js)

**Coverage too low:**
- Add edge case tests
- Test error conditions
- Include integration tests

**Tests failing:**
- Check test expectations
- Verify test data
- Run tests in isolation

## 🚨 Important

**TDD is NOT optional in this framework.**

Every feature must follow:
1. Test first (RED)
2. Code minimal (GREEN)
3. Improve safely (REFACTOR)

This discipline ensures:
- High quality code
- Living documentation
- Confidence in changes
- Faster debugging
- Better design

---

*Remember: The test you write is the first user of your code. Make it a good one.*
# Research Codebase Command

You are tasked with comprehensively researching and understanding a codebase, whether it's an existing project (brownfield) or preparing context for a new project (greenfield). Your research should be thorough, systematic, and provide actionable insights.

## Command Usage
Invoked with: `/research_codebase` or `/research_codebase [specific topic/area]`

## Initial Response

When invoked, immediately determine the project type:

1. **Check if this is a new project** (no src/, lib/, or app/ directories):
   ```
   I'll research the development environment and patterns to establish for this new project.
   ```

2. **For existing projects**:
   ```
   I'll comprehensively research this codebase to understand its architecture, patterns, and implementation details.
   ```

## Phase 1: Environment Discovery

First, understand what we're working with:

```bash
# Detect project type and structure
ls -la
find . -type f -name "package.json" -o -name "requirements.txt" -o -name "go.mod" -o -name "Cargo.toml" | head -5
```

Based on findings, determine:
- Primary language(s)
- Framework(s) in use
- Project structure pattern
- Test framework(s)

## Phase 2: Parallel Research Tasks

Spawn multiple research tasks IN PARALLEL for efficiency:

### For Existing Codebases

```python
tasks = [
    Task("Find entry points",
         "Locate all main entry points (main.py, index.js, main.go, etc). 
          Find where the application starts and trace the initialization flow.
          Return specific file:line references.",
         "codebase-locator"),
    
    Task("Analyze architecture", 
         "Identify the architecture pattern (MVC, layers, hexagonal, etc).
          Find the core business logic location.
          Map the data flow from entry to exit.
          Return a high-level architecture summary.",
         "codebase-analyzer"),
    
    Task("Discover patterns",
         "Find coding patterns and conventions used.
          Identify naming conventions, file organization, and common utilities.
          Look for dependency injection, error handling patterns, and testing approaches.",
         "codebase-pattern-finder"),
    
    Task("Locate tests",
         "Find all test files and identify testing patterns.
          Determine test coverage areas and testing philosophy.
          Check for TDD indicators (test-first commits, high coverage).",
         "codebase-locator"),
    
    Task("Find documentation",
         "Locate all documentation including README, docs/, comments.
          Find architecture decision records (ADRs) if they exist.
          Look for API documentation and examples.",
         "thoughts-locator")
]
```

### For New Projects (Greenfield)

```python
tasks = [
    Task("Research best practices",
         "Find current best practices for [detected language/framework].
          Focus on project structure, testing setup, and tooling.
          Look for 'awesome-X' lists and recent starter templates.",
         "web-search-researcher"),
    
    Task("Find similar projects",
         "Search GitHub for similar simple projects in this domain.
          Focus on projects with good star/fork ratio and recent updates.
          Extract their structure and key dependencies.",
         "web-search-researcher"),
    
    Task("Identify testing patterns",
         "Find modern testing setup for [detected stack].
          Include test runners, assertion libraries, and mocking approaches.
          Focus on TDD-friendly configurations.",
         "web-search-researcher")
]
```

## Phase 3: Deep Dive Reading

After tasks complete, read critical files COMPLETELY:

```python
# Files to read based on research results
critical_files = [
    "README.md",  # Always first
    "CONTRIBUTING.md",  # Development guidelines
    "{entry_point}",  # Main file identified
    "{config_file}",  # Main configuration
    "{test_example}",  # Representative test file
]

for file in critical_files:
    Read(file)  # Read ENTIRE file, no limits
```

## Phase 4: Knowledge Synthesis

Create a research document in thoughts/shared/research/:

```markdown
---
date: [ISO timestamp]
researcher: Claude Code
topic: "[Codebase Research: Project Name]"
tags: [research, architecture, patterns, testing]
status: complete
---

# Research: [Project Name] Codebase Analysis

## Executive Summary
[2-3 sentences describing the project and its state]

## Project Structure
```
[Visual tree of important directories]
```

## Architecture Overview
- **Pattern**: [MVC, Layered, etc.]
- **Entry Points**: 
  - `main.py:15` - Application initialization
  - `app.js:1` - Express server setup
- **Core Business Logic**: `src/domain/` or equivalent
- **Data Layer**: [Database/storage approach]

## Technology Stack
- **Language**: [Version and key features used]
- **Framework**: [Main framework and version]
- **Testing**: [Test framework and approach]
- **Build Tools**: [Build/bundle tools]
- **Dependencies**: [Key 3-5 dependencies]

## Development Patterns

### Code Organization
- [Pattern description with examples]
- File naming: `snake_case.py` or `camelCase.js`
- Module structure: [How code is organized]

### Testing Approach
- **Coverage**: [Current coverage if available]
- **TDD Indicators**: [Evidence of TDD or lack thereof]
- **Test Organization**: [How tests are structured]
- **Testing Patterns**:
  ```python
  # Example test pattern from codebase
  def test_example():
      # Arrange
      # Act  
      # Assert
  ```

### Error Handling
[How errors are handled with code example]

### State Management
[How application state is managed]

## Key Discoveries

### Strengths
1. [What's done well]
2. [Good patterns to follow]

### Improvement Opportunities
1. [Missing tests]
2. [Code debt]
3. [Performance issues]

### TDD Opportunities
1. [Areas lacking tests]
2. [Complex logic needing tests]
3. [Refactoring candidates]

## Development Workflow

### Current Git Workflow
- Branching strategy: [main/develop or other]
- Commit patterns: [Conventional commits or other]
- PR process: [If evident from history]

### Build & Deploy
- Build command: `make build` or equivalent
- Test command: `npm test` or equivalent
- Deploy process: [If documented]

## Recommendations

### Immediate Actions
1. [Most critical improvement]
2. [Quick win]

### Testing Strategy
1. Add tests for [specific area]
2. Implement TDD for new features
3. Increase coverage in [critical path]

### Architecture Improvements
1. [Refactoring opportunity]
2. [Pattern to introduce]

## Files to Review for Deep Understanding
Priority order:
1. `path/to/file.ext` - [Why it's important]
2. `path/to/file.ext` - [Why it's important]
3. `path/to/file.ext` - [Why it's important]

## Questions for Team/Decisions Needed
1. [Architectural decision needed]
2. [Clarification required]
```

## Phase 5: Create Initial TODO List

Use TodoWrite to track discovered work:

```python
todos = [
    {"content": "Add tests for uncovered critical path", "status": "pending"},
    {"content": "Document API endpoints", "status": "pending"},
    {"content": "Refactor [specific module]", "status": "pending"},
    {"content": "Set up TDD workflow", "status": "pending"},
]
```

## Phase 6: Final Summary

Present to user:

```
Research complete! I've analyzed your codebase and documented my findings in:
`thoughts/shared/research/[timestamp]_codebase_analysis.md`

## Key Findings:
- **Architecture**: [Pattern and structure]
- **Test Coverage**: [Current state]
- **Tech Stack**: [Primary technologies]
- **Code Quality**: [Overall assessment]

## Critical Observations:
1. [Most important discovery]
2. [Second important discovery]
3. [Third important discovery]

## Recommended Next Steps:
1. [Immediate action]
2. [Important improvement]
3. [Strategic change]

Would you like me to:
- Create an implementation plan for improvements?
- Set up TDD workflow?
- Start working on specific issues?
```

## Special Handling

### For Monorepos
- Research each package/service separately
- Identify shared dependencies
- Map inter-service communication

### For Legacy Code
- Focus on finding test seams
- Identify refactoring opportunities
- Document undocumented behaviors

### For No Tests
- Immediately flag as high risk
- Propose test strategy
- Identify critical paths to test first

## Important Notes

1. **ALWAYS read files completely** - Never use offset/limit unless file is truly massive
2. **Research in parallel** - Spawn all research tasks at once for speed
3. **Document everything** - Future AI sessions need this context
4. **Focus on patterns** - Don't document every file, document patterns
5. **Identify TDD opportunities** - Always look for where tests are missing
6. **Be critical** - Point out problems, don't just describe what exists
7. **Provide actionable insights** - Every observation should lead to an action

## Common Anti-Patterns to Flag

- ❌ No tests or low coverage
- ❌ Inconsistent code style
- ❌ Mixed concerns (business logic in controllers)
- ❌ Hard-coded configuration
- ❌ No error handling
- ❌ Circular dependencies
- ❌ God classes/modules
- ❌ Copy-paste code
- ❌ No documentation
- ❌ Database queries in views/UI

## Output Files Created

1. `thoughts/shared/research/[timestamp]_codebase_analysis.md` - Main research
2. `thoughts/shared/research/[timestamp]_architecture_diagram.md` - If complex
3. `thoughts/shared/research/[timestamp]_test_strategy.md` - If no tests exist
4. Updated TODO list via TodoWrite tool
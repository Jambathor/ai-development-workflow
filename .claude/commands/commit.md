# Commit Command - TDD-Aware Git Commits

You are tasked with creating meaningful commit messages that document the TDD phase and changes made.

## Command Usage
Invoked with: `/commit` or `/commit [optional message context]`

## Process

### Step 1: Analyze Changes
```bash
# Check what's staged
git diff --cached --stat

# Check detailed changes
git diff --cached

# Identify file types changed
git diff --cached --name-only
```

### Step 2: Identify TDD Phase

Determine which TDD phase these changes represent:

1. **RED Phase** (test:)
   - New test files added
   - Tests added to existing files
   - Tests that are expected to fail

2. **GREEN Phase** (feat: or fix:)
   - Implementation code added
   - Minimal code to make tests pass
   - Bug fixes with tests

3. **REFACTOR Phase** (refactor:)
   - Code improvements
   - No behavior changes
   - Tests remain green

### Step 3: Generate Commit Message

Format:
```
<type>: <short description>

[TDD Phase: RED|GREEN|REFACTOR]

- <what changed>
- <why it changed>
- Test coverage: <X>%

Co-authored-by: Claude <noreply@anthropic.com>
```

## Commit Types

- `test`: Adding or modifying tests (usually RED phase)
- `feat`: New feature implementation (usually GREEN phase)
- `fix`: Bug fixes (with test first)
- `refactor`: Code improvements (REFACTOR phase)
- `docs`: Documentation changes only
- `style`: Formatting, missing semicolons, etc.
- `chore`: Build process, tools, dependencies
- `perf`: Performance improvements
- `ci`: CI/CD configuration changes

## Examples

### RED Phase Commit
```
test: Add user authentication tests

[TDD Phase: RED]

- Added tests for login functionality
- Added tests for password validation
- Added edge case tests for auth errors
- All tests currently failing as expected

Co-authored-by: Claude <noreply@anthropic.com>
```

### GREEN Phase Commit
```
feat: Implement user authentication

[TDD Phase: GREEN]

- Minimal implementation to pass auth tests
- Added login endpoint
- Added password validation
- Test coverage: 85%

Co-authored-by: Claude <noreply@anthropic.com>
```

### REFACTOR Phase Commit
```
refactor: Extract auth validation logic

[TDD Phase: REFACTOR]

- Extracted validation to separate module
- Improved error messages
- Added type hints
- All tests still passing
- Test coverage: 87%

Co-authored-by: Claude <noreply@anthropic.com>
```

## Step 4: Check Before Committing

Before creating the commit:

1. **Verify tests pass** (except in RED phase)
   ```bash
   make test
   ```

2. **Check for TODO(0)**
   ```bash
   grep -r "TODO(0)" --include="*.py" --include="*.js" .
   ```

3. **Verify coverage** (if available)
   ```bash
   make coverage
   ```

## Step 5: Create Commit

```bash
git commit -m "<message>"
```

Or for multi-line messages:
```bash
git commit -m "type: summary" -m "" -m "[TDD Phase: PHASE]" -m "" -m "- Detail 1" -m "- Detail 2"
```

## Special Cases

### Multiple TDD Phases
If changes span multiple phases:
```
feat: Complete authentication feature

[TDD Phase: RED->GREEN->REFACTOR]

- Added comprehensive test suite
- Implemented all auth endpoints
- Refactored for clarity
- Test coverage: 92%
```

### Non-TDD Commits
For changes not following TDD (should be rare):
```
docs: Update API documentation

- Added examples for auth endpoints
- Fixed typos in README
- Updated setup instructions
```

### Work in Progress
For incomplete work (avoid if possible):
```
wip: Partial implementation of feature

[TDD Phase: GREEN - In Progress]

- Some tests passing (3/7)
- Basic functionality working
- TODO: Complete error handling
```

## Important Rules

1. **Always indicate TDD phase** for code changes
2. **Include test coverage** when available
3. **Be specific** about what changed
4. **Keep first line under 50 characters**
5. **Use imperative mood** ("Add" not "Added")
6. **Reference issues** if applicable (#123)
7. **Sign commits** if required by project

## Commit Message Quality Checklist

- [ ] Type prefix is correct
- [ ] TDD phase is indicated
- [ ] Summary is clear and concise
- [ ] Details explain what and why
- [ ] Test information included
- [ ] Co-authored attribution added
- [ ] No TODO(0) items included
- [ ] Tests pass (except RED phase)

## Anti-Patterns to Avoid

- ❌ "Fixed stuff"
- ❌ "WIP"
- ❌ "Updated files"
- ❌ Missing TDD phase
- ❌ No test information
- ❌ Mixing multiple features
- ❌ Committing commented code
- ❌ Including debug prints
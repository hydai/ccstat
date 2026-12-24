# Contributing to ccstat

Thank you for your interest in contributing to ccstat! This guide covers local development, testing, and pull requests.

## Code of Conduct

By participating in this project, you agree to abide by our code of conduct: be respectful, inclusive, and constructive in all interactions.

## Getting Started

1. Fork [hydai/ccstat](https://github.com/hydai/ccstat) on GitHub.
2. Clone your fork locally:
   ```bash
   git clone https://github.com/yourusername/ccstat.git
   cd ccstat
   ```
3. Add the upstream remote:
   ```bash
   git remote add upstream https://github.com/hydai/ccstat.git
   ```
4. Create a feature branch:
   ```bash
   git checkout -b feature/your-feature-name
   ```

## Development Setup

### Prerequisites

- Current stable Rust with edition 2024 support
- Cargo (comes with Rust)
- Git

### Building

```bash
# Debug build
cargo build

# Release build
cargo build --release

# Run the program
cargo run -- daily
```

### Testing

```bash
# Run all tests
cargo test --workspace

# Run tests with output
cargo test -- --nocapture

# Run specific test
cargo test test_name

# Run tests in release mode
cargo test --release
```

### Code Quality

Before submitting a PR, ensure your code passes all checks:

```bash
# Format code
cargo fmt

# Run linter
cargo clippy -- -D warnings

# Check documentation
cargo doc --no-deps

# Run all checks
cargo fmt && cargo clippy -- -D warnings && cargo test
```

## Project Structure

```
ccstat/
├── src/                       # CLI, aggregation, live monitoring, and statusline
├── crates/
│   ├── ccstat-core/           # Shared types, filters, and errors
│   ├── ccstat-pricing/        # Pricing data and cost calculations
│   ├── ccstat-provider-*/     # Usage data loaders
│   ├── ccstat-terminal/       # Report formatting and live dashboard
│   └── ccstat-mcp/            # MCP server stub
├── tests/                     # Integration tests
├── benches/                   # Benchmarks
└── examples/                  # Library examples
```

Each published crate ships a copy of the root `LICENSE`. When adding a crate
or updating the notices, copy `LICENSE` into each affected crate directory.
Run `scripts/check-package-licenses.sh` from a clean checkout to verify the packaged files.

## Making Changes

### Coding Standards

1. **Follow Rust conventions**: Use `cargo fmt` and follow Rust API guidelines
2. **Use strong typing**: Prefer newtypes over primitive types
3. **Handle errors properly**: Use `Result<T, E>` and avoid `unwrap()` in production code
4. **Write tests**: Every new feature should have tests
5. **Document public APIs**: All public functions need documentation
6. **Keep it simple**: Prefer clarity over cleverness

### Commit Messages

Follow conventional commits format:

```
type(scope): subject

body

footer
```

Types:
- `feat`: New feature
- `fix`: Bug fix
- `docs`: Documentation changes
- `style`: Code style changes (formatting, etc.)
- `refactor`: Code refactoring
- `perf`: Performance improvements
- `test`: Test additions or fixes
- `chore`: Build process or auxiliary tool changes

Example:
```
feat(aggregation): add support for hourly reports

Implement hourly aggregation to complement existing daily/monthly reports.
This allows for more granular usage tracking.

Closes #123
```

### Pull Request Process

1. **Update your fork**:
   ```bash
   git fetch upstream
   git rebase upstream/master
   ```

2. **Make your changes**:
   - Write clean, documented code
   - Add tests for new functionality
   - Update documentation if needed

3. **Test thoroughly**:
   ```bash
   cargo test
   cargo clippy -- -D warnings
   cargo fmt -- --check
   ```

4. **Push to your fork**:
   ```bash
   git push origin feature/your-feature-name
   ```

5. **Create Pull Request**:
   - Use a clear, descriptive title
   - Reference any related issues
   - Describe what changes you made and why
   - Include screenshots for UI changes

### Pull Request Template

```markdown
## Description
Brief description of changes

## Type of Change
- [ ] Bug fix
- [ ] New feature
- [ ] Breaking change
- [ ] Documentation update

## Testing
- [ ] Unit tests pass
- [ ] Integration tests pass
- [ ] Manual testing completed

## Checklist
- [ ] Code follows project style
- [ ] Self-review completed
- [ ] Documentation updated
- [ ] Tests added/updated
- [ ] No warnings from clippy
```

## Testing Guidelines

### Unit Tests

Place unit tests in the same file as the code:

```rust
#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn test_function_name() {
        // Test implementation
    }
}
```

### Integration Tests

Place integration tests in `tests/` directory:

```rust
// tests/integration_test.rs
use ccstat::TokenCounts;

#[test]
fn test_token_total() {
    let tokens = TokenCounts::new(100, 20, 10, 5);
    assert_eq!(tokens.total(), 135);
}
```

### Benchmarks

Add benchmarks for performance-critical code:

```rust
// benches/parsing.rs
use criterion::{black_box, criterion_group, criterion_main, Criterion};

fn benchmark_jsonl_parsing(c: &mut Criterion) {
    c.bench_function("parse 1000 entries", |b| {
        b.iter(|| {
            // Benchmark code
        })
    });
}
```

## Documentation

### Code Documentation

Document all public items:

```rust
/// Calculate the cost for token usage.
///
/// # Arguments
///
/// * `tokens` - Token counts for the usage
/// * `model_name` - Name of the model used
///
/// # Returns
///
/// The calculated cost in USD
///
/// # Errors
///
/// Returns `CcstatError::UnknownModel` if the model pricing is not found
pub async fn calculate_cost(
    &self,
    tokens: &TokenCounts,
    model_name: &ModelName,
) -> Result<f64> {
    // Implementation
}
```

### README Updates

Update the README when adding:
- New features
- New command-line options
- Breaking changes
- New dependencies

## Release Process

1. Update version in `Cargo.toml`
2. Update CHANGELOG.md
3. Create a git tag: `git tag -a v0.1.0 -m "Release version 0.1.0"`
4. Push tag: `git push upstream v0.1.0`
5. GitHub Actions will build and create release

## Getting Help

- Open an issue for bugs or feature requests
- Join discussions in existing issues
- Ask questions in pull requests
- Check existing documentation

## Recognition

Contributors will be recognized in:
- The project README
- Release notes
- GitHub contributors page

Thank you for contributing to ccstat!

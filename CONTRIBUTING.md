# Contributing to Windows 11 Debloater 🤝

Thank you for your interest in contributing! This project aims to help users regain control over their Windows 11 systems.

## 🚀 Quick Start for Contributors

1. **Fork** the repository
2. **Clone** your fork locally
3. **Create** a feature branch
4. **Make** your changes
5. **Test** thoroughly on Windows 11
6. **Submit** a pull request

## 🎯 Areas Where We Need Help

### **High Priority:**
- 🔍 Additional bloatware app identification
- 🌐 Localization for different regions
- 🧪 Testing on different Windows 11 editions
- 📚 Documentation improvements

### **Medium Priority:**
- 🎨 GUI version of the script
- ⚡ Performance optimization suggestions
- 🔧 Advanced registry tweaks
- 📊 Before/after metrics collection

### **Low Priority:**
- 🎭 Custom themes/branding
- 📱 Mobile device debloating
- 🎮 Gaming-specific optimizations

## 🛠️ Development Guidelines

### **Code Standards:**
- Use PowerShell best practices
- Include error handling with try/catch
- Add verbose output for debugging
- Comment complex registry modifications
- Follow existing naming conventions

### **Testing Requirements:**
```powershell
# Test your changes on:
- Windows 11 Home
- Windows 11 Pro
- Windows 11 Education
- Windows 11 Enterprise

# Verify:
- No system instability
- Reversible changes
- Clear error messages
- Restore point creation
```

### **Documentation Standards:**
- Update README.md for new features
- Add inline comments for complex logic
- Include examples for new parameters
- Document any breaking changes

## 📝 Contribution Types

### **🐛 Bug Reports**
When reporting bugs, please include:
- Windows 11 version and build
- PowerShell version
- Complete error message
- Steps to reproduce
- Expected vs actual behavior

**Template:**
```markdown
## Bug Description
Brief description of the issue

## Environment
- Windows Version:
- PowerShell Version:
- Script Version:

## Steps to Reproduce
1.
2.
3.

## Expected Behavior
What should happen

## Actual Behavior
What actually happened

## Error Message
```
Full error message here
```

## Additional Context
Any other relevant information
```

### **💡 Feature Requests**
For new features, please include:
- Clear description of the feature
- Use case and benefits
- Potential implementation approach
- Any security/stability concerns

### **🔧 Code Contributions**

**Pull Request Process:**
1. Ensure your code follows our standards
2. Test on multiple Windows 11 editions
3. Update documentation as needed
4. Include a clear description of changes
5. Reference any related issues

**PR Template:**
```markdown
## Description
Brief description of changes

## Type of Change
- [ ] Bug fix
- [ ] New feature
- [ ] Breaking change
- [ ] Documentation update

## Testing
- [ ] Tested on Windows 11 Home
- [ ] Tested on Windows 11 Pro
- [ ] Tested restore functionality
- [ ] No system instability

## Checklist
- [ ] Code follows project standards
- [ ] Self-review completed
- [ ] Documentation updated
- [ ] No breaking changes (or documented)
```

## 🧪 Testing Guidelines

### **Required Tests:**
```powershell
# Before submitting, verify:
1. Script runs without errors
2. System remains stable after reboot
3. Restore point is created successfully
4. Changes can be reverted
5. No essential Windows features broken
```

### **Test Environment Setup:**
```powershell
# Recommended testing approach:
1. Use VM or secondary machine
2. Create manual restore point
3. Run your modified script
4. Test system functionality
5. Verify rollback works
```

## 📋 Code Review Process

All contributions go through code review:

1. **Automated checks** (if implemented)
2. **Manual review** by maintainers
3. **Testing verification**
4. **Merge** after approval

## 🏷️ Versioning and Releases

We use semantic versioning:
- **MAJOR**: Breaking changes
- **MINOR**: New features
- **PATCH**: Bug fixes

## 🤔 Questions?

- 💬 **Discussions:** Use GitHub Discussions for questions
- 🐛 **Issues:** Use GitHub Issues for bugs
- 📧 **Direct contact:** Create an issue for maintainer contact

## 🙏 Recognition

Contributors will be:
- Listed in the README contributors section
- Credited in release notes
- Given recognition in commit history

## 📜 Code of Conduct

### **Our Standards:**
- **Respectful** communication
- **Constructive** feedback
- **Collaborative** problem-solving
- **Inclusive** environment

### **Unacceptable Behavior:**
- Harassment or discrimination
- Malicious code contributions
- Spam or off-topic content
- Violation of others' privacy

## 🎯 Getting Started

Ready to contribute? Here's how:

1. **Check existing issues** for something to work on
2. **Create an issue** if you have a new idea
3. **Fork and clone** the repository
4. **Make your changes** following our guidelines
5. **Submit a pull request** with clear description

**Thank you for helping make Windows 11 better for everyone! 🚀**
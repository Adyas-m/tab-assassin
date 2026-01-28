# Project list
$projects = @(
    @{name="video-fingerprinting"; desc="Perceptual video hashing and scene-level similarity search for content protection"},
    @{name="graph-embeddings"; desc="Real-time social graph embedding pipeline with incremental updates"},
    @{name="prompt-injection-defense"; desc="Multi-layer security framework for LLM applications"},
    @{name="coldstart-recommender"; desc="Multi-armed bandit system for instant personalization"},
    @{name="tab-assassin"; desc="Smart browser extension for intelligent tab management"},
    @{name="do-nothing-app"; desc="The most honest productivity app ever made"},
    @{name="git-commit-ai"; desc="AI-powered commit message generator from git diff"},
    @{name="code-mood-ring"; desc="Analyzes your code and reveals your emotional state"}
)

foreach ($project in $projects) {
    $name = $project.name
    $desc = $project.desc
    
    Write-Host "Creating $name..." -ForegroundColor Green
    
    # Determine folder (flagship vs side project)
    if ($name -in @("video-fingerprinting", "graph-embeddings", "prompt-injection-defense", "coldstart-recommender")) {
        $folder = "flagship-projects"
    } else {
        $folder = "side-projects"
    }
    
    # Create directory
    New-Item -ItemType Directory -Path "$folder\$name" -Force | Out-Null
    Set-Location "$folder\$name"
    
    # Create README
    @"
# $($name -replace '-', ' ' | ForEach-Object {(Get-Culture).TextInfo.ToTitleCase($_)})

> $desc

## Overview
[Problem statement and motivation - to be filled]

## Features
- [ ] Core functionality
- [ ] API/CLI interface
- [ ] Documentation
- [ ] Tests

## Quick Start
\`\`\`bash
# Installation instructions coming soon
\`\`\`

## Tech Stack
- [Technologies to be determined]

## Roadmap
### Week 1 MVP
- [ ] Basic functionality
- [ ] Working demo
- [ ] Documentation

### Future Enhancements
- [ ] Advanced features
- [ ] Performance optimization
- [ ] Research paper

## Contributing
Contributions welcome! Please see [CONTRIBUTING.md](CONTRIBUTING.md) for guidelines.

## License
MIT License - see [LICENSE](LICENSE) for details.

## Contact
- GitHub: [@adyas-m](https://github.com/adyas-m)
- Email: maytas9d@gmail.com
"@ | Out-File -FilePath "README.md" -Encoding UTF8
    
    # Create LICENSE
    @"
MIT License

Copyright (c) 2025 Madhumita

Permission is hereby granted, free of charge, to any person obtaining a copy
of this software and associated documentation files (the "Software"), to deal
in the Software without restriction, including without limitation the rights
to use, copy, modify, merge, publish, distribute, sublicense, and/or sell
copies of the Software, and to permit persons to whom the Software is
furnished to do so, subject to the following conditions:

The above copyright notice and this permission notice shall be included in all
copies or substantial portions of the Software.

THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE
AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER
LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM,
OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE
SOFTWARE.
"@ | Out-File -FilePath "LICENSE" -Encoding UTF8
    
    # Initialize Git
    git init
    git add .
    git commit -m "init: project structure and documentation"
    
    # Create GitHub repo
    gh repo create $name --public --source=. --push --description $desc
    
    # Return to root
    Set-Location ../..
    
    Write-Host "✓ $name created successfully!" -ForegroundColor Cyan
}

Write-Host "All 8 projects created!"

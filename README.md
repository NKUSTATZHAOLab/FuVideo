# NKUZhao Lab

> **Template Repository** — Use this repository as a starting point for all research code projects in the NKUZhao Lab.

## FuVideo

See the [FuVideo project](FuVideo/README.md) for setup and usage.

## Research Directions

- **Sampling Methods** — Developing efficient sampling algorithms for high-dimensional data
- **Diffusion Models** — Generative modeling with diffusion-based approaches
- **Graph Neural Networks** — Learning on graph-structured data

## Members

### Principal Investigator

- **Weichen Zhao** ([@WeichenZhao1996](https://github.com/WeichenZhao1996)) — Generative modeling, diffusion models, graph neural networks

### Current Students

<!-- Students will be added as they join the lab -->
*No students yet — positions available!*

### Alumni

<!-- Alumni will be listed here -->

## How to Join

We are always looking for motivated students! If you are interested in joining the lab:

1. Read about our research directions above.
2. Email Weichen Zhao at zhaoweichen@nankai.edu.cn with:
   - Your CV/resume
   - A brief statement of research interests
   - Your transcript (unofficial is fine)
3. We will schedule a meeting to discuss potential projects.

## Project Structure

```
lab-template/
├── src/                # Source code
├── data/               # Data files (ignored by git by default)
├── tests/              # Unit tests
├── docs/               # Documentation
├── scripts/            # Utility scripts (including pre-push hook)
├── .github/            # GitHub configuration
│   ├── workflows/      # CI/CD workflows
│   ├── ISSUE_TEMPLATE/ # Issue templates
│   └── ...
├── .editorconfig       # Editor configuration
├── .pre-commit-config.yaml  # Pre-commit hooks
├── pyproject.toml      # Python project configuration
├── CONTRIBUTING.md     # Contribution guidelines
├── CODE_OF_CONDUCT.md  # Code of conduct
├── CITATION.cff        # Citation metadata
└── README.md           # This file
```

## Quick Start

### Prerequisites

- Python 3.11+
- Git
- GitHub account

### Setup

```bash
# Clone the repository
git clone https://github.com/WeichenZhao1996/lab-template.git
cd lab-template

# Create a virtual environment
python -m venv venv
source venv/bin/activate  # On Windows: venv\Scripts\activate

# Install development dependencies
pip install -e ".[dev]"

# Install pre-commit hooks
pre-commit install

# Set up the pre-push hook (optional but recommended)
cp scripts/pre-push .git/hooks/pre-push
chmod +x .git/hooks/pre-push
```

### Running Tests

```bash
pytest
```

## License

This project is licensed under the MIT License — see the [LICENSE](LICENSE) file for details.

## Citation

If you use this code in your research, please cite it using the metadata in [CITATION.cff](CITATION.cff).

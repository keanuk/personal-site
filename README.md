# Keanu Kerr's Personal Website

A modern personal portfolio website showcasing work experience, skills, education, and projects.

Built with **SvelteKit** for optimal performance and modern web standards.

## Features

- 🚀 Static site generation with SvelteKit
- 📱 Fully responsive design
- ⚡ Fast loading and optimized performance
- 🎨 Clean, professional design
- 📄 Downloadable resume
- 🔗 Social media integration
- ♿ Accessible navigation and interactions

## Tech Stack

- **Framework**: SvelteKit
- **Language**: TypeScript
- **Runtime**: Node.js
- **Styling**: Modern CSS with custom properties
- **Build Tool**: Vite
- **Task Runner**: npm scripts + just
- **Deployment**: GitHub Pages
- **CI/CD**: GitHub Actions

## Development

### Prerequisites

- [Node.js](https://nodejs.org/) 22.17+
- npm
- [just](https://github.com/casey/just) (optional command runner)

### Setup

1. Clone the repository:

```bash
git clone https://github.com/keanuk/personal-site.git
cd personal-site
```

2. **With npm**:

```bash
# Install dependencies
npm install

# Start development server
npm run dev
```

**Or with just**:

```bash
# Install dependencies
just install

# Start development server
just dev
```

The site will be available at `http://localhost:5173`

### Available Commands

**With npm**:

- `npm run dev` - Start development server
- `npm run build` - Build for production
- `npm run preview` - Preview production build locally
- `npm run check` - Run type checking
- `npm run lint` - Run Prettier check and ESLint
- `npm run format` - Format code with Prettier
- `npm run verify` - Run all checks (lint + type check)
- `npm run clean` - Clean build artifacts
- `npm run deploy` - Build and deploy to GitHub Pages

**With just**:

- `just dev` - Start development server
- `just build` - Build for production
- `just preview` - Preview production build locally
- `just check` - Run type checking
- `just lint` - Run Prettier check and ESLint
- `just format` - Format code with Prettier
- `just clean` - Clean build artifacts
- `just verify` - Run all checks (lint + type check)
- `just ci` - Run the full CI pipeline (`npm ci`, lint, check, build)
- `just analyze` - Inspect build output sizes

## Deployment

The site automatically deploys to GitHub Pages when changes are pushed to the main branch via GitHub Actions.

For manual deployment:

**With npm**:

```bash
npm run deploy
```

**With just**:

```bash
just deploy
```

## Project Structure

```
personal-site/
├── src/
│   ├── lib/
│   │   ├── components/     # Reusable Svelte components
│   │   └── data.ts        # Personal information and content
│   ├── routes/            # SvelteKit routes
│   ├── app.css           # Global styles
│   └── app.html          # HTML template
├── static/               # Static assets (images, icons, documents)
└── build/               # Production build output
```

## Customization

To adapt this site for your own use:

1. Update personal information in `src/lib/data.ts`
2. Replace images and icons in `static/`
3. Modify styling in `src/app.css` and component styles
4. Update the CNAME file with your domain
5. Configure GitHub Pages in your repository settings

## License

This project is open source and available under the [MIT License](LICENSE).

## Contact

- **Email**: keanu@kerr.us
- **LinkedIn**: [linkedin.com/in/keanukerr](https://www.linkedin.com/in/keanukerr/)
- **GitHub**: [github.com/keanuk](https://github.com/keanuk)

---

Built with ❤️ using SvelteKit

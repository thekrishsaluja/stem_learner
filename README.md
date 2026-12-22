# STEM Learner

Interactive web lessons for undergraduate STEM topics. No build step —
open `index.html`, or serve the folder with `python3 -m http.server`.

- **Organic Chemistry** (`orgchem.html`) — hybridization, resonance,
  pKa, mechanisms, stereochemistry, molecular properties. Loads
  Three.js from a CDN, so this page needs an internet connection.
- **General Chemistry** (`genchem.html`) — periodic trends, gas laws,
  equilibrium and Le Chatelier, titration curves, thermochemistry and
  kinetics. Canvas only.
- **Electricity & Magnetism** (`em.html`) — Coulomb's law, electric
  fields, magnetic field of a wire, Faraday's law. Canvas only.
- Mechanics next.

MW, H-bond counts and polar surface area are checked against RDKit.
LogP is a rough estimate and reaction energies are illustrative.

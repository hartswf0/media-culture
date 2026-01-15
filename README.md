# LMC 2400 — Course Operating System

A "Course OS" for **LMC 2400: Media & Culture (Spring 2026)**. This project treats the syllabus not as a static document, but as an interactive, navigable operating system that evolves throughout the semester.

## 🚀 Quick Start

Because this project uses external JSON data (`spine_ribs_both.json`) and iframe integrations, it works best when served via a local web server (to avoid CORS errors).

1.  **Open Terminal** in this directory.
2.  **Start a server**:
    ```bash
    python3 -m http.server 8000
    ```
3.  **View the OS**:
    Open [http://localhost:8000](http://localhost:8000) in your browser.

## 📂 Project Structure

*   **`index.html`**: The main entry point. Contains the "Course OS" interface, navigation (Home, Schedule, Work, DL, Atlas, Myth, Notes), and the core logic for the windowing system.
*   **`time-atlas.html`**: A specialized horizontal timeline visualization. It loads data from `spine_ribs_both.json` to visualize the semester's "Theory" vs "Media" tracks in a Gantt-style view.
*   **`spine_ribs_both.json`**: The central data spine. Contains all session dates, readings, assignments, and events. This file powers the Time Atlas.
*   **`LMC 2400 _ Spring 2026.html`**: A static/legacy version of the syllabus (reference only).

## ✨ Features

*   **Dynamic Schedule**: Week-by-week breakdown with "current week" highlighting.
*   **Interactive Apps**:
    *   **Carrot Search (`Cmd+K`)**: Universal search for readings and sessions.
    *   **Reader**: An OS-window style reading pane.
    *   **Time Atlas**: A big-picture view of the semester's intellectual arc.
    *   **Myth-OS**: Embedded visualization of the "Myth as Operating System" concept.
    *   **Notes**: Local-storage based scratchpad (persists in your browser).
*   **Deep Linking**: Every tab and week is linkable (e.g., `#tab=schedule`, `#week=3`).

## 🛠 Customization

### Updating Dates
*   **Main Schedule**: Edit the `DATA.sessions` object in `index.html`.
*   **Time Atlas**: Edit the `sessions` array in `spine_ribs_both.json`.

### Adding Readings/Events
*   Edit `spine_ribs_both.json` to add new events to the `events` array. Ensure they have the correct `week` and `channel` (A/B).

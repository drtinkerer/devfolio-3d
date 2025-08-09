# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Project Overview

This is Bruno Simon's 2019 portfolio - a 3D interactive website built with Three.js, featuring a drivable car that users can control to explore different portfolio sections. The project uses Vite as the build system and includes physics simulation, audio, and custom shaders.

## Development Commands

```bash
# Install dependencies
npm install

# Start development server (serves at localhost:5173 by default with Vite)
npm run dev

# Build for production (outputs to dist/ directory)
npm run build
```

## Architecture Overview

### Core Application Structure
- **Entry Point**: `src/index.js` initializes the Application class
- **Main Application**: `src/javascript/Application.js` - orchestrates the entire 3D experience
- **World System**: `src/javascript/World/index.js` - manages all 3D objects, physics, and interactions
- **Resources**: `src/javascript/Resources.js` - handles asset loading (models, textures, sounds)

### Key Systems

#### 3D Rendering & Post-Processing
- Uses Three.js with WebGL renderer
- Custom post-processing pipeline with blur and glow effects (`Passes/`)
- Custom shaders in `src/shaders/` (GLSL files loaded via vite-plugin-glsl)

#### Physics & Car Mechanics
- **Physics**: `World/Physics.js` - Cannon.js physics simulation
- **Car**: `World/Car.js` - vehicle mechanics with multiple engine types
- **Controls**: `World/Controls.js` - keyboard/touch input handling

#### Interactive Sections
Located in `World/Sections/`:
- `IntroSection.js` - Welcome area with instructions
- `ProjectsSection.js` - Portfolio project displays
- `InformationSection.js` - Contact and personal info
- `PlaygroundSection.js` - Interactive area with physics objects
- `CrossroadsSection.js` - Navigation hub

#### Audio System
- **Sounds**: `World/Sounds.js` - Howler.js integration
- Engine sounds with RPM-based variations
- Interactive sound effects for collisions and interactions
- Audio assets in `static/sounds/`

#### Materials & Shaders
- **Materials**: `World/Materials.js` - custom Three.js materials
- **Matcap rendering** for stylized lighting
- **Custom shaders** for special effects (area borders, glows, etc.)

### Asset Structure

#### 3D Models (`static/models/`)
- **Car models**: Multiple vehicle variants including cybertruck
- **Section models**: Static environments for each portfolio section  
- **Interactive objects**: Physics-enabled objects (bowling pins, bricks, etc.)
- **UI elements**: 3D text and instruction models

#### Audio (`static/sounds/`)
- **Engine sounds**: Multiple RPM states for different car types
- **Impact sounds**: Collision audio for different materials
- **UI sounds**: Interface feedback audio

### Configuration & Debug

#### Special URL Parameters
- `#debug` - Enables dat.GUI debug interface
- `#cybertruck` - Switches to cybertruck car model

#### Debug Features
- dat.GUI panels for tweaking physics, materials, and effects
- Each major system has its own debug folder
- Real-time parameter adjustment for shaders and post-processing

### Build Configuration
- **Vite config**: `vite.config.js` - custom setup with GLSL plugin
- **Source root**: `src/` directory  
- **Static assets**: `static/` directory (served as-is)
- **Build output**: `dist/` directory with sourcemaps

### Development Notes

#### Working with Shaders
- GLSL files are imported directly thanks to vite-plugin-glsl
- Partial shaders in `shaders/partials/` for reusable code
- Shader uniforms controlled through debug interface

#### Asset Loading
- Resources system handles progressive loading with events
- Loading progress displayed on starting screen
- All assets must be loaded before world initialization

#### Adding New Sections
1. Create new section class in `World/Sections/`
2. Add models to `static/models/[section-name]/`
3. Register in `World/index.js` setSections method
4. Add area interactions for navigation

#### Physics Integration  
- All interactive objects need both visual mesh and physics body
- Collision geometries often simplified from visual models
- Physics bodies defined separately in collision.glb files
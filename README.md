# Luminous Dreamscapes

Luminous Dreamscapes is a real-time generative art project that leverages GLSL fragment shaders and WebGL to create immersive, physics-driven visual patterns. The interactive experience allows users to influence the artwork through mouse movements and adjustable controls, creating a dynamic and futuristic aesthetic inspired by neon colors and fluid motion.

## Project Overview

This project simulates a physics-based animation using custom shaders written in GLSL. It generates unique patterns influenced by user inputs, such as mouse position and adjustable parameters, creating a mesmerizing, ever-changing visual landscape. 

### Features
- **Dynamic Animation:** Continuous real-time animations with flowing patterns and textures.
- **Physics-Based Dynamics:** Simulations are influenced by a custom-built physics engine.
- **Mouse Interaction:** The position of the mouse affects the visual patterns, allowing for an interactive art experience.
- **Customizable Controls:** Users can adjust flow speed and intensity using interactive sliders to modify the appearance and behavior of the visuals.
- **Futuristic Aesthetic:** A vibrant color palette with a neon glow creates an otherworldly, immersive experience.

## How to Run

1. Clone the repository:
   ```bash
   git clone https://github.com/your-username/luminous-dreamscapes.git
   ```

2. Open the `index.html` file in your web browser. No additional setup or server is required.

3. Enjoy the interactive visual experience!

### Browser Compatibility

- Ensure your browser supports WebGL (e.g., Chrome, Firefox, or Edge). If WebGL is not supported, you might need to update your browser or enable WebGL in the browser settings.

## Controls

The project includes two interactive sliders and mouse interaction:

1. **Flow Speed**
   - Description: Adjusts the speed of the flowing animation.
   - Control: Slider labeled `Flow Speed`.
   - Default Value: 1.0 (range: 0.1 to 5.0).
   - Effect: Increases or decreases the speed of the patterns.

2. **Intensity**
   - Description: Controls the brightness and saturation of the patterns.
   - Control: Slider labeled `Intensity`.
   - Default Value: 1.0 (range: 0.1 to 3.0).
   - Effect: Modifies the intensity and vividness of the colors.

3. **Mouse Interaction**
   - Description: Move the mouse across the canvas to dynamically influence the location of the flowing patterns.

## How It Works

The project operates on the following architecture:

1. **WebGL Renderer:** Manages rendering of the animated patterns to the canvas.
2. **Custom GLSL Shader:** A fragment shader computes the visual output by leveraging pixel-perfect calculations, procedural noise, and user-controlled variables.
3. **Physics Engine:** Simulates fluid-like motion and dynamic changes based on user inputs.
4. **User Interaction:** Mouse movement and slider adjustments dynamically affect the shader inputs, providing real-time changes to the visuals.

The shader algorithm consists of:
- **Fractal Brownian Motion (FBM):** Generates complex, layered noise patterns that are dynamically influenced by time, mouse interactions, and user parameters.
- **Domain Warping:** Distorts the noise field to add depth and create a surreal, flowing aesthetic.
- **Custom Color Palette:** A vivid selection of colors (Green: `#34A85A`, Yellow: `#FFC107`, Purple: `#8E24AA`) creates a modern and cyber-inspired look.

## Learning Objectives

Through this project, you can learn the following:
- Basics of WebGL and GLSL programming.
- Creating and compiling shaders.
- Integrating user input (mouse and sliders) into a WebGL rendering pipeline.
- Using GLSL for generating procedural textures and animations.
- Implementing real-time physics-based animations with visual feedback.

## Credits

- **Design and Development:** Your Name ([GitHub Profile](https://github.com/your-username))
- **Font:** Montserrat by Google Fonts
- **Technologies Used:** WebGL, GLSL, HTML, CSS, JavaScript

## License

This project is licensed under the MIT License. See the LICENSE file for more details.

---

Enjoy your journey into the luminous dreamscapes!
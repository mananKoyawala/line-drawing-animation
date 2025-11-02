# 🧩 Flutter Custom Animation #5 – Line-by-Line Drawing

> A futuristic **line and circle drawing animation** built purely with **CustomPainter**, **AnimationController**, and **Canvas** — no physics, no packages, just Flutter’s core animation engine at its best! ⚡💚

---

## 📱 Demo

<p align="center">
  <img src="output/output.gif" alt="Line Drawing Animation" style="width: 60%; max-width: 600px; height: auto;" />
</p>

---

## 🧠 Concept Overview

This animation creates a **tech-inspired neon grid** effect that draws itself **line by line**, followed by rotating **circular arcs** inside the grid.  
It demonstrates how to animate custom paths and shapes directly on the **Canvas**, using multiple controllers and timing intervals for smooth transitions.

The final result looks like a **glowing wireframe circuit** coming to life!

---

## ⚙️ How It Works

1. The grid is defined as a collection of **line segments** (`AnimationOffset`) with start and end coordinates.
2. Each segment is animated one by one using a `CurvedAnimation` interval that controls when a line starts drawing.
3. Once all lines are completed, a second controller starts animating **rotating arcs** inside the grid.
4. CustomPaint renders both the line animations and circular arc animations frame-by-frame on a black canvas.
5. The entire drawing glows using blur-style shadows to create a neon cyberpunk vibe.

---

## 🧩 Key Concepts Used

| Concept                           | Description                                               |
| --------------------------------- | --------------------------------------------------------- |
| **AnimationController**           | Controls both line and circle animations separately.      |
| **CurvedAnimation + Interval**    | Triggers each line segment sequentially.                  |
| **CustomPainter**                 | Draws all lines and circular arcs directly on the canvas. |
| **MaskFilter.blur()**             | Adds glow effects for neon-style visuals.                 |
| **Canvas.drawLine() & drawArc()** | Core drawing functions for line paths and arcs.           |

---

## 🧱 Code Overview

Here’s the main logic (simplified):

```bash
double segment = 1.0 / lineLength;
lineAnimation = List.generate(lineLength, (index) {
  final start = index * segment;
  final end = start + segment;
  return CurvedAnimation(
    parent: lineController,
    curve: Interval(start, end, curve: Curves.linear),
  );
});

lineController.addStatusListener((status) {
  if (status == AnimationStatus.completed) {
    circleController.forward();
  }
});
```

---

## 🧪 Output

| Feature                | Description                               |
| ---------------------- | ----------------------------------------- |
| **Sequential Drawing** | Each line appears one after another.      |
| **Glowing Effect**     | Neon-style glow via shadow painting.      |
| **Circle Arcs**        | Smooth rotating arcs inside grid squares. |
| **Two Controllers**    | One for lines, one for circles.           |

---

## 🚀 Run Locally

1. Clone the repo:
   ```bash
   git clone https://github.com/mananKoyawala/line-drawing-animation.git
   ```
2. Navigate to folder:
   ```bash
   cd line-drawing-animation
   ```
3. Install the dependencies:
   ```bash
   flutter pub get
   ```
4. Run the application:
   ```bash
   flutter run
   ```

---

## 📦 APK Download

🔗 [Download APK](output/line_animation.apk)

---

## 🧰 Tech Stack

- Flutter

- CustomPainter + Canvas

- AnimationController + CurvedAnimation

- MaskFilter for glow

- TickerProviderStateMixin

---

## 📘 What I Learned

✅ How to draw lines and arcs dynamically using Flutter’s Canvas API.

✅ How to sequence animations with Interval and CurvedAnimation.

✅ How to apply glowing effects with MaskFilter.blur.

✅ How to synchronize multiple controllers for step-by-step motion.

✅ How to structure complex animated drawings efficiently.

---

## 🌟 Project Idea Inspiration

This project was inspired by cyberpunk grid effects and neon UI animations.

The goal was to explore Flutter’s CustomPainter to its fullest — building visually complex animations without relying on Lottie or SVGs.

---

<!-- ## 🧩 Part of the Series

This is Post #1 of my Flutter Custom Animation Series, where I share unique animations made with Flutter’s built-in animation tools and CustomPainter.

| #   | Animation                 | Repository  |
| --- | ------------------------- | ----------- |
| 1️⃣  | **Classic DVD Animation** | [Explore]() |
| 2️⃣  | **Custom Loader**         | [Explore]() |
| 3️⃣  | **Animated Drawer Menu**  | [Explore]() |
| 4️⃣  | **Sun Animation**         | [Explore]() |
| 5️⃣  | **Line-by-Line Drawing**  | [Explore]() |

--- -->

## 🏷️ Tags

`#Flutter` `#FlutterAnimations` `#CustomPainter` `#Canvas` `#NeonEffect` `#MobileAppDevelopment`

---

## 🧑‍💻 Author

### Manan Koyawala

Flutter Developer | Hybrid App Developer

📍 [LinkedIn](https://www.linkedin.com/in/manankoyawala/) | [GitHub](https://github.com/mananKoyawala)

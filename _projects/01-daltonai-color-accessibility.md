---
title: "DaltonAI: AI for Color Accessibility in Charts"
importance: 1
year: 2026
meta: "PhD course project · University of Padua · with Salvatore Gatto"
image: "projects/daltonai-color-accessibility.jpg"
image_alt: "A bar chart whose purple and blue bars become the same blue under a deuteranopia simulation"
summary: >-
  About 1/12 men has some form of color blindness, and many chart palettes become unreadable for them.
  Focusing on deuteranopia, we built a pipeline that flags charts whose colors collapse:
  we simulated deuteranopia on the PlotQA charts, measured perceptual distances (ΔE in Lab space)
  between palette colors, and used this heuristic to weakly label more than 220k charts.
  We pretrained a ResNet-18 to regress ΔE on the weak labels, then fine-tuned it as an accessibility classifier
  on a small manually annotated set, which improved the detection of non-accessible charts over the weakly supervised model.
---

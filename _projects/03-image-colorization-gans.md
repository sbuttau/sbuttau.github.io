---
title: "Image Colorization with GANs"
importance: 3
year: 2022
meta: "Course project · MSc in Computer Science, University of Padua · with Salvatore Gatto"
image: "projects/image-colorization-gans.jpg"
image_alt: "Grayscale flower photos next to the colors predicted by two GAN variants and the original images"
summary: >-
  Colorization is ill-posed: a grayscale photo admits many plausible colorings.
  We implemented a pix2pix-style conditional GAN in the Lab color space (U-Net generator on a ResNet-18 backbone,
  PatchGAN discriminator, adversarial + L1 loss), trained it on a subset of COCO and fine-tuned it
  on faces (CelebA), flowers (Oxford 102 Flowers) and generic scenes (ImageNet).
  We also compared training from scratch with pretraining the generator, which gave more natural, balanced colors.
  In a perceptual study with 131 participants, about half of the answers on our colorized images judged them real.
links:
  - label: "Report (PDF)"
    url: "/assets/pdf/image-colorization-gans.pdf"
---

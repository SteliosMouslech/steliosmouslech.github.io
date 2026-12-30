---
layout: page
title: Research
permalink: /research/
nav: true
nav_order: 2
description: >-
  My research covers three related areas: how brain function changes with ageing and disease,
  machine learning for biomedical signals, and turning these methods into tools that provide
  clinical benefit.
---

<!-- The anchors {#neuroscience}, {#signals} and {#health} are linked from the homepage. -->

## AI for Neuroscience and Physiology {#neuroscience}

I study how brain function changes with age and disease, mainly using EEG recorded during sleep. Several sleep EEG rhythms change with age, and clinical sleep studies record a full night, which makes sleep EEG a practical source of functional markers.

In my PhD, part of the [InSilicoHealth](https://insilicohealthproject.eu/doctoral-candidate/stylianos-mouslech/) network, I combine machine learning with physics-based models of the brain to study functional brain age. I’m also interested in whether patterns that machine learning models find in these recordings can suggest hypotheses about the underlying physiology, and how such hypotheses could be tested.

## Machine Learning for Biomedical Signals {#signals}

Biomedical signals such as EEG vary between devices, recording setups and people, and expert labels are expensive to obtain. I work on methods that learn from large collections of recordings, and on how well they generalise to new datasets and populations and adapt to individuals.

With colleagues at KU&nbsp;Leuven and MIT, I worked on NeuroAtlas, a benchmark of foundation models for clinical EEG and brain-computer interfaces. It covers 42 datasets and about 260,000 hours of recordings, across seizure detection, sleep staging, brain-computer interfaces and brain-age prediction. EEG-specific foundation models did not consistently outperform general time-series foundation models, and standard machine learning metrics did not always reflect clinical usefulness.

In the Sleep Onset track of the EEG/EMG Foundation Challenge 2026, our team predicted the time to sleep onset from wearable EEG, using only the signal recorded so far, and placed 6th of 215 entries.

#### Related publication

**[NeuroAtlas: Benchmarking Foundation Models for Clinical EEG and Brain-Computer Interfaces](https://arxiv.org/abs/2605.14698)** · [Code](https://github.com/kkontras/NeuroAtlas)

## AI for Health and Clinical Translation {#health}

Models that perform well on retrospective data can perform differently in clinical practice, where patients and workflows differ. I work on developing and evaluating AI methods for that setting, including digital biomarkers for monitoring in hospital and at home.

With laboratory specialists at UZ&nbsp;Leuven, I developed UrineAI, a deep learning system that classifies urinary sediment particles in digital microscopy images, with a desktop application for the laboratory workflow. We evaluated it prospectively in routine practice. The project received an honourable mention in the IFCC AI Implementation Contest.

#### Related publication

**[Towards Clinical Integration of Deep Learning–Based Classification of Urinary Sediment Particles from Digital Microscopy Images: A Prospective Study](https://doi.org/10.1093/clinchem/hvaf182)** · [Code](https://github.com/SteliosMouslech/UrineAI)

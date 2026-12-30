---
layout: page
title: Research
permalink: /research/
nav: true
nav_order: 2
description: >-
  My research is organised around three connected directions: understanding how the brain and body
  work, building machine learning methods that can handle the complexity of the signals they
  produce, and turning these methods into tools that hold up in clinical practice.
---

<!-- The anchors {#neuroscience}, {#signals} and {#health} are linked from the homepage. -->

## AI for Neuroscience and Physiology {#neuroscience}

The brain changes throughout life, and in many neurological diseases these changes begin long before symptoms appear. I want to understand them well enough to measure them: to tell healthy ageing apart from the early stages of disease, and to explain what drives the difference.

Sleep is a particularly rich window into brain function. Over a single night, the brain moves through distinct states, each with its own rhythms, and an overnight EEG recording captures hours of this activity in a state that everyone goes through every night. Many of these rhythms change with age, which makes sleep EEG a natural place to look for functional markers of brain health.

Some of the questions I’m working on:

- How does brain function change with healthy ageing, and how do these changes differ in neurodegenerative disease?
- When a model’s estimate of someone’s “brain age” differs from their actual age, what does that gap reveal about the brain, and does it tell us more than age itself?
- How can we combine data-driven learning with models grounded in physiology, so that the markers we find are interpretable and not only predictive?

In my PhD, part of the [InSilicoHealth](https://insilicohealthproject.eu/doctoral-candidate/stylianos-mouslech/) network, I combine data-driven AI with physics-based models of the brain to better understand functional brain age, working towards earlier markers of neurological disease. Brain-age prediction is also one of the tasks in [NeuroAtlas](#signals), which looks at the brain-age gap rather than prediction error alone.

## Machine Learning for Biomedical Signals {#signals}

Biomedical signals are difficult data. EEG is noisy and changes over time; it is recorded with different devices, electrode layouts and sampling rates; and it varies widely between people, and within the same person from one night to the next. Expert labels, such as sleep stages or seizure annotations, are slow and expensive to produce. I’m interested in methods that take this complexity seriously instead of hoping it averages out.

Foundation models, pretrained on large amounts of unlabelled recordings, promise general representations of brain activity that transfer to new tasks. Whether they deliver on that promise for clinical EEG is still an open question.

Some of the questions I’m working on:

- What do foundation models actually learn from brain activity, and does large-scale pretraining help on clinical tasks?
- How well do models generalise across datasets, devices and populations, and where and why do they fail?
- How can a model adapt to an individual’s physiology, rather than only to the average person?

With colleagues at KU&nbsp;Leuven and MIT, we built NeuroAtlas, a benchmark of foundation models for clinical EEG and brain-computer interfaces. It covers 42 datasets and about 260,000 hours of recordings, across seizure detection, sleep staging, brain-computer interfaces and brain-age prediction. EEG-specific foundation models did not consistently outperform general time-series models, and standard machine learning metrics often missed what matters clinically, so we also evaluated models on clinically meaningful outcomes.

I also like to test methods in open competitions. In the Sleep Onset track of the EEG/EMG Foundation Challenge 2026, our team predicted how long it will take someone to fall asleep, using only the wearable EEG recorded so far, and placed 6th out of 215 entries.

#### Related publication

**[NeuroAtlas: Benchmarking Foundation Models for Clinical EEG and Brain-Computer Interfaces](https://arxiv.org/abs/2605.14698)** · [Code](https://github.com/kkontras/NeuroAtlas)

## AI for Health and Clinical Translation {#health}

A model that performs well on a retrospective test set can behave quite differently in practice: patients differ, workflows differ, and people interact with its outputs in ways a benchmark cannot capture. I’m interested in what it takes to close that gap, so that AI methods become tools that clinicians can rely on.

Some of the questions I’m working on:

- How does a model’s performance change once it becomes part of a routine clinical workflow?
- How should we evaluate clinical AI so that it reflects clinical utility, not only accuracy?
- What makes a digital biomarker trustworthy enough to guide decisions, in hospital and at home?

My first project in this direction was in laboratory medicine. Together with laboratory specialists at UZ&nbsp;Leuven, I developed UrineAI, a deep learning system that classifies urinary sediment particles in digital microscopy images, with a desktop application that brings it into the laboratory workflow. We then evaluated it prospectively in routine practice, which showed how much of clinical AI happens outside the model itself. The project received an honourable mention in the IFCC AI Implementation Contest.

#### Related publication

**[Towards Clinical Integration of Deep Learning–Based Classification of Urinary Sediment Particles from Digital Microscopy Images: A Prospective Study](https://doi.org/10.1093/clinchem/hvaf182)** · [Code](https://github.com/SteliosMouslech/UrineAI)

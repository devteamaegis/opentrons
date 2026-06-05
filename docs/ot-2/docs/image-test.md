---
title: "Control SVGs with CSS"
description: "Use CSS to handle transparent wireframe vectors"
---

## SVGs are transparent

Here are some simple .svg images. Usually, these are transparent wireframe objects made of opaque black lines. The spaces in between the lines (or "paths") are transparent. The object pics up color from the website background.

<figure markdown>

![Vacuum manifold base](./images/mainifold-base-test1.svg){ dark-invert width="80%" }

</figure>

<figure markdown>

![Vacuum manifold spacer](./images/manifold-spacer-short.svg){ dark-invert }

</figure>

## Problem

What happens if you use dark mode? In dark mode, a typical .svg becomes almost invisible. Black lines on a black background.

Also it can be difficult to snap a white layer to the image and maintain neat borders.

- You can put a white layer under the image
- Let CSS invert the line colors

## CSS idea

Create a CSS rule that can be applied individually to transparent SVG images to change a black line to white in dark mode.

### Class rule

```css

/* only affects images with <figure> tag that use this rule */
[data-md-color-scheme="slate"] figure img[dark-invert] {
  filter: invert(1) hue-rotate(180deg);
}
```

!!! tip
    In the CSS, `figure img` limits this code to images that use the `<figure>` tag. The rule could be broadened by removing `figure` (leave `img` in place). Then, it would apply to all images using this class rule.


### Application

Use it on individual transparent objects.

```markdown

<figure markdown>

![Complex part image](path to image here){ dark-invert }

</figure>
```

## Test it!

1. Use the developer tools to inspect the page.

2. Under the "Elements" tab, find `data-md-color-scheme="default"`.

3. Change `"default"` to `"slate"`.

4. View page.

## Results

Your images should look like these:

<figure class="side-by-side" markdown>

![Dark example image 1](./images/dark1.png)
![Dark example image 2](./images/dark2.png)

<figcaption>Images in dark mode</figcaption>
</figure>
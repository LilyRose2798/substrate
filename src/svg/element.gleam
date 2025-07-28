import gleam/option.{type Option, None, Some}
import lustre/attribute.{type Attribute} as _attribute
import lustre/element.{type Element, element}
import svg/attribute
import svg/path.{type Path}
import svg/styles.{type Styles}
import svg/transform.{type Transform}

fn styles_transform(
  styles styles: Styles,
  transform transform: Option(Transform),
) -> List(Attribute(a)) {
  let attrs = []
  let attrs = case transform {
    Some(value) -> [attribute.transform(value), ..attrs]
    None -> attrs
  }
  let attrs = case styles.paint_order {
    Some(value) -> [attribute.paint_order(value), ..attrs]
    None -> attrs
  }
  let attrs = case styles.stroke_width {
    Some(value) -> [attribute.stroke_width(value), ..attrs]
    None -> attrs
  }
  let attrs = case styles.stroke {
    Some(value) -> [attribute.stroke(value), ..attrs]
    None -> attrs
  }
  let attrs = case styles.fill {
    Some(value) -> [attribute.fill(value), ..attrs]
    None -> attrs
  }
  attrs
}

pub fn group(
  styles styles: Styles,
  transform transform: Option(Transform),
  children children: List(Element(a)),
) -> Element(a) {
  element("g", styles_transform(styles:, transform:), children)
}

pub fn line(
  styles styles: Styles,
  transform transform: Option(Transform),
  x1 x1: Float,
  y1 y1: Float,
  x2 x2: Float,
  y2 y2: Float,
) -> Element(a) {
  element(
    "line",
    [
      attribute.x1(x1),
      attribute.y1(y1),
      attribute.x2(x2),
      attribute.y2(y2),
      ..styles_transform(styles:, transform:)
    ],
    [],
  )
}

pub fn circle(
  styles styles: Styles,
  transform transform: Option(Transform),
  cx cx: Float,
  cy cy: Float,
  r r: Float,
) -> Element(a) {
  element(
    "circle",
    [
      attribute.cx(cx),
      attribute.cy(cy),
      attribute.r(r),
      ..styles_transform(styles:, transform:)
    ],
    [],
  )
}

pub fn ellipse(
  styles styles: Styles,
  transform transform: Option(Transform),
  cx cx: Float,
  cy cy: Float,
  rx rx: Float,
  ry ry: Float,
) -> Element(a) {
  element(
    "ellipse",
    [
      attribute.cx(cx),
      attribute.cy(cy),
      attribute.rx(rx),
      attribute.ry(ry),
      ..styles_transform(styles:, transform:)
    ],
    [],
  )
}

pub fn rect(
  styles styles: Styles,
  transform transform: Option(Transform),
  x x: Float,
  y y: Float,
  width width: Float,
  height height: Float,
) -> Element(a) {
  element(
    "rect",
    [
      attribute.x(x),
      attribute.y(y),
      attribute.width(width),
      attribute.height(height),
      ..styles_transform(styles:, transform:)
    ],
    [],
  )
}

pub fn rounded_rect(
  styles styles: Styles,
  transform transform: Option(Transform),
  x x: Float,
  y y: Float,
  rx rx: Float,
  ry ry: Float,
  width width: Float,
  height height: Float,
) -> Element(a) {
  element(
    "rect",
    [
      attribute.x(x),
      attribute.y(y),
      attribute.rx(rx),
      attribute.ry(ry),
      attribute.width(width),
      attribute.height(height),
      ..styles_transform(styles:, transform:)
    ],
    [],
  )
}

pub fn centered_rect(
  styles styles: Styles,
  transform transform: Option(Transform),
  x x: Float,
  y y: Float,
  width width: Float,
  height height: Float,
) -> Element(a) {
  rect(
    styles:,
    transform:,
    x: x -. width /. 2.0,
    y: y -. height /. 2.0,
    width:,
    height:,
  )
}

pub fn centered_rounded_rect(
  styles styles: Styles,
  transform transform: Option(Transform),
  x x: Float,
  y y: Float,
  rx rx: Float,
  ry ry: Float,
  width width: Float,
  height height: Float,
) -> Element(a) {
  rounded_rect(
    styles:,
    transform:,
    x: x -. width /. 2.0,
    y: y -. height /. 2.0,
    rx:,
    ry:,
    width:,
    height:,
  )
}

pub fn path(
  styles styles: Styles,
  transform transform: Option(Transform),
  path path: Path,
) -> Element(a) {
  element(
    "path",
    [attribute.d(path), ..styles_transform(styles:, transform:)],
    [],
  )
}

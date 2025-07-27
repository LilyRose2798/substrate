import gleam/option.{type Option, None, Some}
import lustre/attribute.{type Attribute}
import lustre/element.{type Element, element}
import svg_attribute
import svg_path.{type Path}
import svg_transform.{type Transform}

fn styles(
  fill fill: Option(String),
  stroke stroke: Option(String),
  stroke_width stroke_width: Option(Float),
  transform transform: Option(Transform),
) -> List(Attribute(a)) {
  let attrs = []
  let attrs = case transform {
    Some(value) -> [svg_attribute.transform(value), ..attrs]
    None -> attrs
  }
  let attrs = case stroke_width {
    Some(value) -> [svg_attribute.stroke_width(value), ..attrs]
    None -> attrs
  }
  let attrs = case stroke {
    Some(value) -> [svg_attribute.stroke(value), ..attrs]
    None -> attrs
  }
  let attrs = case fill {
    Some(value) -> [svg_attribute.fill(value), ..attrs]
    None -> attrs
  }
  attrs
}

pub fn group(
  fill fill: Option(String),
  stroke stroke: Option(String),
  stroke_width stroke_width: Option(Float),
  transform transform: Option(Transform),
  children children: List(Element(a)),
) -> Element(a) {
  element("g", styles(fill:, stroke:, stroke_width:, transform:), children)
}

pub fn line(
  fill fill: Option(String),
  stroke stroke: Option(String),
  stroke_width stroke_width: Option(Float),
  transform transform: Option(Transform),
  x1 x1: Float,
  y1 y1: Float,
  x2 x2: Float,
  y2 y2: Float,
) -> Element(a) {
  element(
    "line",
    [
      svg_attribute.x1(x1),
      svg_attribute.y1(y1),
      svg_attribute.x2(x2),
      svg_attribute.y2(y2),
      ..styles(fill:, stroke:, stroke_width:, transform:)
    ],
    [],
  )
}

pub fn circle(
  fill fill: Option(String),
  stroke stroke: Option(String),
  stroke_width stroke_width: Option(Float),
  transform transform: Option(Transform),
  cx cx: Float,
  cy cy: Float,
  r r: Float,
) -> Element(a) {
  element(
    "circle",
    [
      svg_attribute.cx(cx),
      svg_attribute.cy(cy),
      svg_attribute.r(r),
      ..styles(fill:, stroke:, stroke_width:, transform:)
    ],
    [],
  )
}

pub fn ellipse(
  fill fill: Option(String),
  stroke stroke: Option(String),
  stroke_width stroke_width: Option(Float),
  transform transform: Option(Transform),
  cx cx: Float,
  cy cy: Float,
  rx rx: Float,
  ry ry: Float,
) -> Element(a) {
  element(
    "ellipse",
    [
      svg_attribute.cx(cx),
      svg_attribute.cy(cy),
      svg_attribute.rx(rx),
      svg_attribute.ry(ry),
      ..styles(fill:, stroke:, stroke_width:, transform:)
    ],
    [],
  )
}

pub fn rect(
  fill fill: Option(String),
  stroke stroke: Option(String),
  stroke_width stroke_width: Option(Float),
  transform transform: Option(Transform),
  x x: Float,
  y y: Float,
  width width: Float,
  height height: Float,
) -> Element(a) {
  element(
    "rect",
    [
      svg_attribute.x(x),
      svg_attribute.y(y),
      svg_attribute.width(width),
      svg_attribute.height(height),
      ..styles(fill:, stroke:, stroke_width:, transform:)
    ],
    [],
  )
}

pub fn rounded_rect(
  fill fill: Option(String),
  stroke stroke: Option(String),
  stroke_width stroke_width: Option(Float),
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
      svg_attribute.x(x),
      svg_attribute.y(y),
      svg_attribute.rx(rx),
      svg_attribute.ry(ry),
      svg_attribute.width(width),
      svg_attribute.height(height),
      ..styles(fill:, stroke:, stroke_width:, transform:)
    ],
    [],
  )
}

pub fn centered_rect(
  fill fill: Option(String),
  stroke stroke: Option(String),
  stroke_width stroke_width: Option(Float),
  transform transform: Option(Transform),
  x x: Float,
  y y: Float,
  width width: Float,
  height height: Float,
) -> Element(a) {
  rect(
    fill:,
    stroke:,
    stroke_width:,
    transform:,
    x: x -. width /. 2.0,
    y: y -. height /. 2.0,
    width:,
    height:,
  )
}

pub fn centered_rounded_rect(
  fill fill: Option(String),
  stroke stroke: Option(String),
  stroke_width stroke_width: Option(Float),
  transform transform: Option(Transform),
  x x: Float,
  y y: Float,
  rx rx: Float,
  ry ry: Float,
  width width: Float,
  height height: Float,
) -> Element(a) {
  rounded_rect(
    fill:,
    stroke:,
    stroke_width:,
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
  fill fill: Option(String),
  stroke stroke: Option(String),
  stroke_width stroke_width: Option(Float),
  transform transform: Option(Transform),
  path path: Path,
) -> Element(a) {
  element(
    "path",
    [svg_attribute.d(path), ..styles(fill:, stroke:, stroke_width:, transform:)],
    [],
  )
}

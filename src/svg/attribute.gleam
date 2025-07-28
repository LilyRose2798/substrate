import gleam/float
import gleam/list
import gleam/string
import lustre/attribute.{type Attribute, attribute}
import svg/path.{type Path}
import svg/styles.{type PaintOrder}
import svg/transform.{type Transform}

pub fn view_box(
  min_x: Float,
  min_y: Float,
  width: Float,
  height: Float,
) -> Attribute(a) {
  attribute(
    "viewBox",
    [min_x, min_y, width, height]
      |> list.map(float.to_string)
      |> string.join(" "),
  )
}

fn float_attribute(name: String, value: Float) -> Attribute(a) {
  attribute(name, value |> float.to_precision(6) |> float.to_string)
}

pub fn fill(value: String) -> Attribute(a) {
  attribute("fill", value)
}

pub fn stroke(value: String) -> Attribute(a) {
  attribute("stroke", value)
}

pub fn stroke_width(value: Float) -> Attribute(a) {
  float_attribute("stroke-width", value)
}

pub fn paint_order(value: PaintOrder) -> Attribute(a) {
  attribute("paint-order", styles.paint_order_to_string(value))
}

pub fn width(value: Float) -> Attribute(a) {
  float_attribute("width", value)
}

pub fn height(value: Float) -> Attribute(a) {
  float_attribute("height", value)
}

pub fn x(value: Float) -> Attribute(a) {
  float_attribute("x", value)
}

pub fn y(value: Float) -> Attribute(a) {
  float_attribute("y", value)
}

pub fn dx(value: Float) -> Attribute(a) {
  float_attribute("dx", value)
}

pub fn dy(value: Float) -> Attribute(a) {
  float_attribute("dy", value)
}

pub fn x1(value: Float) -> Attribute(a) {
  float_attribute("x1", value)
}

pub fn y1(value: Float) -> Attribute(a) {
  float_attribute("y1", value)
}

pub fn x2(value: Float) -> Attribute(a) {
  float_attribute("x2", value)
}

pub fn y2(value: Float) -> Attribute(a) {
  float_attribute("y2", value)
}

pub fn rx(value: Float) -> Attribute(a) {
  float_attribute("rx", value)
}

pub fn ry(value: Float) -> Attribute(a) {
  float_attribute("ry", value)
}

pub fn cx(value: Float) -> Attribute(a) {
  float_attribute("cx", value)
}

pub fn cy(value: Float) -> Attribute(a) {
  float_attribute("cy", value)
}

pub fn r(value: Float) -> Attribute(a) {
  float_attribute("r", value)
}

pub fn d(value: Path) -> Attribute(a) {
  attribute("d", path.to_string(value))
}

pub fn transform(value: Transform) -> Attribute(a) {
  attribute("transform", transform.to_string(value))
}

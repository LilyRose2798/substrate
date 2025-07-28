import gleam/float
import gleam/list
import gleam/option.{type Option, None, Some}
import gleam/string

pub type Translate {
  Translate(x: Float, y: Float)
}

pub type Rotate {
  Rotate(angle: Float)
  RotateAround(angle: Float, x: Float, y: Float)
}

pub type Scale {
  ScaleProportional(scale: Float)
  ScaleStretched(scale_x: Float, scale_y: Float)
}

pub type Transform {
  Transform(
    translate: Option(Translate),
    rotate: Option(Rotate),
    scale: Option(Scale),
  )
}

fn float_to_string(value: Float) -> String {
  value |> float.to_precision(6) |> float.to_string
}

fn mk_str(name: String, values: List(Float)) -> String {
  name
  <> "("
  <> { values |> list.map(float_to_string) |> string.join(" ") }
  <> ")"
}

pub fn to_string(transform: Transform) -> String {
  let parts = []
  let parts = case transform.scale {
    Some(ScaleProportional(scale:)) -> [mk_str("scale", [scale]), ..parts]
    Some(ScaleStretched(scale_x:, scale_y:)) -> [
      mk_str("scale", [scale_x, scale_y]),
      ..parts
    ]
    None -> parts
  }
  let parts = case transform.rotate {
    Some(Rotate(angle:)) -> [mk_str("rotate", [angle]), ..parts]
    Some(RotateAround(angle:, x:, y:)) -> [
      mk_str("rotate", [angle, x, y]),
      ..parts
    ]
    None -> parts
  }
  let parts = case transform.translate {
    Some(Translate(x:, y:)) -> [mk_str("translate", [x, y]), ..parts]
    None -> parts
  }
  parts |> string.join(" ")
}

import gleam/bool
import gleam/float
import gleam/list
import gleam/string

pub type PathCommand {
  MoveAbsolute(x: Float, y: Float)
  MoveRelative(dx: Float, dy: Float)
  LineAbsolute(x: Float, y: Float)
  LineRelative(dx: Float, dy: Float)
  HorizontalLineAbsolute(x: Float)
  HorizontalLineRelative(dx: Float)
  VerticalLineAbsolute(y: Float)
  VerticalLineRelative(dy: Float)
  CubicBezierAbsolute(
    x1: Float,
    y1: Float,
    x2: Float,
    y2: Float,
    x: Float,
    y: Float,
  )
  CubicBezierRelative(
    dx1: Float,
    dy1: Float,
    dx2: Float,
    dy2: Float,
    dx: Float,
    dy: Float,
  )
  SmoothCubicBezierAbsolute(x2: Float, y2: Float, x: Float, y: Float)
  SmoothCubicBezierRelative(dx2: Float, dy2: Float, dx: Float, dy: Float)
  QuadraticBezierAbsolute(x1: Float, y1: Float, x: Float, y: Float)
  QuadraticBezierRelative(dx1: Float, dy1: Float, dx: Float, dy: Float)
  SmoothQuadraticBezierAbsolute(x: Float, y: Float)
  SmoothQuadraticBezierRelative(dx: Float, dy: Float)
  ArcCurveAbsolute(
    rx: Float,
    ry: Float,
    angle: Float,
    large: Bool,
    clockwise: Bool,
    x: Float,
    y: Float,
  )
  ArcCurveRelative(
    rx: Float,
    ry: Float,
    angle: Float,
    large: Bool,
    clockwise: Bool,
    dx: Float,
    dy: Float,
  )
  ClosePath
}

fn float_to_string(value: Float) -> String {
  value |> float.to_precision(6) |> float.to_string
}

fn mk_str(id: String, values: List(Float)) -> String {
  id <> " " <> values |> list.map(float_to_string) |> string.join(" ")
}

fn bool_str(value: Bool) -> String {
  case value {
    True -> "0"
    False -> "1"
  }
}

pub fn command_to_string(command: PathCommand) -> String {
  case command {
    MoveAbsolute(x:, y:) -> mk_str("M", [x, y])
    MoveRelative(dx:, dy:) -> mk_str("m", [dx, dy])
    LineAbsolute(x:, y:) -> mk_str("L", [x, y])
    LineRelative(dx:, dy:) -> mk_str("l", [dx, dy])
    HorizontalLineAbsolute(x:) -> mk_str("H", [x])
    HorizontalLineRelative(dx:) -> mk_str("h", [dx])
    VerticalLineAbsolute(y:) -> mk_str("V", [y])
    VerticalLineRelative(dy:) -> mk_str("v", [dy])
    CubicBezierAbsolute(x1:, y1:, x2:, y2:, x:, y:) ->
      mk_str("C", [x1, y1, x2, y2, x, y])
    CubicBezierRelative(dx1:, dy1:, dx2:, dy2:, dx:, dy:) ->
      mk_str("c", [dx1, dy1, dx2, dy2, dx, dy])
    SmoothCubicBezierAbsolute(x2:, y2:, x:, y:) -> mk_str("S", [x2, y2, x, y])
    SmoothCubicBezierRelative(dx2:, dy2:, dx:, dy:) ->
      mk_str("s", [dx2, dy2, dx, dy])
    QuadraticBezierAbsolute(x1:, y1:, x:, y:) -> mk_str("Q", [x1, y1, x, y])
    QuadraticBezierRelative(dx1:, dy1:, dx:, dy:) ->
      mk_str("q", [dx1, dy1, dx, dy])
    SmoothQuadraticBezierAbsolute(x:, y:) -> mk_str("T", [x, y])
    SmoothQuadraticBezierRelative(dx:, dy:) -> mk_str("t", [dx, dy])
    ArcCurveAbsolute(rx:, ry:, angle:, large:, clockwise:, x:, y:) ->
      mk_str("A", [rx, ry, angle])
      <> " "
      <> bool_str(large)
      <> " "
      <> bool_str(clockwise)
      <> " "
      <> float_to_string(x)
      <> " "
      <> float_to_string(y)
    ArcCurveRelative(rx:, ry:, angle:, large:, clockwise:, dx:, dy:) ->
      mk_str("a", [rx, ry, angle])
      <> " "
      <> bool_str(large)
      <> " "
      <> bool_str(clockwise)
      <> " "
      <> float_to_string(dx)
      <> " "
      <> float_to_string(dy)
    ClosePath -> "Z"
  }
}

pub type Path =
  List(PathCommand)

fn not_redundant(command: PathCommand) {
  case command {
    MoveRelative(dx: 0.0, dy: 0.0) -> False
    LineRelative(dx: 0.0, dy: 0.0) -> False
    HorizontalLineRelative(dx: 0.0) -> False
    VerticalLineRelative(dy: 0.0) -> False
    _ -> True
  }
}

pub fn to_string(path: Path) -> String {
  use <- bool.guard(path == [], " ")
  path
  |> list.filter(not_redundant)
  |> list.map(command_to_string)
  |> string.join(" ")
}

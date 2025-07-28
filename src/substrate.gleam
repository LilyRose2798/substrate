import gleam/float
import gleam/list
import gleam/option.{None, Some}
import gleam/order
import gleam/string
import kicad_sexpr
import kicad_sexpr/token.{type Footprint, type Pad}
import lustre/attribute.{style} as _attribute
import lustre/element.{type Element, fragment, to_readable_string} as _element
import lustre/element/html.{svg}
import simplifile
import svg_attribute as attribute
import svg_element as element
import svg_path as path
import svg_transform as transform

pub fn get_footprint(
  library_location: String,
  library: String,
  name: String,
) -> Footprint {
  let path =
    library_location
    <> "/footprints/"
    <> library
    <> ".pretty/"
    <> name
    <> ".kicad_mod"
  let assert Ok(data) = path |> simplifile.read_bits
  let assert Ok(footprint_file) = kicad_sexpr.parse_footprint_file(data)
  footprint_file.footprint
}

pub fn get_local_footprint(library: String, name: String) -> Footprint {
  get_footprint("/home/lily/.local/share/kicad/9.0", library, name)
}

pub fn get_local_footprints(
  library: String,
  names: List(String),
) -> List(Footprint) {
  names |> list.map(get_local_footprint(library, _))
}

pub fn get_global_footprint(library: String, name: String) -> Footprint {
  get_footprint("/usr/share/kicad", library, name)
}

pub fn get_global_footprints(
  library: String,
  names: List(String),
) -> List(Footprint) {
  names |> list.map(get_global_footprint(library, _))
}

pub fn main() -> Nil {
  // simplifile.get_files("/usr/share/kicad/footprints/")
  // |> result.unwrap([])
  // |> list.filter_map(fn(file_name) {
  //   use data <- result.try(
  //     simplifile.read_bits(file_name) |> result.replace_error(Nil),
  //   )
  //   use footprint_file <- result.try(
  //     kicad_sexpr.parse_footprint_file(data) |> result.replace_error(Nil),
  //   )
  //   case
  //     footprint_file.footprint.pads
  //     |> list.any(fn(pad) {
  //       case pad.chamfer {
  //         option.Some([_, ..]) -> True
  //         _ -> False
  //       }
  //     })
  //   {
  //     True -> Ok(file_name)
  //     False -> Error(Nil)
  //   }
  // })
  // |> string.join("\n")
  // |> io.println
  // let capacitors =
  //   get_global_footprints("Capacitor_SMD", [
  //     "C_0603_1608Metric", "C_0805_2012Metric", "C_1210_3225Metric",
  //   ])
  // let resistors =
  //   get_global_footprints("Resistor_SMD", [
  //     "R_0603_1608Metric", "R_0805_2012Metric", "R_1210_3225Metric",
  //   ])
  // let sots =
  //   get_global_footprints("Package_TO_SOT_SMD", [
  //     "SOT-23", "SOT-23-5", "SOT-23-6", "SOT-23-8",
  //   ])
  // let tos =
  //   get_global_footprints("Package_TO_SOT_SMD", ["TO-252-2", "TO-252-3_TabPin2"])
  // let ssops =
  //   get_global_footprints("Package_SO", [
  //     "SSOP-20_4.4x6.5mm_P0.65mm", "SSOP-8_3.9x5.05mm_P1.27mm",
  //     "SSOP-10-1EP_3.9x4.9mm_P1mm_EP2.1x3.3mm",
  //   ])
  // let tqfps =
  //   get_global_footprints("Package_QFP", [
  //     "TQFP-32_7x7mm_P0.8mm", "TQFP-44_10x10mm_P0.8mm", "TQFP-64_10x10mm_P0.5mm",
  //   ])
  // let dfns =
  //   get_global_footprints("Package_DFN_QFN", [
  //     "DFN-6-1EP_3x2mm_P0.5mm_EP1.65x1.35mm", "DFN-8_2x2mm_P0.5mm",
  //     "DFN-14-1EP_3x4mm_P0.5mm_EP1.7x3.3mm",
  //   ])
  // let qfns =
  //   get_global_footprints("Package_DFN_QFN", [
  //     "QFN-12-1EP_3x3mm_P0.51mm_EP1.45x1.45mm",
  //     "QFN-16-1EP_4x4mm_P0.65mm_EP2.5x2.5mm",
  //     "QFN-24-1EP_4x4mm_P0.5mm_EP2.65x2.65mm",
  //     "QFN-32-1EP_5x5mm_P0.5mm_EP3.6x3.6mm",
  //   ])
  let test_footprint = get_local_footprint("Testing", "Testing1")
  let svg = create_svg(test_footprint)
  let assert Ok(_) = simplifile.write("out.svg", svg)
  Nil
}

const bg_col = "#001021"

fn create_svg(footprint: Footprint) -> String {
  let fill = None
  let stroke = None
  let stroke_width = None
  let transform = None
  svg([attribute.view_box(-4.0, -4.0, 8.0, 8.0), style("background", bg_col)], [
    element.group(
      fill:,
      stroke: Some("#BBBBBB"),
      stroke_width: Some(0.01),
      transform:,
      children: [
        element.line(
          fill:,
          stroke:,
          stroke_width:,
          transform:,
          x1: -4.0,
          y1: 0.0,
          x2: 4.0,
          y2: 0.0,
        ),
        element.line(
          fill:,
          stroke:,
          stroke_width:,
          transform:,
          x1: 0.0,
          y1: -4.0,
          x2: 0.0,
          y2: 4.0,
        ),
      ],
    ),
    element.group(
      fill:,
      stroke: Some("#FF00FF"),
      stroke_width: Some(0.01),
      transform:,
      children: [
        element.line(
          fill:,
          stroke:,
          stroke_width:,
          transform:,
          x1: -0.05,
          y1: 0.0,
          x2: 0.05,
          y2: 0.0,
        ),
        element.line(
          fill:,
          stroke:,
          stroke_width:,
          transform:,
          x1: 0.0,
          y1: -0.05,
          x2: 0.0,
          y2: 0.05,
        ),
      ],
    ),
    element.group(
      fill: Some("#CE3431"),
      stroke:,
      stroke_width:,
      transform:,
      children: footprint.pads
        |> list.filter(fn(pad) {
          pad.layers
          |> list.any(fn(layer) { layer.layer |> string.ends_with(".Cu") })
        })
        |> list.map(pad_to_element),
    ),
  ])
  |> to_readable_string
}

fn pad_to_element(pad: Pad) -> Element(a) {
  let token.PositionIdentifier(x:, y:, angle:, ..) = pad.position
  let token.Size(width: w, height: h) = pad.size
  let nw = -1.0 *. w
  let nh = -1.0 *. h
  let hw = w /. 2.0
  let hh = h /. 2.0
  let fill = None
  let stroke = None
  let stroke_width = None
  let transform =
    angle
    |> option.map(fn(angle) {
      transform.Transform(
        translate: None,
        rotate: Some(transform.RotateAround(angle: -1.0 *. angle, x:, y:)),
        scale: None,
      )
    })
  let #(ox, oy) = case pad.drill {
    Some(token.PadDrillDefinition(offset: Some(token.XY(x: dx, y: dy)), ..)) -> #(
      x +. dx,
      y +. dy,
    )
    _ -> #(pad.position.x, pad.position.y)
  }
  let elem = case pad.shape {
    token.CirclePadShape ->
      element.circle(
        fill:,
        stroke:,
        stroke_width:,
        transform:,
        cx: ox,
        cy: oy,
        r: hw,
      )
    token.OvalPadShape ->
      case float.compare(w, h) {
        order.Eq ->
          element.circle(
            fill:,
            stroke:,
            stroke_width:,
            transform:,
            cx: ox,
            cy: oy,
            r: hw,
          )
        order.Lt ->
          element.path(fill:, stroke:, stroke_width:, transform:, path: [
            path.MoveAbsolute(x: ox +. hw, y: oy +. hw -. hh),
            path.ArcCurveRelative(
              rx: hw,
              ry: hw,
              angle: 180.0,
              large: False,
              clockwise: True,
              dx: nw,
              dy: 0.0,
            ),
            path.VerticalLineRelative(h -. w),
            path.ArcCurveRelative(
              rx: hw,
              ry: hw,
              angle: 180.0,
              large: False,
              clockwise: True,
              dx: w,
              dy: 0.0,
            ),
            path.ClosePath,
          ])
        order.Gt ->
          element.path(fill:, stroke:, stroke_width:, transform:, path: [
            path.MoveAbsolute(x: ox +. hh -. hw, y: oy -. hh),
            path.ArcCurveRelative(
              rx: hh,
              ry: hh,
              angle: 180.0,
              large: False,
              clockwise: True,
              dx: 0.0,
              dy: h,
            ),
            path.HorizontalLineRelative(w -. h),
            path.ArcCurveRelative(
              rx: hh,
              ry: hh,
              angle: 180.0,
              large: False,
              clockwise: True,
              dx: 0.0,
              dy: nh,
            ),
            path.ClosePath,
          ])
      }
    token.RectanglePadShape | token.RoundRectPadShape -> {
      let rounding = case pad.shape {
        token.RoundRectPadShape -> pad.roundrect_rratio
        _ -> None
      }
      let rounding = case rounding {
        Some(value) if value <=. 0.0 -> None
        Some(value) if value >. 5.0 -> Some(5.0)
        Some(value) -> Some(value)
        None -> None
      }
      let chamfering = case pad.chamfer_ratio {
        Some(value) if value <=. 0.0 -> None
        Some(value) if value >. 5.0 -> Some(5.0)
        Some(value) -> Some(value)
        None -> None
      }
      case rounding, pad.chamfer, chamfering {
        None, Some([]), _ | None, None, _ | None, _, None ->
          element.centered_rect(
            fill:,
            stroke:,
            stroke_width:,
            transform:,
            x: ox,
            y: oy,
            width: w,
            height: h,
          )
        Some(rounding), Some([]), _
        | Some(rounding), None, _
        | Some(rounding), _, None
        -> {
          let radius = rounding *. float.min(w, h)
          element.centered_rounded_rect(
            fill:,
            stroke:,
            stroke_width:,
            transform:,
            x: ox,
            y: oy,
            rx: radius,
            ry: radius,
            width: w,
            height: h,
          )
        }
        None, Some(corners), Some(chamfering) -> {
          let #(tl, tr, bl, br) = chamfered_corners(corners)
          let o = chamfering *. float.min(w, h)
          let no = -1.0 *. o
          let path = [path.ClosePath]
          let bro = case br {
            True -> o
            False -> 0.0
          }
          let path = case tr {
            True -> [
              path.VerticalLineRelative(dy: nh +. bro +. o),
              path.LineRelative(dx: no, dy: no),
              ..path
            ]
            False -> [path.VerticalLineRelative(dy: nh +. bro), ..path]
          }
          let blo = case bl {
            True -> o
            False -> 0.0
          }
          let path = case br {
            True -> [
              path.HorizontalLineRelative(dx: w -. blo -. o),
              path.LineRelative(dx: o, dy: no),
              ..path
            ]
            False -> [path.HorizontalLineRelative(dx: w -. blo), ..path]
          }
          let tlo = case tl {
            True -> o
            False -> 0.0
          }
          let path = case bl {
            True -> [
              path.VerticalLineRelative(dy: h -. tlo -. o),
              path.LineRelative(dx: o, dy: o),
              ..path
            ]
            False -> [path.VerticalLineRelative(dy: h -. tlo), ..path]
          }
          let path = case tl {
            True -> [
              path.MoveAbsolute(x: ox -. hw +. o, y: oy -. hh),
              path.LineRelative(dx: no, dy: o),
              ..path
            ]
            False -> [path.MoveAbsolute(x: ox -. hw, y: oy -. hh), ..path]
          }
          element.path(fill:, stroke:, stroke_width:, transform:, path:)
        }
        Some(rounding), Some(corners), Some(chamfering) -> {
          let #(tl, tr, bl, br) = chamfered_corners(corners)
          let o = chamfering *. float.min(w, h)
          let no = -1.0 *. o
          let r = rounding *. float.min(w, h)
          let nr = -1.0 *. r
          let path = [path.ClosePath]
          let bro = case br {
            True -> o
            False -> r
          }
          let path = case tr {
            True -> [
              path.VerticalLineRelative(dy: nh +. bro +. o),
              path.LineRelative(dx: no, dy: no),
              ..path
            ]
            False -> [
              path.VerticalLineRelative(dy: nh +. bro +. r),
              path.ArcCurveRelative(
                rx: r,
                ry: r,
                angle: 90.0,
                large: True,
                clockwise: True,
                dx: nr,
                dy: nr,
              ),
              ..path
            ]
          }
          let blo = case bl {
            True -> o
            False -> r
          }
          let path = case br {
            True -> [
              path.HorizontalLineRelative(dx: w -. blo -. o),
              path.LineRelative(dx: o, dy: no),
              ..path
            ]
            False -> [
              path.HorizontalLineRelative(dx: w -. blo -. r),
              path.ArcCurveRelative(
                rx: r,
                ry: r,
                angle: 90.0,
                large: True,
                clockwise: True,
                dx: r,
                dy: nr,
              ),
              ..path
            ]
          }
          let tlo = case tl {
            True -> o
            False -> r
          }
          let path = case bl {
            True -> [
              path.VerticalLineRelative(dy: h -. tlo -. o),
              path.LineRelative(dx: o, dy: o),
              ..path
            ]
            False -> [
              path.VerticalLineRelative(dy: h -. tlo -. r),
              path.ArcCurveRelative(
                rx: r,
                ry: r,
                angle: 90.0,
                large: True,
                clockwise: True,
                dx: r,
                dy: r,
              ),
              ..path
            ]
          }
          let path = case tl {
            True -> [
              path.MoveAbsolute(x: ox -. hw +. o, y: oy -. hh),
              path.LineRelative(dx: no, dy: o),
              ..path
            ]
            False -> [
              path.MoveAbsolute(x: ox -. hw +. r, y: oy -. hh),
              path.ArcCurveRelative(
                rx: r,
                ry: r,
                angle: 90.0,
                large: True,
                clockwise: True,
                dx: nr,
                dy: r,
              ),
              ..path
            ]
          }
          element.path(fill:, stroke:, stroke_width:, transform:, path:)
        }
      }
    }
    token.TrapezoidPadShape ->
      case pad.rect_delta {
        Some(token.XY(x: 0.0, y: o)) -> {
          let no = -1.0 *. o
          let ho = o /. 2.0
          let path = [
            path.MoveAbsolute(x: ox -. hw +. ho, y: oy -. hh),
            path.LineRelative(dx: no, dy: h),
            path.HorizontalLineRelative(dx: w +. o),
            path.LineRelative(dx: no, dy: nh),
            path.ClosePath,
          ]
          element.path(fill:, stroke:, stroke_width:, transform:, path:)
        }
        Some(token.XY(x: o, y: 0.0)) -> {
          let no = -1.0 *. o
          let ho = o /. 2.0
          let path = [
            path.MoveAbsolute(x: ox -. hw, y: oy +. hh +. ho),
            path.LineRelative(dx: w, dy: no),
            path.VerticalLineRelative(dy: nh +. o),
            path.LineRelative(dx: nw, dy: no),
            path.ClosePath,
          ]
          element.path(fill:, stroke:, stroke_width:, transform:, path:)
        }
        _ ->
          element.centered_rect(
            fill:,
            stroke:,
            stroke_width:,
            transform:,
            x: ox,
            y: oy,
            width: w,
            height: h,
          )
      }
    token.CustomPadShape ->
      case pad.custom_options {
        Some(token.CustomPadOptions(anchor: token.CircleAnchorPadShape, ..)) ->
          element.circle(
            fill:,
            stroke:,
            stroke_width:,
            transform:,
            cx: ox,
            cy: oy,
            r: hw,
          )
        Some(token.CustomPadOptions(anchor: token.RectangleAnchorPadShape, ..))
        | None ->
          element.centered_rect(
            fill:,
            stroke:,
            stroke_width:,
            transform:,
            x: ox,
            y: oy,
            width: w,
            height: h,
          )
      }
  }
  let #(fill, stroke, stroke_width) = case pad.type_ {
    token.ThroughHolePadType -> #(Some(bg_col), Some("#E7B629"), Some(0.03333))
    token.NpThroughHolePadType -> #(Some("#18C7D6"), None, None)
    _ -> #(None, None, None)
  }
  case pad.drill {
    Some(token.PadDrillDefinition(False, Some(d), ..))
    | Some(token.PadDrillDefinition(True, Some(d), None, ..)) ->
      fragment([
        elem,
        element.circle(
          fill:,
          stroke:,
          stroke_width:,
          transform:,
          cx: x,
          cy: y,
          r: d /. 2.0,
        ),
      ])
    Some(token.PadDrillDefinition(True, Some(w), Some(h), ..)) -> {
      let hw = w /. 2.0
      let hh = h /. 2.0
      let nw = -1.0 *. w
      let nh = -1.0 *. h
      fragment([
        elem,
        case float.compare(w, h) {
          order.Eq ->
            element.circle(
              fill:,
              stroke:,
              stroke_width:,
              transform:,
              cx: x,
              cy: y,
              r: hw,
            )
          order.Lt ->
            element.path(fill:, stroke:, stroke_width:, transform:, path: [
              path.MoveAbsolute(x: x +. hw, y: y +. hw -. hh),
              path.ArcCurveRelative(
                rx: hw,
                ry: hw,
                angle: 180.0,
                large: False,
                clockwise: True,
                dx: nw,
                dy: 0.0,
              ),
              path.VerticalLineRelative(h -. w),
              path.ArcCurveRelative(
                rx: hw,
                ry: hw,
                angle: 180.0,
                large: False,
                clockwise: True,
                dx: w,
                dy: 0.0,
              ),
              path.ClosePath,
            ])
          order.Gt ->
            element.path(fill:, stroke:, stroke_width:, transform:, path: [
              path.MoveAbsolute(x: x +. hh -. hw, y: y -. hh),
              path.ArcCurveRelative(
                rx: hh,
                ry: hh,
                angle: 180.0,
                large: False,
                clockwise: True,
                dx: 0.0,
                dy: h,
              ),
              path.HorizontalLineRelative(w -. h),
              path.ArcCurveRelative(
                rx: hh,
                ry: hh,
                angle: 180.0,
                large: False,
                clockwise: True,
                dx: 0.0,
                dy: nh,
              ),
              path.ClosePath,
            ])
        },
      ])
    }
    _ -> elem
  }
}

fn chamfered_corners(corners: List(token.Corner)) {
  corners
  |> list.fold(#(False, False, False, False), fn(corners, corner) {
    let #(top_left, top_right, bottom_left, bottom_right) = corners
    case corner {
      token.TopLeft -> #(True, top_right, bottom_left, bottom_right)
      token.TopRight -> #(top_left, True, bottom_left, bottom_right)
      token.BottomLeft -> #(top_left, top_right, True, bottom_right)
      token.BottomRight -> #(top_left, top_right, bottom_left, True)
    }
  })
}

import core/data
import lustre/element
import html_lustre_converter

type Message

pub opaque type Component {
  HTMLComponent(
    name: String,
    styles: List(data.Style),
    identity: element.Element(Message),
    children: List(Component),
  )
}

pub type LiveComponent(t) {
  LiveComponent(component: Component, schema: data.Schema(t))
}

pub fn newHTML(name: String, styles: List(data.Style), input: String) -> Component {
  let converted = html_lustre_converter.convert(input)
  HTMLComponent(name, styles, converted, function())
}
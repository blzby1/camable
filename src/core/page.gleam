import core/component.{type Component}

pub type Page(message) {
  Page(
    filepath: String,
    componentList: List(Component(message)),
  )

  
}

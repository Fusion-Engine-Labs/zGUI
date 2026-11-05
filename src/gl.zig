//! Raw OpenGL bindings, re-exported so consumers can issue their own GL calls
//! against the same loader zGUI's renderer uses.
//!
//! glad keeps its function pointers in C globals, so there must be exactly one
//! copy of it in the process. Linking the glad artifact here and handing the
//! bindings out as a module is what guarantees that: a consumer that pulled in
//! its own glad dependency would get a second, unloaded table.
//!
//! The pointers are filled in by `OpenGlRenderer.init`, which calls
//! `loadGlad`. Nothing here is usable before that has run on a current context.

pub const c = @import("glad");

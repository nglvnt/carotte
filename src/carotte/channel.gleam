import carotte
import gleam/erlang/process.{type Pid}

pub type Channel {
  Channel(pid: Pid)
}

pub type BasicQos {
  PrefetchSize(Int)
  PrefetchCount(Int)
  Global(Bool)
}

/// Open a channel to a RabbitMQ server
pub fn open_channel(client: carotte.Client) {
  do_open_channel(client)
}

@external(erlang, "carotte_ffi", "open_channel")
fn do_open_channel(
  carotte_client: carotte.Client,
) -> Result(Channel, carotte.CarotteError)

/// Set basic.qos parameters
pub fn set_basic_qos(
  channel: Channel,
  settings: List(BasicQos),
) -> Result(Nil, carotte.CarotteError) {
  do_basic_qos(channel, settings)
}

@external(erlang, "carotte_ffi", "basic_qos")
fn do_basic_qos(
  carotte_channel: Channel,
  settings: List(BasicQos),
) -> Result(Nil, carotte.CarotteError)

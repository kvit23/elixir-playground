defmodule Users do
  @enforce_keys [:name]
  defstruct [:name , :age, :email,:is_cool, :can_drink]

  # import Helpers.Format, only: [trim_text: 1]
  alias Helpers.Format, as: Format


  def check(%Users{} = _user) , do: true
  def check(_user) , do: false

  # new/3
  def new(Kvit, age, email) do
    %Users{name: "Kvit", age: age, email: email, is_cool: true, can_drink: true}
  end

  # new/3
  def new(name, age, email) when age >= 18 do
    formatted_name = Format.trim_text(name)

    %Users{name: formatted_name, age: age, email: email, is_cool: false , can_drink: true}
  end


  # new/0
  def new, do: generate_defualt_user()

  defp generate_defualt_user do
    %Users{name: "John Doe", age: 30, email: "john.doe@example.com", is_cool: false, can_drink: false}
  end
end

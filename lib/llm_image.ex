defmodule LlmImage do
  @moduledoc """
  Documentation for `LlmImage`.
  """
  def run(file) do
    client = Ollama.init()

    {:ok, ret} =
      Ollama.completion(client,
        model: "gemma3:27b",
        prompt: prompt(),
        images: [get_base64_image(file)]
      )

    ret
    |> Map.get("response")
    |> IO.inspect()
  end

  defp get_base64_image(file) do
    image_file_path = "#{System.user_home()}/local/tmp/#{file}"

    {:ok, binary} = File.read(image_file_path)
    Base.encode64(binary)
  end

  defp prompt() do
    """
    次の数値のみ取得してください
    - 最高血圧
    - 最低血圧
    - 脈拍

    出力はCSV形式で
    フォーマット例
    120,70,80
    """
  end
end

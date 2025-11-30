defmodule LlmImageTest do
  use ExUnit.Case
  #doctest LlmImage

  test "画像解析" do
    run_test("163,100,76", "IMG_0240")
    run_test("161,105,82", "IMG_0252")
  end

  defp run_test(ret_text, name) do
    IO.puts("=======#{ret_text}のテスト=======")
    IO.puts("グレースケールで成功")
    assert LlmImage.run("#{name}_g.jpg") == "#{ret_text}"
    IO.puts("カラーで失敗を再現")
    assert LlmImage.run("#{name}.jpg") != "#{ret_text}"
  end
end

require "test_helper"

class FrequenciaControllerTest < ActionDispatch::IntegrationTest
  setup do
    @frequencium = frequencia(:one)
  end

  test "should get index" do
    get frequencia_url, as: :json
    assert_response :success
  end

  test "should create frequencium" do
    assert_difference("Frequencium.count") do
      post frequencia_url, params: { frequencium: { nome: @frequencium.nome } }, as: :json
    end

    assert_response :created
  end

  test "should show frequencium" do
    get frequencium_url(@frequencium), as: :json
    assert_response :success
  end

  test "should update frequencium" do
    patch frequencium_url(@frequencium), params: { frequencium: { nome: @frequencium.nome } }, as: :json
    assert_response :success
  end

  test "should destroy frequencium" do
    assert_difference("Frequencium.count", -1) do
      delete frequencium_url(@frequencium), as: :json
    end

    assert_response :no_content
  end
end

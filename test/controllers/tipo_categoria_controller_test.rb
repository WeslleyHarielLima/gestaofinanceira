require "test_helper"

class TipoCategoriaControllerTest < ActionDispatch::IntegrationTest
  setup do
    @tipo_categorium = tipo_categoria(:one)
  end

  test "should get index" do
    get tipo_categoria_url, as: :json
    assert_response :success
  end

  test "should create tipo_categorium" do
    assert_difference("TipoCategorium.count") do
      post tipo_categoria_url, params: { tipo_categorium: { nome: @tipo_categorium.nome } }, as: :json
    end

    assert_response :created
  end

  test "should show tipo_categorium" do
    get tipo_categorium_url(@tipo_categorium), as: :json
    assert_response :success
  end

  test "should update tipo_categorium" do
    patch tipo_categorium_url(@tipo_categorium), params: { tipo_categorium: { nome: @tipo_categorium.nome } }, as: :json
    assert_response :success
  end

  test "should destroy tipo_categorium" do
    assert_difference("TipoCategorium.count", -1) do
      delete tipo_categorium_url(@tipo_categorium), as: :json
    end

    assert_response :no_content
  end
end

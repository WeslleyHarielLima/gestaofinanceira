require "test_helper"

class TipoContaControllerTest < ActionDispatch::IntegrationTest
  setup do
    @tipo_contum = tipo_conta(:one)
  end

  test "should get index" do
    get tipo_conta_url, as: :json
    assert_response :success
  end

  test "should create tipo_contum" do
    assert_difference("TipoContum.count") do
      post tipo_conta_url, params: { tipo_contum: { nome: @tipo_contum.nome } }, as: :json
    end

    assert_response :created
  end

  test "should show tipo_contum" do
    get tipo_contum_url(@tipo_contum), as: :json
    assert_response :success
  end

  test "should update tipo_contum" do
    patch tipo_contum_url(@tipo_contum), params: { tipo_contum: { nome: @tipo_contum.nome } }, as: :json
    assert_response :success
  end

  test "should destroy tipo_contum" do
    assert_difference("TipoContum.count", -1) do
      delete tipo_contum_url(@tipo_contum), as: :json
    end

    assert_response :no_content
  end
end

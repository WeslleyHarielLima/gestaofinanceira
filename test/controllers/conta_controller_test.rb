require "test_helper"

class ContaControllerTest < ActionDispatch::IntegrationTest
  setup do
    @contum = conta(:one)
  end

  test "should get index" do
    get conta_url, as: :json
    assert_response :success
  end

  test "should create contum" do
    assert_difference("Contum.count") do
      post conta_url, params: { contum: { nome: @contum.nome, saldo: @contum.saldo, tipo_conta_id: @contum.tipo_conta_id, usuario_id: @contum.usuario_id } }, as: :json
    end

    assert_response :created
  end

  test "should show contum" do
    get contum_url(@contum), as: :json
    assert_response :success
  end

  test "should update contum" do
    patch contum_url(@contum), params: { contum: { nome: @contum.nome, saldo: @contum.saldo, tipo_conta_id: @contum.tipo_conta_id, usuario_id: @contum.usuario_id } }, as: :json
    assert_response :success
  end

  test "should destroy contum" do
    assert_difference("Contum.count", -1) do
      delete contum_url(@contum), as: :json
    end

    assert_response :no_content
  end
end

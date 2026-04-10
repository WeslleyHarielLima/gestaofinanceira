require "test_helper"

class StatusTransacaosControllerTest < ActionDispatch::IntegrationTest
  setup do
    @status_transacao = status_transacaos(:one)
  end

  test "should get index" do
    get status_transacaos_url, as: :json
    assert_response :success
  end

  test "should create status_transacao" do
    assert_difference("StatusTransacao.count") do
      post status_transacaos_url, params: { status_transacao: { nome: @status_transacao.nome } }, as: :json
    end

    assert_response :created
  end

  test "should show status_transacao" do
    get status_transacao_url(@status_transacao), as: :json
    assert_response :success
  end

  test "should update status_transacao" do
    patch status_transacao_url(@status_transacao), params: { status_transacao: { nome: @status_transacao.nome } }, as: :json
    assert_response :success
  end

  test "should destroy status_transacao" do
    assert_difference("StatusTransacao.count", -1) do
      delete status_transacao_url(@status_transacao), as: :json
    end

    assert_response :no_content
  end
end

require "test_helper"

class TransacaosControllerTest < ActionDispatch::IntegrationTest
  setup do
    @transacao = transacaos(:one)
  end

  test "should get index" do
    get transacaos_url, as: :json
    assert_response :success
  end

  test "should create transacao" do
    assert_difference("Transacao.count") do
      post transacaos_url, params: { transacao: { categoria_id: @transacao.categoria_id, conta_id: @transacao.conta_id, data: @transacao.data, descricao: @transacao.descricao, frequencia_id: @transacao.frequencia_id, status_transacao_id: @transacao.status_transacao_id, valor: @transacao.valor } }, as: :json
    end

    assert_response :created
  end

  test "should show transacao" do
    get transacao_url(@transacao), as: :json
    assert_response :success
  end

  test "should update transacao" do
    patch transacao_url(@transacao), params: { transacao: { categoria_id: @transacao.categoria_id, conta_id: @transacao.conta_id, data: @transacao.data, descricao: @transacao.descricao, frequencia_id: @transacao.frequencia_id, status_transacao_id: @transacao.status_transacao_id, valor: @transacao.valor } }, as: :json
    assert_response :success
  end

  test "should destroy transacao" do
    assert_difference("Transacao.count", -1) do
      delete transacao_url(@transacao), as: :json
    end

    assert_response :no_content
  end
end

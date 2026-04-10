# Frequências
frequencias = %w[Única Diária Semanal Quinzenal Mensal Bimestral Trimestral Semestral Anual]
frequencias.each do |nome|
  Frequencia.find_or_create_by!(nome: nome)
end

# Status de transação
status = %w[Pendente Concluída Cancelada]
status.each do |nome|
  StatusTransacao.find_or_create_by!(nome: nome)
end

# Tipos de categoria
tipos_categoria = %w[Receita Despesa]
tipos_categoria.each do |nome|
  TipoCategoria.find_or_create_by!(nome: nome)
end

# Tipos de conta
tipos_conta = ["Conta Corrente", "Conta Poupança", "Cartão de Crédito", "Dinheiro", "Investimento"]
tipos_conta.each do |nome|
  TipoConta.find_or_create_by!(nome: nome)
end

# Usuário de Teste
Usuario.find_or_create_by!(email: "teste@exemplo.com") do |u|
  u.password = "123456"
  u.password_confirmation = "123456"
end

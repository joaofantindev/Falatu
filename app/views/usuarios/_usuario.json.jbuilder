json.extract! usuario, :id, :name, :idade, :ativo, :created_at, :updated_at
json.url usuario_url(usuario, format: :json)

# DETALHES SOBRE A STACK ATUALIZADA | O QUE TEM DE NOVO!

## rotas
> não é mais obrigatorio escrever as rotas de forma manual, só em casos especificios
```ruby 
Rails.application.routes.draw do
  resources :products
  resources :usuarios

  # Rota extra para uma action específica
  patch "products/:id/ativar", to: "products#ativar", as: :ativar_product
    # agora a gente pode criar rotas manualmente quando for coisa especifica, se nn, cria com scaffold mesmo e boa
  get "up" => "rails/health#show", as: :rails_health_check
end
```

---
# como limitar ou customizar resources
>Se você não quer todas as 7 rotas (por exemplo, só listagem e detalhe):

```ruby
resources :products, only: %i[index show]
# ou tudo, menos destroy:
resources :usuarios, except: %i[destroy]
```
> pra ver o que ta registrado na rota:
```bash
bin/rails routes -c products
```
vai mostra tudin
---

# gerar uma pagina de Home propria

```ruby
bin/rails generate controller Home index
```

